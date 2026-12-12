fn on_load() {
    register_command("trad", "Traduire : /trad fr|en Bonjour", "cmd_translate");
}

fn cmd_translate(args) {
    let input = str_trim(args);
    let parts = input.split(" ");
    if parts.len < 2 { return "Utilisation : /trad fr|en Bonjour tout le monde"; }

    let pair = parts[0];
    if !pair.contains("|") { return "Format attendu : /trad langue_source|langue_cible texte"; }
    let text = input.sub_string(pair.len + 1);
    if text == "" { return "Ajoute le texte à traduire."; }

    let response = json_parse(http_get(
        "https://api.mymemory.translated.net/get?q=" +
        url_encode(text) + "&langpair=" + url_encode(pair)
    ));
    if response.responseData == () { return "Réponse de traduction indisponible."; }

    "🌍 Traduction (" + pair + ") :\n" +
    str(response.responseData.translatedText) + "\nService : MyMemory."
}
