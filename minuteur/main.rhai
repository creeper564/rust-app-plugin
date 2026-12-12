fn on_load() {
    register_command("minuteur", "Préparer une durée : /minuteur 25", "cmd_timer");
    register_command("minuteur-info", "Afficher les durées conseillées", "cmd_info");
}

fn cmd_timer(args) {
    let value = str_trim(args);
    if value == "" { return "Utilisation : /minuteur 25 (de 1 à 240 minutes)."; }
    let minutes = parse_int(value);
    if minutes == () || minutes < 1 || minutes > 240 {
        return "Indique une durée comprise entre 1 et 240 minutes.";
    }
    storage_set("last_duration", minutes);
    "⏱️ Durée préparée : " + str(minutes) +
    " minutes.\nLimite API : aucun déclencheur différé ou notification programmée n'est disponible. Lance cette durée dans l'horloge de ton système."
}

fn cmd_info(args) {
    let last = storage_get("last_duration");
    let result = "⏱️ MINUTEUR\n25 min : concentration\n5 min : pause courte\n15 min : pause longue\n45 min : session longue";
    if last != () { result += "\nDernière durée choisie : " + str(last) + " min."; }
    result
}
