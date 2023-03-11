export function saveTask(data) {
  console.log("queryData:", data);
  return `mutation {
            taskSave(
            task: {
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
            time
            hour
            name
            description
        }
    }`;
}
