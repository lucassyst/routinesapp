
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
        uuid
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
          isActive
          uuid
        }
        icon {
          id
          codePoint
          fontFamily
          uuid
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
        uuid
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
          isActive
          uuid
        }
        icon {
          id
          codePoint
          fontFamily
          uuid
        }
      }
    }
  ''';
}