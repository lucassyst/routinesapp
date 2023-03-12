export function saveTask(data) {
  console.log("tasksave",data)
  return `mutation {
            taskSave(
            task: {
              id: ${data.id || null},
              time: ${data.time},
              hour: "${data.hour}",
              name: "${data.name}",
              description: "${data.description}",
            })
            {
              id
            }
    }`;
}

export function deleteTask(idTask) {
  console.log("taskId:", idTask);
  return `mutation {
            taskDelete(
              idTask: ${idTask}
            )
    }`;
}

export function listTasks() {
  return `{
    listAllTasks {
            id
            time
            hour
            name
            description
        }
    }`;
}
