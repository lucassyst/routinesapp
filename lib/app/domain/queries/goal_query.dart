
String goalSave(String data) {
  return '''
    mutation {
      goalSave(goal: $data) {
        id
      }
    }
  ''';
}

String goalSaveAll(List<String> data) {
  return '''
    mutation {
      goalSaveAll(goals: $data)
    }
  ''';
}

String goalSync(List<String> data) {
  return '''
    mutation {
      syncGoal(goals: $data) {
        id
        name
        description
        deadline
        isSync
        isActive
        uuid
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

String goalFindAll() {
  return '''
    query {
      listAllGoals {
        id
        name
        description
        deadline
        isSync
        isActive
        uuid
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

