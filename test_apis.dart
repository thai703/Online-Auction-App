import 'dart:convert';
import 'dart:io';

const baseUrl = 'http://localhost:8123';

Future<String?> login(String email, String password) async {
  final client = HttpClient();
  try {
    final req = await client.postUrl(Uri.parse('$baseUrl/api/auth/login'));
    req.headers.contentType = ContentType.json;
    req.write(jsonEncode({'email': email, 'password': password}));
    final res = await req.close();
    final body = await res.transform(utf8.decoder).join();
    print('Login [$email] (${res.statusCode}): $body');
    if (res.statusCode == 200) {
      final json = jsonDecode(body);
      // Let's adapt to whatever the backend returns
      if (json['data'] != null && json['data']['token'] != null) return json['data']['token'];
      if (json['token'] != null) return json['token'];
      if (json['accessToken'] != null) return json['accessToken'];
    }
    return null;
  } catch (e) {
    print('Login failed: $e');
    return null;
  } finally {
    client.close();
  }
}

Future<void> testEndpoint(String name, String path, String token) async {
  final client = HttpClient();
  try {
     final req = await client.getUrl(Uri.parse('$baseUrl$path'));
     req.headers.add('Authorization', 'Bearer $token');
     final res = await req.close();
     final body = await res.transform(utf8.decoder).join();
     print('$name [$path] (${res.statusCode}): ${body.length > 500 ? body.substring(0, 500) + '...' : body}');
  } catch (e) {
     print('$name failed: $e');
  } finally {
    client.close();
  }
}

Future<void> main() async {
  print('--- Testing Seller ---');
  final sellerToken = await login('nguyenhaidang231175@gmail.com', 'Tt20122019&');
  
  if (sellerToken != null) {
     await testEndpoint('Seller Dashboard', '/api/dashboard', sellerToken);
     await testEndpoint('Seller Auctions', '/api/seller/auctions', sellerToken);
  }

  print('\n--- Testing Buyer 1 ---');
  final buyerToken = await login('nguyendang.231075@gmail.com', 'Tt20122019&');
  if (buyerToken != null) {
     await testEndpoint('Buyer Dashboard', '/api/dashboard', buyerToken);
     await testEndpoint('Buyer My Bids', '/api/bids/my', buyerToken);
     await testEndpoint('Buyer Won Auctions', '/api/bids/won', buyerToken);
     await testEndpoint('Buyer Wallet', '/api/wallet', buyerToken);
  }

  print('\n--- Testing Buyer 2 ---');
  await login('toan@gmail.com', 'Tt20122019&');
}
