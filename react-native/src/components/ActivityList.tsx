import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';

export const ActivityList = () => {
  const activities = [
    'Completed task: Update documentation',
    'Added 5 new photos',
    'Changed password',
    'Updated profile picture',
  ];

  return (
    <View style={styles.container}>
      <Text style={styles.title}>Recent Activity</Text>
      <View style={styles.card}>
        <ScrollView style={styles.list}>
          {activities.map((activity, index) => (
            <View key={index} style={styles.item}>
              <Text style={styles.bullet}>• </Text>
              <Text style={styles.text}>{activity}</Text>
            </View>
          ))}
        </ScrollView>
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    padding: 16,
  },
  title: {
    fontSize: 18,
    fontWeight: 'bold',
    marginBottom: 8,
  },
  card: {
    backgroundColor: 'white',
    borderRadius: 8,
    padding: 16,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 2,
    elevation: 2,
    maxHeight: 200,
  },
  list: {
    flexGrow: 0,
  },
  item: {
    flexDirection: 'row',
    marginBottom: 12,
  },
  bullet: {
    fontSize: 14,
  },
  text: {
    fontSize: 14,
    flex: 1,
  },
});
