
fn on_load() {
    register_command("note", "Enregistrer une note", "save_note");
    register_command("notes", "Lire la dernière note", "read_note");
    register_command("note-clear", "Supprimer la note", "clear_note");

    log_info("Quick Notes chargé !");
}

fn save_note(args) {
    let content = str_trim(args);

    if content == "" {
        return "Utilisation : /note Ma nouvelle note";
    }

    storage_set("last_note", content);

    notify("Note enregistrée !");

    "📝 Note enregistrée avec succès."
}

fn read_note(args) {
    let content = storage_get("last_note");

    if content == () || content == "" {
        return "📝 Aucune note enregistrée.";
    }

    "📝 DERNIÈRE NOTE :\n" + content
}

fn clear_note(args) {
    storage_remove("last_note");

    "🗑️ Note supprimée."
}
