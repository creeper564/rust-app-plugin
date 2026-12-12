
fn on_load() {
    register_command("todo", "Afficher les tâches", "cmd_todo");
    register_command("todo-add", "Ajouter une tâche", "cmd_add");
    register_command("todo-clear", "Effacer toutes les tâches", "cmd_clear");

    log_info("Todo Manager chargé !");
}

fn cmd_todo(args) {
    let tasks = storage_get("tasks");

    if tasks == () {
        return "📋 Aucune tâche enregistrée.";
    }

    "📋 TES TÂCHES :\n" + tasks
}

fn cmd_add(args) {
    let task = str_trim(args);

    if task == "" {
        return "Utilisation : /todo-add Acheter du pain";
    }

    let tasks = storage_get("tasks");

    if tasks == () {
        tasks = "";
    }

    if tasks != "" {
        tasks += "\n";
    }

    tasks += "• " + task;

    storage_set("tasks", tasks);

    "✅ Tâche ajoutée : " + task
}

fn cmd_clear(args) {
    storage_set("tasks", "");
    "🗑️ Toutes les tâches ont été effacées."
}
