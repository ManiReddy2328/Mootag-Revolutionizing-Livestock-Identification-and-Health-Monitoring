#include <Wire.h>
#include <Adafruit_Sensor.h>
#include <Adafruit_BMP085_U.h>
#include <WiFi.h>
#include <time.h>
#include <HTTPClient.h>
#include <ArduinoJson.h>

/* This driver uses the Adafruit unified sensor library (Adafruit_Sensor),
   which provides a common 'type' for sensor data and some helper functions.
   
   Connections for XIAO ESP32C3
   ============================
   Connect SCL to D5 (GPIO7)
   Connect SDA to D4 (GPIO6)
   Connect VDD to 3V3
   Connect GND to GND
*/

// WiFi credentials
const char* ssid = "EMBRACE_CLASSROOM";
const char* password = "12345678901!2@";

// NTP server for IST (Indian Standard Time)
const char* ntpServer = "pool.ntp.org";
const long gmtOffset_sec = 19800;  // IST is UTC+5:30 (5*3600 + 30*60 = 19800)
const int daylightOffset_sec = 0;  // IST doesn't observe daylight saving

// Supabase credentials
const char* supabaseUrl = "https://yxldcqikxllkueocymyp.supabase.co";
const char* supabaseKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl4bGRjcWlreGxsa3Vlb2N5bXlwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAxMzk3NTMsImV4cCI6MjA3NTcxNTc1M30.SYMoaX6M4vJfD4Tv0Ho08aaRxp_1jhxyyK5-SqkUiRE";
const char* tableName = "cow_010_max";
   
Adafruit_BMP085_Unified bmp = Adafruit_BMP085_Unified(10085);

/**************************************************************************/
/*
    Connect to WiFi network
*/
/**************************************************************************/
void connectToWiFi() {
  Serial.print("Connecting to WiFi: ");
  Serial.println(ssid);
  
  WiFi.begin(ssid, password);
  
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  
  Serial.println("");
  Serial.println("WiFi connected!");
  Serial.print("IP address: ");
  Serial.println(WiFi.localIP());
}

/**************************************************************************/
/*
    Configure NTP for IST time
*/
/**************************************************************************/
void configureTime() {
  Serial.println("Configuring time for IST...");
  configTime(gmtOffset_sec, daylightOffset_sec, ntpServer);
  
  // Wait for time to be set
  struct tm timeinfo;
  while (!getLocalTime(&timeinfo)) {
    delay(1000);
    Serial.println("Waiting for time...");
  }
  
  Serial.println("Time configured successfully!");
}

/**************************************************************************/
/*
    Upload temperature data to Supabase
*/
/**************************************************************************/
void uploadToSupabase(float temperature) {
  if (WiFi.status() != WL_CONNECTED) {
    Serial.println("WiFi not connected, skipping upload");
    return;
  }

  HTTPClient http;
  http.begin(String(supabaseUrl) + "/rest/v1/" + tableName);
  http.addHeader("Content-Type", "application/json");
  http.addHeader("apikey", supabaseKey);
  http.addHeader("Authorization", "Bearer " + String(supabaseKey));
  http.addHeader("Prefer", "return=minimal");

  // Create JSON payload
  DynamicJsonDocument doc(1024);
  doc["temperature"] = temperature;
  doc["health"] = (temperature >= 39.5) ? "Sick" : 
                  (temperature >= 39.1) ? "Monitoring" : "Healthy";
  doc["esp32_status"] = "Online";
  doc["age"] = 4;

  String jsonString;
  serializeJson(doc, jsonString);

  Serial.print("Uploading to Supabase: ");
  Serial.println(jsonString);

  int httpResponseCode = http.POST(jsonString);
  
  if (httpResponseCode > 0) {
    String response = http.getString();
    Serial.print("HTTP Response Code: ");
    Serial.println(httpResponseCode);
    if (httpResponseCode == 201) {
      Serial.println("Data uploaded successfully!");
    } else {
      Serial.print("Upload failed: ");
      Serial.println(response);
    }
  } else {
    Serial.print("HTTP Error: ");
    Serial.println(httpResponseCode);
  }

  http.end();
}

/**************************************************************************/
/*
    Arduino setup function (automatically called at startup)
*/
/**************************************************************************/
void setup(void) 
{
  Serial.begin(115200);  // Changed to 115200 for ESP32C3
  delay(1000);  // Give serial time to initialize
  
  Serial.println("Temperature Sensor with IST Timestamp"); 
  Serial.println("");
  
  /* Connect to WiFi */
  connectToWiFi();
  
  /* Configure time for IST */
  configureTime();
  
  /* Initialize I2C with XIAO ESP32C3 pins */
  Wire.begin(6, 7);  // SDA=GPIO6 (D4), SCL=GPIO7 (D5)
  
  /* Initialise the sensor */
  if(!bmp.begin())
  {
    /* There was a problem detecting the BMP085 ... check your connections */
    Serial.print("Ooops, no BMP085 detected ... Check your wiring or I2C ADDR!");
    while(1);
  }
  
  /* Sensor initialized successfully */
  Serial.println("Temperature sensor ready!");
  Serial.println("Starting temperature readings with IST timestamps...");
  Serial.println("");
}

/**************************************************************************/
/*
    Arduino loop function, called once 'setup' is complete (your own code
    should go here)
*/
/**************************************************************************/
void loop(void) 
{
  /* Get temperature from the BMP085 */
  float temperature;
  bmp.getTemperature(&temperature);
  
  /* Get current IST time */
  struct tm timeinfo;
  if (getLocalTime(&timeinfo)) {
    /* Format and display IST timestamp */
    Serial.print(timeinfo.tm_mday < 10 ? "0" : "");
    Serial.print(timeinfo.tm_mday);
    Serial.print("/");
    Serial.print((timeinfo.tm_mon + 1) < 10 ? "0" : "");
    Serial.print(timeinfo.tm_mon + 1);
    Serial.print("/");
    Serial.print(timeinfo.tm_year + 1900);
    Serial.print(", ");
    Serial.print(timeinfo.tm_hour < 10 ? "0" : "");
    Serial.print(timeinfo.tm_hour);
    Serial.print(":");
    Serial.print(timeinfo.tm_min < 10 ? "0" : "");
    Serial.print(timeinfo.tm_min);
    Serial.print(":");
    Serial.print(timeinfo.tm_sec < 10 ? "0" : "");
    Serial.print(timeinfo.tm_sec);
    Serial.print(" - Temperature: ");
    Serial.print(temperature);
    Serial.println(" C");
    
    /* Upload to Supabase */
    uploadToSupabase(temperature);
  } else {
    Serial.println("Failed to get time - Temperature: ");
    Serial.print(temperature);
    Serial.println(" C");
    
    /* Still upload to Supabase even without timestamp */
    uploadToSupabase(temperature);
  }
  
  delay(60000);
}