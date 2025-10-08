"""Simple Task Tracker - implementations"""

impl create_task.api_create {
    new_task = root ++> Task(self.title, self.description, False);
    report {"status":"created",
            "task": {"id": new_task.id,
                     "title": new_task.title,
                     "completed": new_task.completed}};
}

impl get_tasks.list_all {
    all_tasks = [-->(`?Task)];
    tasks_data = [
        {"id": n.id,
         "title": n.title,
         "description": n.description,
         "completed": n.completed,
         "created_at": n.created_at}
        for n in all_tasks
    ];
    report {"total": len(tasks_data), "tasks": tasks_data};
}

impl get_task.fetch {
    all_tasks = [-->(`?Task)];
    matches = [
      {"id": n.id, "title": n.title, "description": n.description, "completed": n.completed, "created_at": n.created_at}
      for n in all_tasks if n.id == self.id
    ];
    if len(matches) > 0 {
        report {"found": matches[0]};
    } else {
        report {"error": "not_found", "id": self.id};
    }
}
