# chat_app

A new Flutter project.

## Getting Started

## Chat PKI 🔐 - Secure Messaging Application

## Description
A Flutter-based chat application implementing hybrid encryption combining RSA and AES algorithms to ensure message confidentiality.

## Features
Hybrid RSA + AES encryption: Optimal communication security

Split-screen interface: Simultaneous visualization of both conversation sides

Customizable avatars: Import images from gallery

Hide mode: Show/hide message content

Anti-screenshot protection: Screenshot disabling

Real-time messages: Synchronization via Firebase Firestore

## Security Mechanism
Encryption Process
RSA Generation: Key pair (2048 bits) for each user

AES Encryption: Plain text → Encrypted text with AES key

RSA Encryption: AES key encrypted with recipient's public key

Transmission: Encrypted message + Encrypted AES key

-----------------------------------------------------------
A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
