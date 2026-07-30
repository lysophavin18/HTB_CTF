const CONVOY_REGISTER = {
  queued:  "EC-124\n────────────────────────────\nEC-131",
  held:    "EC-118\n────────────────────────────\nEC-102\n────────────────────────────\nEC-140\n────────────────────────────\nEC-097",
  cleared: "VY-203\n────────────────────────────\nVY-212\n────────────────────────────\nVY-219\n────────────────────────────\nVY-224\n────────────────────────────\nVY-230",
};

const MIN = 60 * 1000, HOUR = 60 * MIN;
const now = Date.now();
const PORT_BULLETINS = [
  { message: 'Ledgermaster: manifest window for the Crownspire supply run closes 20260615 — file before the cutoff', ts: now - 40 * MIN },
  { message: 'Warden notice: Marrowcairn convoy ‘EC-118’ held pending review — do not re-file', ts: now - 3 * HOUR },
  { message: 'Port bulletin: Eastreach clearances prioritised for House Veyr consignments this cycle', ts: now - 7 * HOUR },
  { message: 'All brokers: relay keys rotate 20260605 — unrotated keys will be refused at the gate', ts: now - 14 * HOUR },
  { message: 'Advisory: Stonepass closed “for safety” — reroute inland via River Gate', ts: now - 22 * HOUR },
  { message: 'Registry query logged from an outside station — origin under review', ts: now - 2 * 24 * HOUR },
];

module.exports = { CONVOY_REGISTER, PORT_BULLETINS };
