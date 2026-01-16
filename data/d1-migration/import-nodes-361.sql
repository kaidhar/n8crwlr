-- Node Data Import for Cloudflare D1 (Part 361/525)
-- Generated: 2025-10-03T05:06:11.180Z
-- Nodes 361-361 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.strava', 'n8n-nodes-base', 'Strava', 'Consume Strava API', 'input', 'programmatic', 1, 0, NULL, 0, 0, 1, '1.1', NULL, '[
  {
    "displayName": "Resource",
    "name": "resource",
    "type": "options",
    "default": "activity",
    "options": [
      {
        "name": "Activity",
        "value": "activity"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "create",
    "options": [
      {
        "name": "Create",
        "value": "create",
        "description": "Create a new activity",
        "action": "Create an activity"
      },
      {
        "name": "Get",
        "value": "get",
        "description": "Get an activity",
        "action": "Get an activity"
      },
      {
        "name": "Get Comments",
        "value": "getComments",
        "description": "Get all activity comments",
        "action": "Get all activity comments"
      },
      {
        "name": "Get Kudos",
        "value": "getKudos",
        "description": "Get all activity kudos",
        "action": "Get all activity kudos"
      },
      {
        "name": "Get Laps",
        "value": "getLaps",
        "description": "Get all activity laps",
        "action": "Get all activity laps"
      },
      {
        "name": "Get Many",
        "value": "getAll",
        "description": "Get many activities",
        "action": "Get many activities"
      },
      {
        "name": "Get Streams",
        "value": "getStreams",
        "description": "Get activity streams",
        "action": "Get all activity streams"
      },
      {
        "name": "Get Zones",
        "value": "getZones",
        "description": "Get all activity zones",
        "action": "Get all activity zones"
      },
      {
        "name": "Update",
        "value": "update",
        "description": "Update an activity",
        "action": "Update an activity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ]
      }
    },
    "noDataExpression": true
  },
  {
    "displayName": "Name",
    "name": "name",
    "type": "string",
    "default": "",
    "description": "The name of the activity",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Type",
    "name": "type",
    "type": "string",
    "default": "",
    "description": "Type of activity. For example - Run, Ride etc.",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ],
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Sport Type",
    "name": "sport_type",
    "type": "options",
    "default": "Run",
    "description": "Type of sport",
    "options": [
      {
        "name": "Alpine Ski",
        "value": "AlpineSki"
      },
      {
        "name": "Backcountry Ski",
        "value": "BackcountrySki"
      },
      {
        "name": "Badminton",
        "value": "Badminton"
      },
      {
        "name": "Canoeing",
        "value": "Canoeing"
      },
      {
        "name": "Crossfit",
        "value": "Crossfit"
      },
      {
        "name": "EBike Ride",
        "value": "EBikeRide"
      },
      {
        "name": "Elliptical",
        "value": "Elliptical"
      },
      {
        "name": "EMountain Bike Ride",
        "value": "EMountainBikeRide"
      },
      {
        "name": "Golf",
        "value": "Golf"
      },
      {
        "name": "Gravel Ride",
        "value": "GravelRide"
      },
      {
        "name": "Handcycle",
        "value": "Handcycle"
      },
      {
        "name": "HIIT",
        "value": "HighIntensityIntervalTraining"
      },
      {
        "name": "Hike",
        "value": "Hike"
      },
      {
        "name": "Ice Skate",
        "value": "IceSkate"
      },
      {
        "name": "Inline Skate",
        "value": "InlineSkate"
      },
      {
        "name": "Kayaking",
        "value": "Kayaking"
      },
      {
        "name": "Kitesurf",
        "value": "Kitesurf"
      },
      {
        "name": "Mountain Bike Ride",
        "value": "MountainBikeRide"
      },
      {
        "name": "Nordic Ski",
        "value": "NordicSki"
      },
      {
        "name": "Pickleball",
        "value": "Pickleball"
      },
      {
        "name": "Pilates",
        "value": "Pilates"
      },
      {
        "name": "Racquetball",
        "value": "Racquetball"
      },
      {
        "name": "Ride",
        "value": "Ride"
      },
      {
        "name": "Rock Climbing",
        "value": "RockClimbing"
      },
      {
        "name": "Roller Ski",
        "value": "RollerSki"
      },
      {
        "name": "Rowing",
        "value": "Rowing"
      },
      {
        "name": "Run",
        "value": "Run"
      },
      {
        "name": "Sail",
        "value": "Sail"
      },
      {
        "name": "Skateboard",
        "value": "Skateboard"
      },
      {
        "name": "Snowboard",
        "value": "Snowboard"
      },
      {
        "name": "Snowshoe",
        "value": "Snowshoe"
      },
      {
        "name": "Soccer",
        "value": "Soccer"
      },
      {
        "name": "Squash",
        "value": "Squash"
      },
      {
        "name": "Stair Stepper",
        "value": "StairStepper"
      },
      {
        "name": "Stand Up Paddling",
        "value": "StandUpPaddling"
      },
      {
        "name": "Surfing",
        "value": "Surfing"
      },
      {
        "name": "Swim",
        "value": "Swim"
      },
      {
        "name": "Table Tennis",
        "value": "TableTennis"
      },
      {
        "name": "Tennis",
        "value": "Tennis"
      },
      {
        "name": "Trail Run",
        "value": "TrailRun"
      },
      {
        "name": "Velomobile",
        "value": "Velomobile"
      },
      {
        "name": "Virtual Ride",
        "value": "VirtualRide"
      },
      {
        "name": "Virtual Row",
        "value": "VirtualRow"
      },
      {
        "name": "Virtual Run",
        "value": "VirtualRun"
      },
      {
        "name": "Walk",
        "value": "Walk"
      },
      {
        "name": "Weight Training",
        "value": "WeightTraining"
      },
      {
        "name": "Wheelchair",
        "value": "Wheelchair"
      },
      {
        "name": "Windsurf",
        "value": "Windsurf"
      },
      {
        "name": "Workout",
        "value": "Workout"
      },
      {
        "name": "Yoga",
        "value": "Yoga"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      },
      "hide": {
        "@version": [
          1
        ]
      }
    }
  },
  {
    "displayName": "Start Date",
    "name": "startDate",
    "type": "dateTime",
    "default": "",
    "description": "ISO 8601 formatted date time",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Elapsed Time (Seconds)",
    "name": "elapsedTime",
    "type": "number",
    "default": 0,
    "description": "In seconds",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    },
    "typeOptions": {
      "minValue": 0
    }
  },
  {
    "displayName": "Additional Fields",
    "name": "additionalFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Commute",
        "name": "commute",
        "type": "boolean",
        "default": false,
        "description": "Whether to mark as commute"
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "Description of the activity"
      },
      {
        "displayName": "Distance",
        "name": "distance",
        "type": "number",
        "typeOptions": {
          "minValue": 0
        },
        "default": 0,
        "description": "In meters"
      },
      {
        "displayName": "Trainer",
        "name": "trainer",
        "type": "boolean",
        "default": false,
        "description": "Whether to mark as a trainer activity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "create"
        ]
      }
    }
  },
  {
    "displayName": "Activity ID",
    "name": "activityId",
    "type": "string",
    "default": "",
    "description": "ID or email of activity",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Update Fields",
    "name": "updateFields",
    "type": "collection",
    "default": {},
    "options": [
      {
        "displayName": "Commute",
        "name": "commute",
        "type": "boolean",
        "default": false,
        "description": "Whether to mark as commute"
      },
      {
        "displayName": "Description",
        "name": "description",
        "type": "string",
        "default": "",
        "description": "Description of the activity"
      },
      {
        "displayName": "Gear ID",
        "name": "gear_id",
        "type": "string",
        "default": "",
        "description": "Identifier for the gear associated with the activity. ‘none’ clears gear from activity."
      },
      {
        "displayName": "Mute Activity",
        "name": "hide_from_home",
        "type": "boolean",
        "default": false,
        "description": "Do not publish to Home or Club feeds"
      },
      {
        "displayName": "Name",
        "name": "name",
        "type": "string",
        "default": "",
        "description": "The name of the activity"
      },
      {
        "displayName": "Type",
        "name": "type",
        "type": "string",
        "default": "",
        "description": "Type of activity. For example - Run, Ride etc.",
        "displayOptions": {
          "show": {
            "@version": [
              1
            ]
          }
        }
      },
      {
        "displayName": "Sport Type",
        "name": "sport_type",
        "type": "options",
        "options": [
          {
            "name": "Alpine Ski",
            "value": "AlpineSki"
          },
          {
            "name": "Backcountry Ski",
            "value": "BackcountrySki"
          },
          {
            "name": "Badminton",
            "value": "Badminton"
          },
          {
            "name": "Canoeing",
            "value": "Canoeing"
          },
          {
            "name": "Crossfit",
            "value": "Crossfit"
          },
          {
            "name": "EBike Ride",
            "value": "EBikeRide"
          },
          {
            "name": "Elliptical",
            "value": "Elliptical"
          },
          {
            "name": "EMountain Bike Ride",
            "value": "EMountainBikeRide"
          },
          {
            "name": "Golf",
            "value": "Golf"
          },
          {
            "name": "Gravel Ride",
            "value": "GravelRide"
          },
          {
            "name": "Handcycle",
            "value": "Handcycle"
          },
          {
            "name": "HIIT",
            "value": "HighIntensityIntervalTraining"
          },
          {
            "name": "Hike",
            "value": "Hike"
          },
          {
            "name": "Ice Skate",
            "value": "IceSkate"
          },
          {
            "name": "Inline Skate",
            "value": "InlineSkate"
          },
          {
            "name": "Kayaking",
            "value": "Kayaking"
          },
          {
            "name": "Kitesurf",
            "value": "Kitesurf"
          },
          {
            "name": "Mountain Bike Ride",
            "value": "MountainBikeRide"
          },
          {
            "name": "Nordic Ski",
            "value": "NordicSki"
          },
          {
            "name": "Pickleball",
            "value": "Pickleball"
          },
          {
            "name": "Pilates",
            "value": "Pilates"
          },
          {
            "name": "Racquetball",
            "value": "Racquetball"
          },
          {
            "name": "Ride",
            "value": "Ride"
          },
          {
            "name": "Rock Climbing",
            "value": "RockClimbing"
          },
          {
            "name": "Roller Ski",
            "value": "RollerSki"
          },
          {
            "name": "Rowing",
            "value": "Rowing"
          },
          {
            "name": "Run",
            "value": "Run"
          },
          {
            "name": "Sail",
            "value": "Sail"
          },
          {
            "name": "Skateboard",
            "value": "Skateboard"
          },
          {
            "name": "Snowboard",
            "value": "Snowboard"
          },
          {
            "name": "Snowshoe",
            "value": "Snowshoe"
          },
          {
            "name": "Soccer",
            "value": "Soccer"
          },
          {
            "name": "Squash",
            "value": "Squash"
          },
          {
            "name": "Stair Stepper",
            "value": "StairStepper"
          },
          {
            "name": "Stand Up Paddling",
            "value": "StandUpPaddling"
          },
          {
            "name": "Surfing",
            "value": "Surfing"
          },
          {
            "name": "Swim",
            "value": "Swim"
          },
          {
            "name": "Table Tennis",
            "value": "TableTennis"
          },
          {
            "name": "Tennis",
            "value": "Tennis"
          },
          {
            "name": "Trail Run",
            "value": "TrailRun"
          },
          {
            "name": "Velomobile",
            "value": "Velomobile"
          },
          {
            "name": "Virtual Ride",
            "value": "VirtualRide"
          },
          {
            "name": "Virtual Row",
            "value": "VirtualRow"
          },
          {
            "name": "Virtual Run",
            "value": "VirtualRun"
          },
          {
            "name": "Walk",
            "value": "Walk"
          },
          {
            "name": "Weight Training",
            "value": "WeightTraining"
          },
          {
            "name": "Wheelchair",
            "value": "Wheelchair"
          },
          {
            "name": "Windsurf",
            "value": "Windsurf"
          },
          {
            "name": "Workout",
            "value": "Workout"
          },
          {
            "name": "Yoga",
            "value": "Yoga"
          }
        ],
        "default": "Run",
        "description": "Type of sport",
        "displayOptions": {
          "hide": {
            "@version": [
              1
            ]
          }
        }
      },
      {
        "displayName": "Trainer",
        "name": "trainer",
        "type": "boolean",
        "default": false,
        "description": "Whether to mark as a trainer activity"
      }
    ],
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "update"
        ]
      }
    }
  },
  {
    "displayName": "Activity ID",
    "name": "activityId",
    "type": "string",
    "default": "",
    "description": "ID or email of activity",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "get"
        ]
      }
    }
  },
  {
    "displayName": "Activity ID",
    "name": "activityId",
    "type": "string",
    "default": "",
    "description": "ID or email of activity",
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "getComments",
          "getLaps",
          "getKudos",
          "getZones",
          "getStreams"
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
        "resource": [
          "activity"
        ],
        "operation": [
          "getComments",
          "getLaps",
          "getKudos",
          "getZones"
        ]
      }
    }
  },
  {
    "displayName": "Limit",
    "name": "limit",
    "type": "number",
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "getComments",
          "getLaps",
          "getKudos",
          "getZones"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  },
  {
    "displayName": "Keys",
    "name": "keys",
    "type": "multiOptions",
    "default": [],
    "description": "Desired stream types to return",
    "options": [
      {
        "name": "Altitude",
        "value": "altitude"
      },
      {
        "name": "Cadence",
        "value": "cadence"
      },
      {
        "name": "Distance",
        "value": "distance"
      },
      {
        "name": "Gradient",
        "value": "grade_smooth"
      },
      {
        "name": "Heartrate",
        "value": "heartrate"
      },
      {
        "name": "Latitude / Longitude",
        "value": "latlng"
      },
      {
        "name": "Moving",
        "value": "moving"
      },
      {
        "name": "Temperature",
        "value": "temp"
      },
      {
        "name": "Time",
        "value": "time"
      },
      {
        "name": "Velocity",
        "value": "velocity_smooth"
      },
      {
        "name": "Watts",
        "value": "watts"
      }
    ],
    "required": true,
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "getStreams"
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
        "resource": [
          "activity"
        ],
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
    "default": 50,
    "description": "Max number of results to return",
    "displayOptions": {
      "show": {
        "resource": [
          "activity"
        ],
        "operation": [
          "getAll"
        ],
        "returnAll": [
          false
        ]
      }
    },
    "typeOptions": {
      "minValue": 1,
      "maxValue": 100
    }
  }
]', '[
  {
    "operation": "create",
    "name": "Create",
    "description": "Create a new activity"
  },
  {
    "operation": "get",
    "name": "Get",
    "description": "Get an activity"
  },
  {
    "operation": "getComments",
    "name": "Get Comments",
    "description": "Get all activity comments"
  },
  {
    "operation": "getKudos",
    "name": "Get Kudos",
    "description": "Get all activity kudos"
  },
  {
    "operation": "getLaps",
    "name": "Get Laps",
    "description": "Get all activity laps"
  },
  {
    "operation": "getAll",
    "name": "Get Many",
    "description": "Get many activities"
  },
  {
    "operation": "getStreams",
    "name": "Get Streams",
    "description": "Get activity streams"
  },
  {
    "operation": "getZones",
    "name": "Get Zones",
    "description": "Get all activity zones"
  },
  {
    "operation": "update",
    "name": "Update",
    "description": "Update an activity"
  }
]', '[
  {
    "name": "stravaOAuth2Api",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383155);
