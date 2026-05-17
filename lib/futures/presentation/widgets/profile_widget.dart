import 'package:flutter/material.dart';

Widget profileWidget({
  String? imageUrl,
  String? name,
  dynamic image,
  VoidCallback? onClicked,
  bool isEdit = false,
}) {
  final url = (imageUrl ?? '').trim();

  Widget avatar;

  if (url.startsWith('http://') || url.startsWith('https://')) {
    avatar = ClipOval(
      child: Image.network(
        url,
        width: 90,
        height: 90,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _defaultAvatar(name);
        },
      ),
    );
  } else {
    avatar = _defaultAvatar(name);
  }

  return GestureDetector(
    onTap: onClicked,
    child: avatar,
  );
}

Widget _defaultAvatar(String? name) {
  final text = (name != null && name.trim().isNotEmpty)
      ? name.trim()[0].toUpperCase()
      : '';

  return Container(
    width: 90,
    height: 90,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0xFFE5E7EB),
    ),
    alignment: Alignment.center,
    child: text.isNotEmpty
        ? Text(
            text,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4B5563),
            ),
          )
        : const Icon(
            Icons.person,
            size: 52,
            color: Color(0xFF4B5563),
          ),
  );
}

