-- Node Data Import for Cloudflare D1 (Part 263/525)
-- Generated: 2025-10-03T05:06:10.485Z
-- Nodes 263-263 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.nasa', 'n8n-nodes-base', 'NASA', 'Retrieve data from the NASA API', 'transform', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "astronomyPictureOfTheDay",
    "options": [
      {
        "name": "Asteroid Neo-Browse",
        "value": "asteroidNeoBrowse"
      },
      {
        "name": "Asteroid Neo-Feed",
        "value": "asteroidNeoFeed"
      },
      {
        "name": "Asteroid Neo-Lookup",
        "value": "asteroidNeoLookup"
      },
      {
        "name": "Astronomy Picture of the Day",
        "value": "astronomyPictureOfTheDay"
      },
      {
        "name": "DONKI Coronal Mass Ejection",
        "value": "donkiCoronalMassEjection"
      },
      {
        "name": "DONKI High Speed Stream",
        "value": "donkiHighSpeedStream"
      },
      {
        "name": "DONKI Interplanetary Shock",
        "value": "donkiInterplanetaryShock"
      },
      {
        "name": "DONKI Magnetopause Crossing",
        "value": "donkiMagnetopauseCrossing"
      },
      {
        "name": "DONKI Notification",
        "value": "donkiNotifications"
      },
      {
        "name": "DONKI Radiation Belt Enhancement",
        "value": "donkiRadiationBeltEnhancement"
      },
      {
        "name": "DONKI Solar Energetic Particle",
        "value": "donkiSolarEnergeticParticle"
      },
      {
        "name": "DONKI Solar Flare",
        "value": "donkiSolarFlare"
      },
      {
        "name": "DONKI WSA+EnlilSimulation",
        "value": "donkiWsaEnlilSimulation"
      },
      {
        "name": "Earth Asset",
        "value": "earthAssets"
      },
      {
        "name": "Earth Imagery",
        "value": "earthImagery"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Get the Astronomy Picture of the Day",
        "action": "Get the astronomy picture of the day"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "astronomyPictureOfTheDay"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve a list of asteroids based on their closest approach date to Earth",
        "action": "Get an asteroid neo feed"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "asteroidNeoFeed"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Look up an asteroid based on its NASA SPK-ID",
        "action": "Get an asteroid neo lookup"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "asteroidNeoLookup"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "getAll",
    "options": [
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Browse the overall asteroid dataset",
        "action": "Get many asteroid neos"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "asteroidNeoBrowse"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI coronal mass ejection data",
        "action": "Get a DONKI coronal mass ejection"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiCoronalMassEjection"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI geomagnetic storm data",
        "action": "Get a DONKI geomagnetic storm"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiGeomagneticStorm"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI interplanetary shock data",
        "action": "Get a DONKI interplanetary shock"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiInterplanetaryShock"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI solar flare data",
        "action": "Get a DONKI solar flare"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiSolarFlare"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI solar energetic particle data",
        "action": "Get a DONKI solar energetic particle"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiSolarEnergeticParticle"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve data on DONKI magnetopause crossings",
        "action": "Get a DONKI magnetopause crossing"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiMagnetopauseCrossing"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI radiation belt enhancement data",
        "action": "Get a DONKI radiation belt enhancement"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiRadiationBeltEnhancement"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI high speed stream data",
        "action": "Get a DONKI high speed stream"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiHighSpeedStream"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI WSA+EnlilSimulation data",
        "action": "Get a DONKI wsa enlil simulation"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiWsaEnlilSimulation"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve DONKI notifications data",
        "action": "Get a DONKI notifications"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiNotifications"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve Earth imagery",
        "action": "Get Earth imagery"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "earthImagery"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve Earth assets",
        "action": "Get Earth assets"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "earthAssets"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve Insight Mars Weather Service data",
        "action": "Get Insight Mars Weather Service"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "inSightMarsWeatherService"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve Image and Video Library data",
        "action": "Get image and video library data"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "imageAndVideoLibrary"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve TechTransfer data",
        "action": "Get a TechTransfer data"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "techTransfer"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "get",
    "options": [
      {
        "name": "Get",
        "value": "get",
        "description": "Retrieve Two-Line Element Set data",
        "action": "Get a Two-Line Element Set"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "twoLineElementSet"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Asteroid ID",
    "name": "asteroidId",
    "type": "string",
    "default": "",
    "description": "The ID of the asteroid to be returned",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "asteroidNeoLookup"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Include Close Approach Data",
        "name": "includeCloseApproachData",
        "type": "boolean",
        "default": false,
        "description": "Whether to include all the close approach data in the asteroid lookup"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "asteroidNeoLookup"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Download Image",
    "name": "download",
    "type": "boolean",
    "default": true,
    "description": "By default just the URL of the image is returned. When set to true the image will be downloaded.",
    "displayOptions": {
      "show": {
        "resource": [
          "astronomyPictureOfTheDay"
        ]
      }
    }
  },
  {
    "displayName": "Put Output File in Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "astronomyPictureOfTheDay"
        ],
        "download": [
          true
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Date",
        "name": "date",
        "type": "dateTime",
        "default": "",
        "placeholder": "YYYY-MM-DD"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "astronomyPictureOfTheDay"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Start Date",
        "name": "startDate",
        "type": "dateTime",
        "default": "",
        "placeholder": "YYYY-MM-DD"
      },
      {
        "displayName": "End Date",
        "name": "endDate",
        "type": "dateTime",
        "default": "",
        "placeholder": "YYYY-MM-DD"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "asteroidNeoFeed",
          "donkiCoronalMassEjection",
          "donkiGeomagneticStorm",
          "donkiSolarFlare",
          "donkiSolarEnergeticParticle",
          "donkiMagnetopauseCrossing",
          "donkiRadiationBeltEnhancement",
          "donkiHighSpeedStream",
          "donkiWsaEnlilSimulation",
          "donkiNotifications"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Start Date",
        "name": "startDate",
        "type": "dateTime",
        "default": "",
        "placeholder": "YYYY-MM-DD"
      },
      {
        "displayName": "End Date",
        "name": "endDate",
        "type": "dateTime",
        "default": "",
        "placeholder": "YYYY-MM-DD"
      },
      {
        "displayName": "Location",
        "name": "location",
        "type": "options",
        "default": "ALL",
        "description": "The location of the geomagnetic storm",
        "options": [
          {
            "name": "All",
            "value": "ALL"
          },
          {
            "name": "Earth",
            "value": "earth"
          },
          {
            "name": "Messenger",
            "value": "MESSENGER"
          },
          {
            "name": "Stereo A",
            "value": "STEREO A"
          },
          {
            "name": "Stereo B",
            "value": "STEREO B"
          }
        ]
      },
      {
        "displayName": "Catalog",
        "name": "catalog",
        "type": "options",
        "default": "ALL",
        "description": "The catalog of the geomagnetic storm",
        "options": [
          {
            "name": "All",
            "value": "ALL"
          },
          {
            "name": "SWRC Catalog",
            "value": "SWRC_CATALOG"
          },
          {
            "name": "Winslow Messenger ICME Catalog",
            "value": "WINSLOW_MESSENGER_ICME_CATALOG"
          }
        ]
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "donkiInterplanetaryShock"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Latitude",
    "name": "lat",
    "type": "number",
    "default": "",
    "description": "Latitude for the location of the image",
    "displayOptions": {
      "show": {
        "resource": [
          "earthImagery",
          "earthAssets"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Longitude",
    "name": "lon",
    "type": "number",
    "default": "",
    "description": "Longitude for the location of the image",
    "displayOptions": {
      "show": {
        "resource": [
          "earthImagery",
          "earthAssets"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Put Output File in Field",
    "name": "binaryPropertyName",
    "type": "string",
    "default": "data",
    "required": true,
    "displayOptions": {
      "show": {
        "operation": [
          "get"
        ],
        "resource": [
          "earthImagery"
        ]
      }
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Date",
        "name": "date",
        "type": "dateTime",
        "default": "",
        "placeholder": "YYYY-MM-DD",
        "description": "Date of the image"
      },
      {
        "displayName": "Degrees",
        "name": "dim",
        "type": "number",
        "default": "",
        "placeholder": "0.025",
        "description": "Width and height of the image in degrees"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "earthImagery",
          "earthAssets"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Return All",
    "name": "returnAll",
    "type": "boolean",
    "default": false,
    "description": "Whether to return all results or only up to a given limit",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 20,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1
    }
  }
]', '[
  {
    "operation": "get",
    "name": "Get",
    "description": "Get the Astronomy Picture of the Day"
  }
]', '[
  {
    "name": "nasaApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
