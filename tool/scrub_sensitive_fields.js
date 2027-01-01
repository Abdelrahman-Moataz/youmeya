#!/usr/bin/env node
/*
 * Removes the fields the old builds left behind: plaintext passwords in
 * `users` and card data in `orders`.
 *
 * Runs with the Firebase admin credentials of whoever is signed in, using the
 * Firestore REST API, so it needs no service account key in the repository.
 *
 *   node tool/scrub_sensitive_fields.js --dry-run
 *   node tool/scrub_sensitive_fields.js --apply
 */
const { execSync } = require('child_process');

const PROJECT = 'youmeya-478a9';
const BASE = `https://firestore.googleapis.com/v1/projects/${PROJECT}/databases/(default)/documents`;

const TARGETS = [
  { collection: 'users', fields: ['password'] },
  { collection: 'orders', fields: ['cardNumber', 'cardCVC', 'cardExpiry', 'cardnumber', 'cardcvc', 'cardexpiry'] },
];

const apply = process.argv.includes('--apply');
const dryRun = !apply;
const backupIndex = process.argv.indexOf('--backup');
const backupPath = backupIndex > -1 ? process.argv[backupIndex + 1] : '';

if (apply && !backupPath) {
  console.error('Refusing to change data without --backup <path>: take the backup first.');
  process.exit(2);
}

function token() {
  return execSync('gcloud auth print-access-token', { encoding: 'utf8' }).trim();
}

async function api(path, options = {}, tok) {
  const res = await fetch(BASE + path, {
    ...options,
    headers: {
      Authorization: `Bearer ${tok}`,
      'Content-Type': 'application/json',
      ...(options.headers || {}),
    },
  });
  const text = await res.text();
  if (!res.ok) throw new Error(`${res.status} ${res.statusText}: ${text.slice(0, 300)}`);
  return text ? JSON.parse(text) : {};
}

async function listDocuments(collection, tok) {
  const docs = [];
  let pageToken = '';
  do {
    const qs = new URLSearchParams({ pageSize: '300' });
    if (pageToken) qs.set('pageToken', pageToken);
    const page = await api(`/${collection}?${qs}`, {}, tok);
    if (page.documents) docs.push(...page.documents);
    pageToken = page.nextPageToken || '';
  } while (pageToken);
  return docs;
}

function fieldNames(doc) {
  return Object.keys(doc.fields || {});
}

async function scrub(target, tok) {
  const docs = await listDocuments(target.collection, tok);
  let changed = 0;
  for (const doc of docs) {
    const names = fieldNames(doc);
    const present = target.fields.filter((f) => names.includes(f));
    if (present.length === 0) continue;
    const kept = {};
    for (const [key, value] of Object.entries(doc.fields || {})) {
      if (!present.includes(key)) kept[key] = value;
    }
    console.log(`${dryRun ? 'would scrub' : 'scrubbing'} ${doc.name} -> ${present.join(', ')}`);
    if (!dryRun) {
      // A field listed in the update mask but absent from the request body is
      // deleted, so the mask names exactly the fields being removed.
      const mask = present
        .map((f) => `updateMask.fieldPaths=${encodeURIComponent(f)}`)
        .join('&');
      const id = doc.name.split('/documents/')[1];
      await api(`/${id}?${mask}`, {
        method: 'PATCH',
        body: JSON.stringify({ fields: {} }),
      }, tok);
      const after = await api(`/${id}`, {}, tok);
      const still = target.fields.filter((f) => fieldNames(after).includes(f));
      if (still.length) throw new Error(`field still present on ${id}: ${still.join(', ')}`);
    }
    changed += 1;
  }
  console.log(`${target.collection}: ${changed} of ${docs.length} documents ${dryRun ? 'need scrubbing' : 'scrubbed'}`);
  return changed;
}

async function backup(tok, path) {
  const fs = require('fs');
  const collections = (await api(':listCollectionIds', {
    method: 'POST',
    body: JSON.stringify({ pageSize: 200 }),
  }, tok)).collectionIds || [];
  const dump = { project: PROJECT, takenAt: new Date().toISOString(), collections: {} };
  for (const name of collections) {
    dump.collections[name] = await listDocuments(name, tok);
    console.log(`backed up ${name}: ${dump.collections[name].length} documents`);
  }
  fs.writeFileSync(path, JSON.stringify(dump, null, 2));
  console.log(`backup written to ${path}`);
}

(async () => {
  const tok = token();
  if (backupPath) await backup(tok, backupPath);
  let total = 0;
  for (const target of TARGETS) total += await scrub(target, tok);
  console.log(dryRun ? `DRY RUN: ${total} documents would change` : `DONE: ${total} documents changed`);
})().catch((err) => {
  console.error('FAILED:', err.message);
  process.exit(1);
});
