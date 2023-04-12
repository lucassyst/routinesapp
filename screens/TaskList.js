import { StyleSheet, Text, View, SafeAreaView, Button, FlatList } from "react-native";
import { useState, useEffect } from "react";
import { IconButton, Card } from 'react-native-paper';
import { useNavigation } from "@react-navigation/native";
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
      <View>
        <IconButton
                    icon="plus"
                    size={20}
                    onPress={() => navigation.navigate('TaskForm')} />
      </View>
      <SafeAreaView style={styles.container}>
      {tasks.length > 0 
        ? <FlatList data={tasks} renderItem={({item}) =>
        <>  
            <Card style={styles.card}>
              <Text style={styles.itens}>{item.name}</Text>
              <Text style={styles.itens}>{item.hour}</Text>
              <Text style={styles.itens}>{item.time}</Text>
              <IconButton
                  style={styles.itens}
                  icon="pencil"
                  size={20}
                  onPress={() => setInputs(item)} />
              <IconButton
                  style={styles.itens}
                  icon="delete"
                  size={20}
                  onPress={() => deleteMutation(item.id)} />
              </Card>
        </>} >
            </FlatList> 
        : <View style={styles.container}> 
            <Text>Você não possui nenhuma tarefa. Crie uma para começar o dia.</Text>
            <Button onPress={() => navigation.navigate('TaskForm')} title={"Criar Tarefa"} />
          </View>
        }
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
  card: {
    display: "flex",
    flexDirection: "row",
  },
});
