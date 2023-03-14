import { StyleSheet, Text, View } from "react-native";

export default function TaskList() {
    {tasks.map((item) => {
        console.log("item:", item);
        return (
          <View style={styles.containerList}>
            <Text style={styles.itens}>{item.name}</Text>
            <Text style={styles.itens}>{item.hour}</Text>
            <Text style={styles.itens}>{item.time}</Text>
            <IconButton
              style={styles.itens}
              icon="pencil"
              size={20}
              onPress={() => setInputs(item)}
            />
            <IconButton
              style={styles.itens}
              icon="delete"
              size={20}
              onPress={() => deleteMutation(item.id)}
            />
          </View>
        );
      })}
}

const styles = StyleSheet.create({
    containerList: {
      flex: 1,
      flexDirection: "row",
      alignItems: "center",
    },
    itens: {
      margin: 10,
    },
  });