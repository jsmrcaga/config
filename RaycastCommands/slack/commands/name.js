#!/usr/bin/env node

// Required parameters:
// @raycast.schemaVersion 1
// @raycast.title Slack - Fix name
// @raycast.mode compact

// Optional parameters:
// @raycast.icon ✋🏼
// @raycast.packageName Jo - Scripts
// @raycast.needsConfirmation false

// Documentation:
// @raycast.description Fix slack name
// @raycast.author Jo Colina
// @raycast.authorURL https://github.com/jsmrcaga
const slack = require('../lib');

return slack.request('/api/users.profile.set', {
	method: 'POST',
	body: JSON.stringify({
		profile: {
			first_name: 'Jo',
			last_name: 'Colina'
		}
	})
});
