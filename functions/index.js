/**
 * The store proxy.
 *
 * The Flutter client used to call the WooCommerce API directly with the
 * consumer key and secret compiled into the app. Those calls now come here,
 * and the credentials live only in the WOOCOMMERCE_KEY secret:
 *
 *   firebase functions:secrets:set WOOCOMMERCE_KEY
 *
 * The value is "<consumer key>:<consumer secret>". Callers must be signed in.
 */
const { onRequest } = require('firebase-functions/v2/https');
const { defineSecret } = require('firebase-functions/params');
const logger = require('firebase-functions/logger');
const admin = require('firebase-admin');

admin.initializeApp();

const WOOCOMMERCE_KEY = defineSecret('WOOCOMMERCE_KEY');
const STORE = process.env.STORE_BASE_URL || 'https://youmeya.online';

function storeUrl(path) {
  return `${STORE}/wp-json/wc/v3/${path}`;
}

function authHeader() {
  const value = WOOCOMMERCE_KEY.value() || '';
  if (!value.includes(':')) {
    throw new Error('WOOCOMMERCE_KEY is missing or not in key:secret form');
  }
  return 'Basic ' + Buffer.from(value, 'utf8').toString('base64');
}

async function requireUser(req, res) {
  const header = req.get('authorization') || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  if (!token) {
    res.status(401).json({ error: 'sign in required' });
    return false;
  }
  try {
    await admin.auth().verifyIdToken(token);
    return true;
  } catch (err) {
    res.status(401).json({ error: 'sign in required' });
    return false;
  }
}

async function forward(path, options, res) {
  const response = await fetch(storeUrl(path), {
    ...options,
    headers: {
      Authorization: authHeader(),
      'Content-Type': 'application/json',
      ...(options.headers || {}),
    },
  });
  const text = await response.text();
  res.status(response.status).type('application/json').send(text || '{}');
}

exports.storeOrders = onRequest(
  { secrets: [WOOCOMMERCE_KEY], cors: true, region: 'us-central1' },
  async (req, res) => {
    if (!(await requireUser(req, res))) return;
    try {
      if (req.method === 'GET') {
        await forward('orders?per_page=50', { method: 'GET' }, res);
        return;
      }
      if (req.method === 'POST') {
        await forward('orders', { method: 'POST', body: JSON.stringify(req.body || {}) }, res);
        return;
      }
      res.status(405).json({ error: 'method not allowed' });
    } catch (err) {
      logger.error('storeOrders failed', err);
      res.status(502).json({ error: 'store unavailable' });
    }
  },
);

exports.storeBids = onRequest(
  { secrets: [WOOCOMMERCE_KEY], cors: true, region: 'us-central1' },
  async (req, res) => {
    if (!(await requireUser(req, res))) return;
    if (req.method !== 'POST') {
      res.status(405).json({ error: 'method not allowed' });
      return;
    }
    try {
      await forward('bidding', { method: 'POST', body: JSON.stringify(req.body || {}) }, res);
    } catch (err) {
      logger.error('storeBids failed', err);
      res.status(502).json({ error: 'store unavailable' });
    }
  },
);
