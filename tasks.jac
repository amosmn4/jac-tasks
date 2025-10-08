"""Simple Task Tracker - declaration file"""

import uuid;
import datetime;

node Task {
    has title: str;
    has description: str = "";
    has completed: bool = False;
    # id and created_at default values are generated if not provided
    has id: str = str(uuid.uuid4());
    has created_at: str = datetime.datetime.now(datetime.timezone.utc).isoformat();
}

# declare a POST endpoint to create a task
walker create_task {
    has title: str;
    has description: str = "";
    obj __specs__ {
        static has methods: list = ["post"];
        static has auth: bool = False;
    }
    can api_create with `root entry;
}

# declare a GET endpoint to list all tasks
walker get_tasks {
    obj __specs__ {
        static has methods: list = ["get"];
        static has auth: bool = False;
    }
    can list_all with `root entry;
}

# declare a POST/GET endpoint to fetch a single task by id
walker get_task {
    has id: str;
    obj __specs__ {
        static has methods: list = ["post","get"];
        static has auth: bool = False;
    }
    can fetch with `root entry;
}

# CLI demo when running `jac run tasks.jac`
with entry:__main__ {
    root ++> Task("Buy groceries", "Milk, eggs, bread");
    root ++> Task("Read book", "Finish chapter 4");
    # spawn the listing walker (this will print/report in CLI mode)
    root spawn get_tasks();
}
