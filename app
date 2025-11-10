// App.js
import React, { useState } from 'react';
import { StyleSheet, Text, View, TextInput, Button, FlatList, Alert } from 'react-native';

  const [task, setTask] = useState('');
  const [tasks, setTasks] = useState([]);

  const addTask = () => {
    if (task.trim() === '') {
      Alert.alert('Error', 'Please enter a task.');
      return;
    }
    setTasks([...tasks, { id: Math.random().toString(), value: task }]);
    setTask('');
  };

  const removeTask = (taskId) => {
    setTasks((prevTasks) => prevTasks.filter((t) => t.id !== taskId));
  };

  return (
    <View style={styles.container}>
      <Text style={styles.title}>StudyBuddy</Text>

      {/* Input for new task */}
      <View style={styles.inputContainer}>
        <TextInput
          placeholder="Enter your task"
          style={styles.input}
          value={task}
          onChangeText={setTask}
        />
        <Button title="Add" onPress={addTask} />
      </View>

      {/* Task List */}
      <FlatList
        data={tasks}
        keyExtractor={(item) => item.id}
        renderItem={({ item }) => (
          <View style={styles.taskItem}>
            <Text>{item.value}</Text>
            <Button title="Done" onPress={() => removeTask(item.id)} />
          </View>
        )}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    padding: 30,
    backgroundColor: '#f0f8ff',
  },
  title: {
    fontSize: 28,
    fontWeight: 'bold',
    marginBottom: 20,
    textAlign: 'center',
    color: '#2e8b57',
  },
  inputContainer: {
    flexDirection: 'row',
    marginBottom: 20,
  },
  input: {
    borderBottomWidth: 1,
    borderColor: '#2e8b57',
    flex: 1,
    marginRight: 10,
    paddingVertical: 5,
  },
  taskItem: {
    padding: 10,
    marginVertical: 5,
    backgroundColor: '#d3f4ff',
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
});
