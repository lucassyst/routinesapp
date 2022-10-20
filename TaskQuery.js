export function saveTask(data) {
  console.log("queryData:", data);
  return `mutation {
            taskSave(
            task: {
              id: ${data.id || 0},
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

export function listTaks() {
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
