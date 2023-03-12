import { Text, TextInput, View, StyleSheet } from "react-native";

export default function TextField({ label, ...inputProps }) {
  console.log(label);
  return (
    <>
      <View style={styles.container}>
        <Text style={styles.label}>{label}</Text>
        <TextInput style={styles.input} {...inputProps} />
      </View>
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
});
