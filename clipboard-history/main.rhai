fn on_load() {
    register_command("clip-add", "Enregistrer et copier un texte", "cmd_add");
    register_command("clip-list", "Afficher l'historique du plugin", "cmd_list");
    register_command("clip-copy", "Recopier le dernier texte", "cmd_copy");
    register_command("clip-clear", "Effacer l'historique", "cmd_clear");
}

fn cmd_add(args) {
    let value = str_trim(args);
    if value == "" { return "Utilisation : /clip-add texte"; }
    let old = storage_get("history");
    let history = value + "\n" + if old == () { "" } else { old };
    storage_set("history", history);
    clipboard_set(value);
    "📋 Texte enregistré et copié."
}

fn cmd_list(args) {
    let history = storage_get("history");
    if history == () || history == "" { return "Historique vide."; }
    "📋 Historique du plugin :\n" + history
}

fn cmd_copy(args) {
    let history = storage_get("history");
    if history == () || history == "" { return "Historique vide."; }
    clipboard_set(history.split("\n")[0]);
    "✅ Dernier texte recopié."
}

fn cmd_clear(args) {
    storage_remove("history");
    "🗑️ Historique effacé."
}
