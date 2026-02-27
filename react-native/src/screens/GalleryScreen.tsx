import React from 'react';
import { View, StyleSheet } from 'react-native';
import { ImageGrid } from '../components/ImageGrid';

export const GalleryScreen = () => {
  return (
    <View style={styles.container}>
      <ImageGrid />
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#F5F5F5',
  },
});
