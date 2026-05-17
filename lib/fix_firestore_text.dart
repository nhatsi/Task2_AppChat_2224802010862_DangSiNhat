import 'package:cloud_firestore/cloud_firestore.dart';

class FixFirestoreText {
  static Future<void> run() async {
    final db = FirebaseFirestore.instance;

    final groupUpdates = {
      'seed_group_01': {
        'groupName': 'Flutter Team',
        'lastMessage': 'Welcome to Flutter Team!',
      },
      'seed_group_02': {
        'groupName': 'Firebase Chat',
        'lastMessage': 'Firestore realtime is working.',
      },
      'seed_group_03': {
        'groupName': 'Mobile App Class',
        'lastMessage': 'Exercise 2 gan xong roi.',
      },
      'seed_group_04': {
        'groupName': 'UI UX Design',
        'lastMessage': 'Mau giao dien da dep hon.',
      },
      'seed_group_05': {
        'groupName': 'Backend Firebase',
        'lastMessage': 'Auth va Firestore OK.',
      },
      'seed_group_06': {
        'groupName': 'Study Group',
        'lastMessage': 'Chuan bi bao cao thoi.',
      },
      'seed_group_07': {
        'groupName': 'Project Demo',
        'lastMessage': 'Demo chat realtime thanh cong.',
      },
    };

    for (final entry in groupUpdates.entries) {
      await db.collection('groups').doc(entry.key).update(entry.value);
    }

    final userUpdates = {
      'seed_user_01': {'name': 'Minh Anh', 'status': 'Flutter developer'},
      'seed_user_02': {'name': 'Gia Huy', 'status': 'Dang hoc Firebase'},
      'seed_user_03': {'name': 'Ngoc Mai', 'status': 'Available'},
      'seed_user_04': {'name': 'Tuan Kiet', 'status': 'Busy'},
      'seed_user_05': {'name': 'Thanh Truc', 'status': 'Let chat!'},
      'seed_user_06': {'name': 'Quang Huy', 'status': 'Mobile app student'},
      'seed_user_07': {'name': 'Bao Ngoc', 'status': 'Online'},
      'seed_user_08': {'name': 'Duc Nam', 'status': 'Coding...'},
      'seed_user_09': {'name': 'Hoang Phuc', 'status': 'Firebase chat demo'},
      'seed_user_10': {'name': 'Lan Vy', 'status': 'Hello there!'},
    };

    for (final entry in userUpdates.entries) {
      await db.collection('users').doc(entry.key).update(entry.value);
    }

    for (final groupId in groupUpdates.keys) {
      final messages = await db
          .collection('groupChatChannel')
          .doc(groupId)
          .collection('messages')
          .get();

      for (final msg in messages.docs) {
        final data = msg.data();
        final content = (data['content'] ?? '').toString();
        final receiverName = (data['receiverName'] ?? '').toString();

        String fixedContent = content
            .replaceAll('Xin chào', 'Xin chao')
            .replaceAll('chào', 'chao')
            .replaceAll('Chào', 'Chao');

        String fixedReceiverName = receiverName
            .replaceAll('Ð', 'D')
            .replaceAll('d', 'd');

        await msg.reference.update({
          'content': fixedContent,
          'receiverName': fixedReceiverName,
        });
      }
    }

    print('FIX UTF8 TEXT DONE');
  }
}

