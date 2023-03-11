import {
  Button,
  SafeAreaView,
  StyleSheet,
  Text,
  TextInput,
  View,
} from "react-native";
import { useForm, Controller } from "react-hook-form";
import { saveTask, listTasks, deleteTask } from "./TaskQuery";
import { GraphQLProvider } from "./GraphQL";
import { useState, useEffect } from "react";
import { IconButton } from "react-native-paper";

const TextField = ({ label, ...inputProps }) => (
  <View style={styles.container}>
    <Text style={styles.label}>{label}</Text>
    <TextInput style={styles.input} {...inputProps} />
  </View>
);

export default function App() {
  const { setValue, control, handleSubmit } = useForm();
  const [tasks, setTasks] = useState([]);

  const clearInputs = () => {
    setValue("name", "");
    setValue("time", "");
    setValue("hour", "");
    setValue("description", "");
  };

  const setInputs = (data) => {
    console.log(data);
    setValue("name", data.name);
    setValue("time", `${data.time}`);
    setValue("hour", data.hour);
    setValue("description", data.description);
  };

  const saveMutation = async (data) => {
    mutation = saveTask(data);
    GraphQLProvider(mutation)
      .then(() => {
        console.log("sucess");
        listAllTasks();
        clearInputs();
      })
      .catch((error) => {
        console.error("==> error ==> ", error);
      });
  };

  const deleteMutation = async (id) => {
    mutation = deleteTask(id);
    GraphQLProvider(mutation)
      .then(() => {
        console.log("sucess");
        listAllTasks();
      })
      .catch((error) => {
        console.error("==> error ==> ", error);
      });
  };

  const listAllTasks = async () => {
    console.log("aqui");
    query = listTasks();
    GraphQLProvider(query)
      .then((res) => {
        console.log(res.listAllTasks);
        setTasks(res.listAllTasks);
      })
      .catch((error) => {
        console.error("==> error ==> ", error);
      });
  };

  const onSubmit = (data) => {
    console.log(data);
    saveMutation(data);
  };

  useEffect(() => {
    listAllTasks();
  }, []);

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.container}>
        <Text>Cadastro de tarefa</Text>
        <Controller
          control={control}
          name="name"
          render={({ field: { value, onChange } }) => (
            <TextField
              label={"Nome"}
              placeholder={"Digite seu nome"}
              value={value}
              onChangeText={onChange}
            />
          )}
        />
        <Controller
          control={control}
          name="time"
          render={({ field: { value, onChange } }) => (
            <TextField
              label={"Tempo"}
              placeholder={"Digite o tempo de conclusão"}
              value={value}
              onChangeText={onChange}
            />
          )}
        />
        <Controller
          control={control}
          name="hour"
          render={({ field: { value, onChange } }) => (
            <TextField
              label={"Hora"}
              placeholder={"Digite a hora de inicio"}
              value={value}
              onChangeText={onChange}
            />
          )}
        />
        <Controller
          control={control}
          name="description"
          render={({ field: { value, onChange } }) => (
            <TextField
              label={"Descrição"}
              placeholder={"Digite a descrição"}
              value={value}
              onChangeText={onChange}
            />
          )}
        />

        <Button onPress={handleSubmit(onSubmit)} title={"Salvar"} />
        {tasks.map((item) => {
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
