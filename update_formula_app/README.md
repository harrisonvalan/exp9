# Product Update App

A Flutter application for searching and updating product details in Google Firestore.

## Features

- Search for products by name in the 'products' collection
- Display product details (name, quantity, price)
- Update product quantity and price
- Highlight low stock warnings (quantity < 5)
- Real-time updates to Firestore

## Setup

1. Ensure you have Firebase project set up with Firestore enabled
2. Add your Firebase configuration files (google-services.json for Android, GoogleService-Info.plist for iOS)
3. Pre-populate the 'products' collection in Firestore with documents containing:
   - name (String)
   - quantity (Number)
   - price (Number)

## Usage

1. Enter a product name in the search field
2. Click "Search" to fetch and display product details
3. Modify quantity and price fields as needed
4. Click "Update" to save changes to Firestore

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
