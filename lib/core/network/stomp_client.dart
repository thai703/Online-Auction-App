import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_config.dart';
import '../storage/secure_storage_provider.dart';

class StompService {
  StompClient? client;
  final TokenStorage _tokenStorage;
  bool isConnected = false;

  StompService(this._tokenStorage);

  Future<void> connect({
    required Function(StompFrame) onConnect,
    Function(dynamic)? onDisconnect,
  }) async {
    // If already connected, just call the onConnect callback so the caller can subscribe
    if (isConnected && client != null && client!.isActive) {
      print("STOMP: Already connected, triggering onConnect for subscription.");
      onConnect(StompFrame(command: 'CONNECTED', headers: {}, body: 'Already connected'));
      return;
    }

    final token = await _tokenStorage.getToken();
    final wsUrl = AppConfig.baseUrl.replaceFirst('https', 'wss').replaceFirst('http', 'ws').replaceAll(RegExp(r'/$'), '') + '/ws/raw';
    
    print("STOMP: Initializing connection to $wsUrl...");

    client = StompClient(
      config: StompConfig(
        url: wsUrl,
        onConnect: (frame) {
          isConnected = true;
          print("STOMP: Connection established!");
          onConnect(frame);
        },
        onWebSocketError: (dynamic error) => print("STOMP: WebSocket error: $error"),
        onStompError: (frame) => print("STOMP: Protocol error: ${frame.body}"),
        onDisconnect: (frame) {
          isConnected = false;
          print("STOMP: Connection closed.");
          if (onDisconnect != null) onDisconnect(frame);
        },
        stompConnectHeaders: {
          if (token != null) 'Authorization': 'Bearer $token',
        },
        webSocketConnectHeaders: {
          if (token != null) 'Authorization': 'Bearer $token',
        },
      ),
    );

    client?.activate();
  }

  void disconnect() {
    // Optimization: Only deactivate if we really want to shut down the service
    // For single-screen disposal, we might just want to unsubscribe.
    // However, keeping it as is for now for absolute cleanup.
    if (client != null && client!.isActive) {
      print("STOMP: Deactivating service...");
      client?.deactivate();
      isConnected = false;
    }
  }
}

final stompServiceProvider = Provider<StompService>((ref) {
  final tokenStorage = ref.watch(tokenStorageProvider);
  return StompService(tokenStorage);
});
