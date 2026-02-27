import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity, Alert, FlatList } from 'react-native';

export const ImageGrid = () => {
  const colors = ['#E91E63', '#9C27B0', '#3F51B5', '#00BCD4', '#4CAF50', '#FF9800'];

  const renderItem = ({ item, index }: { item: string; index: number }) => (
    <TouchableOpacity
      style={[styles.gridItem, { backgroundColor: item }]}
      onPress={() => Alert.alert('Photo', `Photo ${index + 1} clicked`)}
    >
      <Text style={styles.icon}>📷</Text>
      <Text style={styles.text}>Photo {index + 1}</Text>
    </TouchableOpacity>
  );

  return (
    <FlatList
      data={colors}
      renderItem={renderItem}
      keyExtractor={(_, index) => index.toString()}
      numColumns={3}
      contentContainerStyle={styles.container}
      columnWrapperStyle={styles.row}
    />
  );
};

const styles = StyleSheet.create({
  container: {
    padding: 16,
  },
  row: {
    justifyContent: 'space-between',
    marginBottom: 8,
  },
  gridItem: {
    flex: 1,
    aspectRatio: 1,
    borderRadius: 8,
    justifyContent: 'center',
    alignItems: 'center',
    marginHorizontal: 4,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 2,
    elevation: 2,
  },
  icon: {
    fontSize: 32,
    color: 'white',
  },
  text: {
    fontSize: 12,
    color: 'white',
    marginTop: 4,
  },
});
