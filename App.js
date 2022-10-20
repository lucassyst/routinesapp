import { StatusBar } from "expo-status-bar";
import { Button, StyleSheet, Text, TextInput, View } from "react-native";
import { useForm, Controller } from "react-hook-form";
import { saveTask } from "./TaskQuery";
import { GraphQLProvider } from "./GraphQL";

const TextField = ({ label, ...inputProps }) => (
  <View style={styles.container}>
    <Text style={styles.label}>{label}</Text>
    <TextInput style={styles.input} {...inputProps} />
  </View>
);

export default function App() {
  const { control, handleSubmit } = useForm();

  const saveMutation = async (data) => {
    query = saveTask(data);
    GraphQLProvider(query)
      .then(() => {
        console.log("sucess");
      })
      .catch((error) => {
        console.error("==> error ==> ", error);
      });
  };

  const onSubmit = (data) => {
    console.log(data);
    saveMutation(data);
  };
  return (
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
      <StatusBar style="auto" />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 0.5,
    paddingTop: 10,
    backgroundColor: "#fff",
    alignItems: "center",
    justifyContent: "center",
  },
});
