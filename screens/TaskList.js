import { StyleSheet, Text, View, IconButton, SafeAreaView } from "react-native";
import { useState, useEffect } from "react";
import { useNavigation } from "@react-navigation/native";
import { createNativeStackNavigator } from "@react-navigation/native-stack";
import { listTasks } from "../TaskQuery";
import { GraphQLProvider } from "../GraphQL";

export default function TaskList() {
  const [tasks, setTasks] = useState([]);

  const navigation = useNavigation();

  const listAllTasks = async () => {
    const query = listTasks();
    GraphQLProvider(query)
      .then((res) => {
        console.log(res.listAllTasks);
        setTasks(res.listAllTasks);
      })
      .catch((error) => {
        console.error("==> error ==> ", error);
      });
  };

  useEffect(() => {
    listAllTasks();
  }, []);

  return (
    <>
      <SafeAreaView style={styles.container}>
        <View style={styles.container}>
          <IconButton
            style={styles.itens}
            icon="pencil"
            size={20}
            onPress={() => navigation.navigate("TaskForm", {})}
          />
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
        </View>
      </SafeAreaView>
    </>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    paddingTop: 30,
    backgroundColor: "white",
    alignItems: "center",
    justifyContent: "center",
  },
  containerList: {
    flex: 1,
    flexDirection: "row",
    alignItems: "center",
  },
  itens: {
    margin: 10,
  },
});
