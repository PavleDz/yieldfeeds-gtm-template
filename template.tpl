___INFO___

{
  "type": "TAG",
  "id": "cvt_yieldfeeds",
  "version": 1,
  "securityGroups": [],
  "displayName": "YieldFeeds Listings Widget",
  "brand": {
    "id": "yieldfeeds",
    "displayName": "YieldFeeds"
  },
  "description": "Renders the YieldFeeds native listings carousel into your page and starts earning per click. Requires a YieldFeeds placement ID.",
  "categories": [
    "ADVERTISING"
  ],
  "containerContexts": [
    "WEB"
  ]
}

___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "placementId",
    "displayName": "Placement ID",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ],
    "help": "The placement ID from your YieldFeeds publisher dashboard."
  },
  {
    "type": "TEXT",
    "name": "containerSelector",
    "displayName": "Container CSS selector (optional)",
    "simpleValueType": true,
    "help": "If set, the widget mounts inside the first element matching this selector (e.g. #sidebar). If empty, add <div data-yieldfeeds=\"YOUR_PLACEMENT_ID\"></div> to your page where the ads should appear."
  },
  {
    "type": "CHECKBOX",
    "name": "disableVisitorId",
    "checkboxText": "Disable visitor id storage (consent mode)",
    "simpleValueType": true,
    "help": "When checked, the widget skips storing its localStorage visitor id and omits the click de-duplication parameter. Use when visitor consent for storage hasn't been granted."
  }
]

___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require('injectScript');
const callInWindow = require('callInWindow');
const queryPermission = require('queryPermission');

const SCRIPT_URL = 'https://yieldfeeds.com/embed.js';

const onLoaded = () => {
  if (data.containerSelector) {
    if (queryPermission('access_globals', 'execute', 'yieldfeeds.mount')) {
      callInWindow('yieldfeeds.mount', data.containerSelector, data.placementId, {noId: !!data.disableVisitorId});
    }
  }
  data.gtmOnSuccess();
};

if (queryPermission('inject_script', SCRIPT_URL)) {
  injectScript(SCRIPT_URL, onLoaded, data.gtmOnFailure, 'yieldfeeds');
} else {
  data.gtmOnFailure();
}

___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://yieldfeeds.com/embed.js"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {"type": 1, "string": "key"},
                  {"type": 1, "string": "read"},
                  {"type": 1, "string": "write"},
                  {"type": 1, "string": "execute"}
                ],
                "mapValue": [
                  {"type": 1, "string": "yieldfeeds.mount"},
                  {"type": 8, "boolean": false},
                  {"type": 8, "boolean": false},
                  {"type": 8, "boolean": true}
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]

___NOTES___

Import via GTM: Templates -> Tag Templates -> New -> (menu) Import -> yieldfeeds.tpl.
Then create a tag from the template, set the Placement ID, trigger on the pages that should show ads.
