# Notice

`openapi.json` in this folder is the description of Slack's Web API, copied from
https://github.com/slackapi/slack-api-specs at commit `dfea73e06` (6 October 2020), where it is named
`web-api/slack_web_openapi_v2.json`. It was copied on 28 December 2026. It is licensed under the MIT Licence,
the text of which is in `LICENSE-MIT`, unchanged from that repository (Copyright (c) 2017 SlackAPI).

One example value, a token that GitHub's secret scanner refuses (`oauth.v2.access`, `access_token`), is replaced
by the word `placeholder`. Nothing else was changed; the file's name differs from the upstream one.
What the description gets wrong is corrected in `profile.json`, beside it.
