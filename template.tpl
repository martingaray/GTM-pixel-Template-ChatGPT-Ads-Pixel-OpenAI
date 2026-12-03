___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community Template Gallery Developer Terms of Service available at https://developers.google.com/tag-manager/gallery-tos (or such other URL as Google may provide), as modified from time to time.

___INFO___

{
  "type": "TAG",
  "id": "cvt_cookingmetrics_chatgpt_ads_pixel",
  "version": 1,
  "categories": [
    "ADVERTISING",
    "CONVERSIONS"
  ],
  "displayName": "ChatGPT Ads Pixel by CookingMetrics (unofficial)",
  "description": "Independent Apache-2.0 derivative of the OpenAI Ads Measurement Pixel template, with explicit measurement authorization and validation before initialization.",
  "containerContexts": [
    "WEB"
  ],
  "securityGroups": []
}

___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "pixelSettings",
    "displayName": "Pixel setup",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "pixelId",
        "displayName": "Pixel ID",
        "simpleValueType": true,
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "help": "Paste the Pixel ID from OpenAI Ads. Example: px_123.",
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "measurementAllowed",
        "displayName": "Measurement allowed (boolean variable)",
        "simpleValueType": true,
        "help": "Required. Bind a CMP-controlled GTM variable returning boolean true only when measurement is allowed. Missing values, strings and false block this tag before SDK initialization. No events are replayed automatically."
      },
      {
        "type": "CHECKBOX",
        "name": "sendEvent",
        "checkboxText": "Send a measurement event when this tag fires",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Leave checked for page view and conversion tags. Clear this for a base tag that only loads and initializes the pixel."
      },
      {
        "type": "CHECKBOX",
        "name": "enableDebug",
        "checkboxText": "Enable setup diagnostics in the browser console",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Use when support asks for diagnostics in a published container. Debug is enabled automatically in GTM Preview/Debug mode."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "eventSettings",
    "displayName": "Event",
    "groupStyle": "ZIPPY_OPEN",
    "enablingConditions": [
      {
        "paramName": "sendEvent",
        "paramValue": true,
        "type": "EQUALS"
      }
    ],
    "subParams": [
      {
        "type": "SELECT",
        "name": "eventName",
        "displayName": "Event name",
        "simpleValueType": true,
        "defaultValue": "page_viewed",
        "alwaysInSummary": true,
        "selectItems": [
          {
            "value": "page_viewed",
            "displayValue": "Page viewed"
          },
          {
            "value": "contents_viewed",
            "displayValue": "Contents viewed"
          },
          {
            "value": "items_added",
            "displayValue": "Items added"
          },
          {
            "value": "checkout_started",
            "displayValue": "Checkout started"
          },
          {
            "value": "order_created",
            "displayValue": "Order created"
          },
          {
            "value": "lead_created",
            "displayValue": "Lead created"
          },
          {
            "value": "registration_completed",
            "displayValue": "Registration completed"
          },
          {
            "value": "appointment_scheduled",
            "displayValue": "Appointment scheduled"
          },
          {
            "value": "trial_started",
            "displayValue": "Trial started"
          },
          {
            "value": "subscription_created",
            "displayValue": "Subscription created"
          },
          {
            "value": "custom",
            "displayValue": "Custom event"
          }
        ],
        "help": "Choose the business event that matches the page or conversion action."
      },
      {
        "type": "TEXT",
        "name": "customEventName",
        "displayName": "Custom event name",
        "simpleValueType": true,
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventName",
            "paramValue": "custom",
            "type": "EQUALS"
          }
        ],
        "help": "Required only for Custom event. Use a stable lowercase name such as check_availability."
      },
      {
        "type": "TEXT",
        "name": "eventId",
        "displayName": "Event ID",
        "simpleValueType": true,
        "help": "Optional deduplication ID. Leave blank unless another system will send the same conversion server-side."
      },
      {
        "type": "TEXT",
        "name": "optOut",
        "displayName": "Per-event opt-out flag",
        "simpleValueType": true,
        "valueHint": "true, false, or GTM variable",
        "help": "Optional. Enter true or false, or choose a GTM variable that resolves to boolean true, boolean false, or empty. This reports opt_out metadata downstream; it does not block transport."
      },
      {
        "type": "TEXT",
        "name": "amount",
        "displayName": "Amount",
        "simpleValueType": true,
        "help": "Optional integer amount in minor currency units, for example 4200 for $42.00. If set, Currency is required."
      },
      {
        "type": "TEXT",
        "name": "currency",
        "displayName": "Currency",
        "simpleValueType": true,
        "help": "Optional 3-letter ISO 4217 currency code such as USD. Required when Amount is set."
      },
      {
        "type": "TEXT",
        "name": "planId",
        "displayName": "Plan ID",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "eventName",
            "paramValue": "custom",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "subscription_created",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "trial_started",
            "type": "EQUALS"
          }
        ],
        "help": "Optional plan or subscription identifier. Used for trial and subscription events."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "contents",
        "displayName": "Contents",
        "enablingConditions": [
          {
            "paramName": "eventName",
            "paramValue": "checkout_started",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "contents_viewed",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "custom",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "items_added",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "order_created",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "page_viewed",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "subscription_created",
            "type": "EQUALS"
          },
          {
            "paramName": "eventName",
            "paramValue": "trial_started",
            "type": "EQUALS"
          }
        ],
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Content type",
            "name": "contentType",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "ID",
            "name": "id",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Name",
            "name": "name",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Quantity",
            "name": "quantity",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Amount",
            "name": "amount",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Currency",
            "name": "currency",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add content item",
        "help": "Optional. Add content items associated with the event. Content type is optional; examples include product, plan, page, and subscription."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "userSettings",
    "displayName": "User matching",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "emailSha256",
        "displayName": "Email SHA-256",
        "simpleValueType": true,
        "help": "Optional. Use only a SHA-256 hash of a normalized lowercase email. Do not pass raw email."
      },
      {
        "type": "TEXT",
        "name": "externalIdSha256",
        "displayName": "External ID SHA-256",
        "simpleValueType": true,
        "help": "Optional. Use only a SHA-256 hash of an advertiser-defined pseudonymous ID."
      },
      {
        "type": "TEXT",
        "name": "country",
        "displayName": "Country",
        "simpleValueType": true,
        "help": "Optional ISO 3166-1 country code such as US."
      },
      {
        "type": "TEXT",
        "name": "city",
        "displayName": "City",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "zipCode",
        "displayName": "Zip code",
        "simpleValueType": true
      }
    ]
  }
]

___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// Modified by CookingMetrics, 2026-12-03: explicit authorization, pre-init validation and documented postal_code mapping.
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createArgumentsQueue = require('createArgumentsQueue');
const getContainerVersion = require('getContainerVersion');
const injectScript = require('injectScript');
const logToConsole = require('logToConsole');
const makeInteger = require('makeInteger');
const makeString = require('makeString');

const SDK_URL = 'https://bzrcdn.openai.com/sdk/oaiq.min.js';
const CACHE_TOKEN = 'openai_ads_pixel_sdk';
const containerVersion = getContainerVersion() || {};
const debugEnabled =
  data.enableDebug === true ||
  containerVersion.debugMode === true ||
  containerVersion.previewMode === true;

const EVENT_DATA_TYPES = {
  appointment_scheduled: 'customer_action',
  checkout_started: 'contents',
  contents_viewed: 'contents',
  custom: 'custom',
  items_added: 'contents',
  lead_created: 'customer_action',
  order_created: 'contents',
  page_viewed: 'contents',
  registration_completed: 'customer_action',
  subscription_created: 'plan_enrollment',
  trial_started: 'plan_enrollment'
};

const hasValue = value => value !== undefined && value !== null && value !== '';
const isOptOutLike = value =>
  !hasValue(value) || value === 'omit' || value === true || value === false ||
  value === 'true' || value === 'false';
const parseOptOut = value => {
  if (value === true || value === 'true') {
    return true;
  }
  if (value === false || value === 'false') {
    return false;
  }
  return null;
};
const isContentsCapableType = dataType =>
  dataType === 'contents' || dataType === 'custom' || dataType === 'plan_enrollment';
const isPlanCapableType = dataType => dataType === 'custom' || dataType === 'plan_enrollment';
const isCurrencyLike = value => {
  if (!hasValue(value)) {
    return true;
  }
  return makeString(value).length === 3;
};
const isIntegerLike = value => {
  if (!hasValue(value)) {
    return true;
  }
  const text = makeString(value);
  if (text.length === 0) {
    return true;
  }
  const digits = '0123456789';
  for (let i = 0; i < text.length; i += 1) {
    if (digits.indexOf(text.charAt(i)) < 0) {
      return false;
    }
  }
  return true;
};

const addString = (target, key, value) => {
  if (hasValue(value)) {
    target[key] = makeString(value);
  }
};

const addInteger = (target, key, value) => {
  if (hasValue(value)) {
    target[key] = makeInteger(value);
  }
};

const hasKeys = object => {
  for (const key in object) {
    return true;
  }
  return false;
};

const hasAnyValue = object => {
  if (!object) {
    return false;
  }
  for (const key in object) {
    if (hasValue(object[key])) {
      return true;
    }
  }
  return false;
};

const callOaiq = (command, arg1, arg2, arg3) => {
  if (copyFromWindow('oaiq')) {
    if (arg3 !== undefined) {
      callInWindow('oaiq', command, arg1, arg2, arg3);
    } else if (arg2 !== undefined) {
      callInWindow('oaiq', command, arg1, arg2);
    } else if (arg1 !== undefined) {
      callInWindow('oaiq', command, arg1);
    } else {
      callInWindow('oaiq', command);
    }
    return;
  }

  const oaiq = createArgumentsQueue('oaiq', 'oaiq.queue');
  if (arg3 !== undefined) {
    oaiq(command, arg1, arg2, arg3);
  } else if (arg2 !== undefined) {
    oaiq(command, arg1, arg2);
  } else if (arg1 !== undefined) {
    oaiq(command, arg1);
  } else {
    oaiq(command);
  }
};

const buildInitConfig = () => {
  const initConfig = {
    pixelId: makeString(data.pixelId)
  };

  if (debugEnabled) {
    initConfig.debug = true;
  }

  const user = {};
  addString(user, 'email_sha256', data.emailSha256);
  addString(user, 'external_id_sha256', data.externalIdSha256);
  addString(user, 'country', data.country);
  addString(user, 'city', data.city);
  addString(user, 'postal_code', data.zipCode);

  if (hasKeys(user)) {
    initConfig.user = user;
  }

  return initConfig;
};

const buildContents = () => {
  const rows = data.contents || [];
  const contents = [];
  for (let i = 0; i < rows.length; i += 1) {
    const row = rows[i];
    if (!hasAnyValue(row)) {
      continue;
    }
    const content = {};
    addString(content, 'content_type', row.contentType);
    addString(content, 'id', row.id);
    addString(content, 'name', row.name);
    addInteger(content, 'quantity', row.quantity);
    addInteger(content, 'amount', row.amount);
    addString(content, 'currency', row.currency);
    if (hasKeys(content)) {
      contents.push(content);
    }
  }
  return contents;
};

const buildEventProps = eventName => {
  const dataType = EVENT_DATA_TYPES[eventName] || 'custom';
  const eventProps = {
    type: dataType
  };

  addInteger(eventProps, 'amount', data.amount);
  addString(eventProps, 'currency', data.currency);
  if (isPlanCapableType(dataType)) {
    addString(eventProps, 'plan_id', data.planId);
  }

  if (isContentsCapableType(dataType)) {
    const contents = buildContents();
    if (contents.length > 0) {
      eventProps.contents = contents;
    }
  }

  return eventProps;
};

const buildEventOptions = eventName => {
  const eventOptions = {};
  addString(eventOptions, 'event_id', data.eventId);

  if (eventName === 'custom') {
    addString(eventOptions, 'custom_event_name', data.customEventName);
  }

  const optOut = parseOptOut(data.optOut);
  if (optOut !== null) {
    eventOptions.opt_out = optOut;
  }

  return eventOptions;
};

const fail = message => {
  if (debugEnabled) {
    logToConsole('[CookingMetrics ChatGPT Ads Pixel] ' + message);
  }
  data.gtmOnFailure();
};

const validateEventConfig = eventName => {
  const dataType = EVENT_DATA_TYPES[eventName];
  if (!dataType) {
    return 'Choose a documented OpenAI Ads event name.';
  }

  if (eventName === 'custom' && !hasValue(data.customEventName)) {
    return 'Custom event name is required for Custom event.';
  }

  if (!isOptOutLike(data.optOut)) {
    return 'Per-event opt-out flag must resolve to true, false, or be empty.';
  }

  if (!isIntegerLike(data.amount)) {
    return 'Amount must be an integer in minor currency units, for example 4200 for $42.00.';
  }

  if (hasValue(data.amount) && !hasValue(data.currency)) {
    return 'Currency is required when Amount is set.';
  }

  if (!isCurrencyLike(data.currency)) {
    return 'Currency must be a 3-letter ISO 4217 code, for example USD.';
  }

  if (!isContentsCapableType(dataType)) {
    return null;
  }

  const rows = data.contents || [];
  for (let i = 0; i < rows.length; i += 1) {
    const row = rows[i];
    if (!hasAnyValue(row)) {
      continue;
    }
    if (!isIntegerLike(row.quantity)) {
      return 'Content Quantity must be an integer.';
    }
    if (!isIntegerLike(row.amount)) {
      return 'Content Amount must be an integer in minor currency units.';
    }
    if (hasValue(row.amount) && !hasValue(row.currency) && !hasValue(data.currency)) {
      return 'Content Currency or top-level Currency is required when a content Amount is set.';
    }
    if (!isCurrencyLike(row.currency)) {
      return 'Content Currency must be a 3-letter ISO 4217 code, for example USD.';
    }
  }

  return null;
};

// Fail closed without touching the SDK or its shared queue.
if (data.measurementAllowed !== true) {
  if (debugEnabled) {
    logToConsole('[CookingMetrics ChatGPT Ads Pixel] Measurement not authorized; skipped.');
  }
  data.gtmOnSuccess();
  return;
}

if (!hasValue(data.pixelId) || makeString(data.pixelId).trim() === '') {
  fail('Pixel ID is required.');
  return;
}

const eventName = data.eventName || 'page_viewed';
if (data.sendEvent === true) {
  const validationError = validateEventConfig(eventName);
  if (validationError) {
    fail(validationError);
    return;
  }
}

callOaiq('init', buildInitConfig());
if (data.sendEvent === true) {
  callOaiq('measure', eventName, buildEventProps(eventName), buildEventOptions(eventName));
}

injectScript(SDK_URL, data.gtmOnSuccess, () => fail('Failed to load ' + SDK_URL), CACHE_TOKEN);

___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_container_data",
        "versionId": "1"
      },
      "param": []
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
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
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "oaiq"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "oaiq.queue"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "isRequired": true
  },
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
                "string": "https://bzrcdn.openai.com/sdk/oaiq.min.js"
              }
            ]
          }
        }
      ]
    },
    "isRequired": true
  }
]

___TESTS___

scenarios:
- name: queues conversion
  code: |-
    let queued = [];
    let oaiq;
    let injectedUrl;
    let injectedCacheToken;

    mock('getContainerVersion', function() {
      return {debugMode: false, previewMode: false};
    });
    mock('copyFromWindow', function(path) {
      assertThat(path).isEqualTo('oaiq');
      return oaiq;
    });
    mock('createArgumentsQueue', function(fnKey, arrayKey) {
      assertThat(fnKey).isEqualTo('oaiq');
      assertThat(arrayKey).isEqualTo('oaiq.queue');
      oaiq = function(command, arg1, arg2, arg3) {
        queued.push([command, arg1, arg2, arg3]);
      };
      return oaiq;
    });
    mock('callInWindow', function(path, command, arg1, arg2, arg3) {
      assertThat(path).isEqualTo('oaiq');
      oaiq(command, arg1, arg2, arg3);
    });
    mock('injectScript', function(url, onSuccess, onFailure, cacheToken) {
      injectedUrl = url;
      injectedCacheToken = cacheToken;
      onSuccess();
    });

    runCode({
      measurementAllowed: true,
      pixelId: 'px_123',
      sendEvent: true,
      enableDebug: false,
      eventName: 'order_created',
      amount: '4200',
      currency: 'USD',
      optOut: true,
      gtmOnSuccess: function() {},
      gtmOnFailure: function() {}
    });

    assertThat(queued).hasLength(2);
    assertThat(queued[0][0]).isEqualTo('init');
    assertThat(queued[0][1]).isEqualTo({pixelId: 'px_123'});
    assertThat(queued[1][0]).isEqualTo('measure');
    assertThat(queued[1][1]).isEqualTo('order_created');
    assertThat(queued[1][2]).isEqualTo({type: 'contents', amount: 4200, currency: 'USD'});
    assertThat(queued[1][3]).isEqualTo({opt_out: true});
    assertThat(injectedUrl).isEqualTo('https://bzrcdn.openai.com/sdk/oaiq.min.js');
    assertThat(injectedCacheToken).isEqualTo('openai_ads_pixel_sdk');
- name: blocks invalid opt_out variable values
  code: |-
    let queued = [];
    let oaiq;

    mock('getContainerVersion', function() {
      return {debugMode: false, previewMode: false};
    });
    mock('copyFromWindow', function() {
      return oaiq;
    });
    mock('createArgumentsQueue', function() {
      oaiq = function(command, arg1, arg2, arg3) {
        queued.push([command, arg1, arg2, arg3]);
      };
      return oaiq;
    });
    mock('callInWindow', function(path, command, arg1, arg2, arg3) {
      oaiq(command, arg1, arg2, arg3);
    });
    mock('injectScript', function(url, onSuccess) {
      onSuccess();
    });

    runCode({
      measurementAllowed: true,
      pixelId: 'px_123',
      sendEvent: true,
      enableDebug: false,
      eventName: 'lead_created',
      optOut: 'yes',
      gtmOnSuccess: function() {},
      gtmOnFailure: function() {}
    });

    assertThat(queued).hasLength(0);
- name: enables sdk debug in GTM preview mode
  code: |-
    let queued = [];
    let oaiq;

    mock('getContainerVersion', function() {
      return {debugMode: false, previewMode: true};
    });
    mock('copyFromWindow', function() {
      return oaiq;
    });
    mock('createArgumentsQueue', function() {
      oaiq = function(command, arg1, arg2, arg3) {
        queued.push([command, arg1, arg2, arg3]);
      };
      return oaiq;
    });
    mock('callInWindow', function(path, command, arg1, arg2, arg3) {
      oaiq(command, arg1, arg2, arg3);
    });
    mock('injectScript', function(url, onSuccess) {
      onSuccess();
    });

    runCode({
      measurementAllowed: true,
      pixelId: 'px_123',
      sendEvent: false,
      enableDebug: false,
      gtmOnSuccess: function() {},
      gtmOnFailure: function() {}
    });

    assertThat(queued).hasLength(1);
    assertThat(queued[0][0]).isEqualTo('init');
    assertThat(queued[0][1]).isEqualTo({pixelId: 'px_123', debug: true});
- name: queues content rows without content_type
  code: |-
    let queued = [];
    let oaiq;

    mock('getContainerVersion', function() {
      return {debugMode: false, previewMode: false};
    });
    mock('copyFromWindow', function() {
      return oaiq;
    });
    mock('createArgumentsQueue', function() {
      oaiq = function(command, arg1, arg2, arg3) {
        queued.push([command, arg1, arg2, arg3]);
      };
      return oaiq;
    });
    mock('callInWindow', function(path, command, arg1, arg2, arg3) {
      oaiq(command, arg1, arg2, arg3);
    });
    mock('injectScript', function(url, onSuccess) {
      onSuccess();
    });

    runCode({
      measurementAllowed: true,
      pixelId: 'px_123',
      sendEvent: true,
      enableDebug: false,
      eventName: 'order_created',
      amount: '4200',
      currency: 'USD',
      contents: [{id: 'sku_123', name: 'Test Product', quantity: '2'}],
      optOut: 'omit',
      gtmOnSuccess: function() {},
      gtmOnFailure: function() {}
    });

    assertThat(queued).hasLength(2);
    assertThat(queued[1][0]).isEqualTo('measure');
    assertThat(queued[1][1]).isEqualTo('order_created');
    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      amount: 4200,
      currency: 'USD',
      contents: [{id: 'sku_123', name: 'Test Product', quantity: 2}]
    });
    assertThat(queued[1][3]).isEqualTo({});
- name: queues page_viewed data
  code: |-
    let queued = [];
    let oaiq;

    mock('getContainerVersion', function() {
      return {debugMode: false, previewMode: false};
    });
    mock('copyFromWindow', function() {
      return oaiq;
    });
    mock('createArgumentsQueue', function() {
      oaiq = function(command, arg1, arg2, arg3) {
        queued.push([command, arg1, arg2, arg3]);
      };
      return oaiq;
    });
    mock('callInWindow', function(path, command, arg1, arg2, arg3) {
      oaiq(command, arg1, arg2, arg3);
    });
    mock('injectScript', function(url, onSuccess) {
      onSuccess();
    });

    runCode({
      measurementAllowed: true,
      pixelId: 'px_123',
      sendEvent: true,
      enableDebug: false,
      eventName: 'page_viewed',
      amount: '100',
      currency: 'USD',
      contents: [{contentType: 'page', id: 'pricing', name: 'Pricing page'}],
      optOut: 'omit',
      gtmOnSuccess: function() {},
      gtmOnFailure: function() {}
    });

    assertThat(queued).hasLength(2);
    assertThat(queued[1][0]).isEqualTo('measure');
    assertThat(queued[1][1]).isEqualTo('page_viewed');
    assertThat(queued[1][2]).isEqualTo({
      type: 'contents',
      amount: 100,
      currency: 'USD',
      contents: [{content_type: 'page', id: 'pricing', name: 'Pricing page'}]
    });
    assertThat(queued[1][3]).isEqualTo({});
- name: blocks measurement without explicit boolean authorization
  code: |-
    mock('injectScript', function() {});
    mock('createArgumentsQueue', function() {});
    mock('callInWindow', function() {});
    runCode({pixelId: 'px_example', sendEvent: true, measurementAllowed: false});
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('injectScript').wasNotCalled();
    assertApi('createArgumentsQueue').wasNotCalled();
    assertApi('callInWindow').wasNotCalled();
setup: ''

___NOTES___

Derived from OpenAI upstream commit 01c709eebb3c1d00e87cb779762b90690a064940. Modified by CookingMetrics on 2026-12-03. Explicit boolean authorization is required; event validation occurs before SDK initialization. Independent, unofficial project. Local tests do not establish GTM import or production readiness.
