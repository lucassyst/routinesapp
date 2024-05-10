
String taskSave(String data) {
  return '''
      mutation {
        taskSave(task: $data) {
          id
        }
      }
    ''';
}

String taskSaveAll(List<String> data) {
  return '''
    mutation {
      taskSaveAll(tasks: $data)
    }
  ''';
}

String taskSync(List<String> data) {
  return '''
    mutation {
      syncTask(tasks: $data) {
        id
        name
        description
        isDone
        time
        creationDate
        beginTaskDate
        endTaskDate
        isSync
        goal {
          id
          name
          description
          deadline
          isSync
        }
      }
    }
  ''';
}

String taskFindAll() {
  return '''
    query {
      listAllTasks {
        id
        name
        description
        isDone
        time
        creationDate
        beginTaskDate
        endTaskDate
        isSync
        goal {
          id
          name
          description
          deadline
          isSync
        }
      }
    }
  ''';
}