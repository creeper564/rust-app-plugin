fn on_load() {
    register_command("meteo", "Météo actuelle : /meteo Paris", "cmd_weather");
}

fn cmd_weather(args) {
    let city = str_trim(args);
    if city == "" { return "Utilisation : /meteo Paris"; }

    let geo = json_parse(http_get(
        "https://geocoding-api.open-meteo.com/v1/search?name=" +
        url_encode(city) + "&count=1&language=fr&format=json"
    ));

    if geo.results == () || geo.results.len == 0 {
        return "Ville introuvable : " + city;
    }

    let place = geo.results[0];
    let label = place.name;
    if place.country != () { label += ", " + place.country; }

    let weather = json_parse(http_get(
        "https://api.open-meteo.com/v1/forecast?latitude=" +
        str(place.latitude) + "&longitude=" + str(place.longitude) +
        "&current=temperature_2m,apparent_temperature,relative_humidity_2m,wind_speed_10m,weather_code&timezone=auto"
    ));
    let c = weather.current;

    "🌦️ Météo — " + label +
    "\n🌡️ Température : " + str(c.temperature_2m) + " °C" +
    "\n🤗 Ressenti : " + str(c.apparent_temperature) + " °C" +
    "\n💧 Humidité : " + str(c.relative_humidity_2m) + " %" +
    "\n💨 Vent : " + str(c.wind_speed_10m) + " km/h" +
    "\nCode météo : " + str(c.weather_code) +
    "\nDonnées : Open-Meteo."
}
