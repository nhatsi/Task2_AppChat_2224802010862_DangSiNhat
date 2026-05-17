import 'package:cloud_firestore/cloud_firestore.dart';

class SeedFirestore {
  static Future<void> run() async {
    final db = FirebaseFirestore.instance;

    final seedDoc = db.collection('seed_meta').doc('task2_seed_v1');
    final seedSnapshot = await seedDoc.get();

    if (seedSnapshot.exists) {
      print('SEED DATA already exists. Skip.');
      return;
    }

    final batch = db.batch();
    final now = Timestamp.now();

    final users = [
      {
        'uid': 'seed_user_01',
        'name': 'Minh Anh',
        'email': 'minhanh@gmail.com',
        'phoneNumber': '0901000001',
        'isOnline': true,
        'status': 'Flutter developer',
        'photoUrl': 'https://i.pravatar.cc/300?img=1',
      },
      {
        'uid': 'seed_user_02',
        'name': 'Gia Huy',
        'email': 'giahuy@gmail.com',
        'phoneNumber': '0901000002',
        'isOnline': false,
        'status': 'Ðang h?c Firebase',
        'photoUrl': 'https://i.pravatar.cc/300?img=2',
      },
      {
        'uid': 'seed_user_03',
        'name': 'Ng?c Mai',
        'email': 'ngocmai@gmail.com',
        'phoneNumber': '0901000003',
        'isOnline': true,
        'status': 'Available',
        'photoUrl': 'https://i.pravatar.cc/300?img=3',
      },
      {
        'uid': 'seed_user_04',
        'name': 'Tu?n Ki?t',
        'email': 'tuankiet@gmail.com',
        'phoneNumber': '0901000004',
        'isOnline': false,
        'status': 'Busy',
        'photoUrl': 'https://i.pravatar.cc/300?img=4',
      },
      {
        'uid': 'seed_user_05',
        'name': 'Thanh Trúc',
        'email': 'thanhtruc@gmail.com',
        'phoneNumber': '0901000005',
        'isOnline': true,
        'status': 'Let chat!',
        'photoUrl': 'https://i.pravatar.cc/300?img=5',
      },
      {
        'uid': 'seed_user_06',
        'name': 'Quang Huy',
        'email': 'quanghuy@gmail.com',
        'phoneNumber': '0901000006',
        'isOnline': false,
        'status': 'Mobile app student',
        'photoUrl': 'https://i.pravatar.cc/300?img=6',
      },
      {
        'uid': 'seed_user_07',
        'name': 'B?o Ng?c',
        'email': 'baongoc@gmail.com',
        'phoneNumber': '0901000007',
        'isOnline': true,
        'status': 'Online',
        'photoUrl': 'https://i.pravatar.cc/300?img=7',
      },
      {
        'uid': 'seed_user_08',
        'name': 'Ð?c Nam',
        'email': 'ducnam@gmail.com',
        'phoneNumber': '0901000008',
        'isOnline': false,
        'status': 'Coding...',
        'photoUrl': 'https://i.pravatar.cc/300?img=8',
      },
      {
        'uid': 'seed_user_09',
        'name': 'Hoàng Phúc',
        'email': 'hoangphuc@gmail.com',
        'phoneNumber': '0901000009',
        'isOnline': true,
        'status': 'Firebase chat demo',
        'photoUrl': 'https://i.pravatar.cc/300?img=9',
      },
      {
        'uid': 'seed_user_10',
        'name': 'Lan Vy',
        'email': 'lanvy@gmail.com',
        'phoneNumber': '0901000010',
        'isOnline': false,
        'status': 'Hello there!',
        'photoUrl': 'https://i.pravatar.cc/300?img=10',
      },
    ];

    for (final user in users) {
      final ref = db.collection('users').doc(user['uid'] as String);
      batch.set(ref, user);
    }

    final groups = [
      {
        'groupId': 'seed_group_01',
        'groupName': 'Flutter Team',
        'groupProfileImage': 'https://picsum.photos/seed/flutter-team/400/400',
        'joinUsers': '4',
        'limitUsers': '20',
        'uid': 'seed_user_01',
        'lastMessage': 'Welcome to Flutter Team!',
      },
      {
        'groupId': 'seed_group_02',
        'groupName': 'Firebase Chat',
        'groupProfileImage': 'https://picsum.photos/seed/firebase-chat/400/400',
        'joinUsers': '5',
        'limitUsers': '25',
        'uid': 'seed_user_02',
        'lastMessage': 'Firestore realtime is working.',
      },
      {
        'groupId': 'seed_group_03',
        'groupName': 'Mobile App Class',
        'groupProfileImage': 'https://picsum.photos/seed/mobile-app-class/400/400',
        'joinUsers': '8',
        'limitUsers': '30',
        'uid': 'seed_user_03',
        'lastMessage': 'Exercise 2 g?n xong r?i.',
      },
      {
        'groupId': 'seed_group_04',
        'groupName': 'UI UX Design',
        'groupProfileImage': 'https://picsum.photos/seed/ui-ux-design/400/400',
        'joinUsers': '6',
        'limitUsers': '15',
        'uid': 'seed_user_04',
        'lastMessage': 'Màu giao di?n dã d?p hon.',
      },
      {
        'groupId': 'seed_group_05',
        'groupName': 'Backend Firebase',
        'groupProfileImage': 'https://picsum.photos/seed/backend-firebase/400/400',
        'joinUsers': '7',
        'limitUsers': '20',
        'uid': 'seed_user_05',
        'lastMessage': 'Auth và Firestore OK.',
      },
      {
        'groupId': 'seed_group_06',
        'groupName': 'Study Group',
        'groupProfileImage': 'https://picsum.photos/seed/study-group/400/400',
        'joinUsers': '10',
        'limitUsers': '50',
        'uid': 'seed_user_06',
        'lastMessage': 'Chu?n b? báo cáo thôi.',
      },
      {
        'groupId': 'seed_group_07',
        'groupName': 'Project Demo',
        'groupProfileImage': 'https://picsum.photos/seed/project-demo/400/400',
        'joinUsers': '3',
        'limitUsers': '10',
        'uid': 'seed_user_07',
        'lastMessage': 'Demo chat realtime thành công.',
      },
    ];

    for (int i = 0; i < groups.length; i++) {
      final group = groups[i];
      final groupId = group['groupId'] as String;

      final groupData = {
        ...group,
        'creationTime': Timestamp.fromDate(
          DateTime.now().subtract(Duration(minutes: i * 5)),
        ),
      };

      batch.set(db.collection('groups').doc(groupId), groupData);

      batch.set(db.collection('groupChatChannel').doc(groupId), {
        'groupChatChannel': groupId,
        'groupChannelId': groupId,
      });

      final msg1 = db
          .collection('groupChatChannel')
          .doc(groupId)
          .collection('messages')
          .doc();

      batch.set(msg1, {
        'recipientId': groupId,
        'senderId': 'seed_user_01',
        'senderName': 'Minh Anh',
        'receiverName': group['groupName'],
        'type': 'TEXT',
        'time': Timestamp.fromDate(
          DateTime.now().subtract(Duration(minutes: i * 5 + 2)),
        ),
        'content': 'Xin chào ${group['groupName']}!',
        'replyingMessage': null,
        'messageId': msg1.id,
      });

      final msg2 = db
          .collection('groupChatChannel')
          .doc(groupId)
          .collection('messages')
          .doc();

      batch.set(msg2, {
        'recipientId': groupId,
        'senderId': 'seed_user_02',
        'senderName': 'Gia Huy',
        'receiverName': group['groupName'],
        'type': 'TEXT',
        'time': Timestamp.fromDate(
          DateTime.now().subtract(Duration(minutes: i * 5 + 1)),
        ),
        'content': group['lastMessage'],
        'replyingMessage': null,
        'messageId': msg2.id,
      });
    }

    batch.set(seedDoc, {
      'seededAt': now,
      'users': users.length,
      'groups': groups.length,
      'note': 'Seed data for Task 2 Flutter Firebase Chat',
    });

    await batch.commit();

    print('SEED DATA DONE: 10 users, 7 groups, messages created.');
  }
}

