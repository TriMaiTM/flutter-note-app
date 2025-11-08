import '../models/note.dart';

final List<Note> sampleNotes = [
  Note(
    id: 'n1',
    title: 'Gợi ý project',
    content: 'Sử dụng Provider để quản lý trạng thái, lưu local bằng sqflite sau.',
    createdAt: DateTime.now().subtract(const Duration(days: 2, hours: 3)),
    updatedAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
  ),
  Note(
    id: 'n2',
    title: 'Mua sắm',
    content: 'Sữa, trứng, bánh mì, rau, thịt gà.',
    createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 6)),
  ),
  Note(
    id: 'n3',
    title: 'IDEA',
    content: 'Làm app notes đơn giản, thêm tag, tìm kiếm realtime, export .txt',
    createdAt: DateTime.now().subtract(const Duration(hours: 4)),
  ),
];