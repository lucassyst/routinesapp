import React from "react";
import { createBottomTabNavigator } from "@react-navigation/bottom-tabs";

import TaskRouter from "./TaskRouter";

const Tab = createBottomTabNavigator();

export default function Router() {
  return<Tab.Navigator>
          <Tab.Screen name="Tarefas" component={TaskRouter} />
        </Tab.Navigator>
}
