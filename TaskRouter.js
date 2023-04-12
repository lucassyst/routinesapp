import React from "react";
import { createNativeStackNavigator } from "@react-navigation/native-stack";

import TaskList from "./screens/TaskList";
import TaskForm from "./screens/TaskForm";

const Stack = createNativeStackNavigator();

export default function TaskRouter() {
    return <Stack.Navigator>
        <Stack.Screen name="TaskList" component={TaskList} />
        <Stack.Screen name="TaskForm" component={TaskForm} />
    </Stack.Navigator>
}