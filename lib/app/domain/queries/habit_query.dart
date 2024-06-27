
String habitSave(String data) {
  return '''
    mutation {
      habitSave(habit: $data) {
        id
      }
    }
  ''';
}

String habitSaveAll(List<String> data) {
  return '''
    mutation {
      habitSaveAll(habits: $data)
    }
  ''';
}

String habitSync(List<String> data) {
  return '''
    mutation {
      syncHabit(habits: $data) {
        id
        uuid
        name
        description
        beginDate
        hour
        frequency
        cue
        action
        reward
        sequence
        isSync
        isDone
        isActive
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

String habitFindAll() {
  return '''
    query {
      listAllHabits {
        id
        uuid
        name
        description
        beginDate
        hour
        frequency
        cue
        action
        reward
        sequence
        isSync
        isDone
        isActive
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

