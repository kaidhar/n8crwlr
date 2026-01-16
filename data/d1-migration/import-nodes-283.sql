-- Node Data Import for Cloudflare D1 (Part 283/525)
-- Generated: 2025-10-03T05:06:10.627Z
-- Nodes 283-283 of 525

INSERT OR REPLACE INTO nodes (node_type, package_name, display_name, description, category, development_style, is_ai_tool, is_ai_agent, ai_node_type, is_trigger, is_webhook, is_versioned, version, documentation, properties_schema, operations, credentials_required, outputs, output_names, updated_at) VALUES ('nodes-base.openWeatherMap', 'n8n-nodes-base', 'OpenWeatherMap', 'Gets current and future weather information', 'input', 'programmatic', 1, 0, NULL, 0, 0, 0, '1', NULL, '[
  {
    "displayName": "Operation",
    "name": "operation",
    "type": "options",
    "default": "currentWeather",
    "options": [
      {
        "name": "Current Weather",
        "value": "currentWeather",
        "description": "Returns the current weather data",
        "action": "Return current weather data"
      },
      {
        "name": "5 Day Forecast",
        "value": "5DayForecast",
        "description": "Returns the weather data for the next 5 days",
        "action": "Return weather data for the next 5 days"
      }
    ],
    "noDataExpression": true
  },
  {
    "displayName": "Format",
    "name": "format",
    "type": "options",
    "default": "metric",
    "description": "The format in which format the data should be returned",
    "options": [
      {
        "name": "Imperial",
        "value": "imperial",
        "description": "Fahrenheit | miles/hour"
      },
      {
        "name": "Metric",
        "value": "metric",
        "description": "Celsius | meter/sec"
      },
      {
        "name": "Scientific",
        "value": "standard",
        "description": "Kelvin | meter/sec"
      }
    ]
  },
  {
    "displayName": "Location Selection",
    "name": "locationSelection",
    "type": "options",
    "default": "cityName",
    "description": "How to define the location for which to return the weather",
    "options": [
      {
        "name": "City Name",
        "value": "cityName"
      },
      {
        "name": "City ID",
        "value": "cityId"
      },
      {
        "name": "Coordinates",
        "value": "coordinates"
      },
      {
        "name": "Zip Code",
        "value": "zipCode"
      }
    ]
  },
  {
    "displayName": "City",
    "name": "cityName",
    "type": "string",
    "default": "",
    "description": "The name of the city to return the weather of",
    "required": true,
    "displayOptions": {
      "show": {
        "locationSelection": [
          "cityName"
        ]
      }
    }
  },
  {
    "displayName": "City ID",
    "name": "cityId",
    "type": "number",
    "default": 160001123,
    "description": "The ID of city to return the weather of. List can be downloaded here: http://bulk.openweathermap.org/sample/.",
    "required": true,
    "displayOptions": {
      "show": {
        "locationSelection": [
          "cityId"
        ]
      }
    }
  },
  {
    "displayName": "Latitude",
    "name": "latitude",
    "type": "string",
    "default": "",
    "description": "The latitude of the location to return the weather of",
    "required": true,
    "displayOptions": {
      "show": {
        "locationSelection": [
          "coordinates"
        ]
      }
    }
  },
  {
    "displayName": "Longitude",
    "name": "longitude",
    "type": "string",
    "default": "",
    "description": "The longitude of the location to return the weather of",
    "required": true,
    "displayOptions": {
      "show": {
        "locationSelection": [
          "coordinates"
        ]
      }
    }
  },
  {
    "displayName": "Zip Code",
    "name": "zipCode",
    "type": "string",
    "default": "",
    "description": "The ID of city to return the weather of. List can be downloaded here: http://bulk.openweathermap.org/sample/.",
    "required": true,
    "displayOptions": {
      "show": {
        "locationSelection": [
          "zipCode"
        ]
      }
    }
  },
  {
    "displayName": "Language",
    "name": "language",
    "type": "string",
    "default": "",
    "description": "The two letter language code to get your output in (eg. en, de, ...)."
  }
]', '[
  {
    "operation": "currentWeather",
    "name": "Current Weather",
    "description": "Returns the current weather data"
  },
  {
    "operation": "5DayForecast",
    "name": "5 Day Forecast",
    "description": "Returns the weather data for the next 5 days"
  }
]', '[
  {
    "name": "openWeatherMapApi",
    "required": true
  }
]', '[
  "main"
]', NULL, 1759383153);
