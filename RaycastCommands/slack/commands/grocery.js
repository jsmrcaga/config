#!/usr/bin/env node

// Required parameters:
// @raycast.schemaVersion 1
// @raycast.title Slack - Quick Grocery Trip Shopping
// @raycast.mode compact

// Optional parameters:
// @raycast.icon 🛒
// @raycast.packageName Jo - Scripts
// @raycast.needsConfirmation true
// @raycast.argument1 { "type": "text", "placeholder": "Duration in min (15)", "optional": true, "percentEncoded": false }

// Documentation:
// @raycast.description Set Slack status to `🛒 quick grocery trip`
// @raycast.author Jo Colina
// @raycast.authorURL https://github.com/jsmrcaga
const slack = require('../lib');

const [duration_arg='15'] = process.argv.slice(2);

const duration = duration_arg ? Number.parseInt(duration_arg) : 15;
const expiry = new Date();
expiry.setMinutes(expiry.getMinutes() + duration);

return slack.status({
	emoji: '🛒',
	status: 'quick grocery trip',
	expires: expiry
}).then((response) => {
	console.log('👍🏼');
	process.exit(0);
});
