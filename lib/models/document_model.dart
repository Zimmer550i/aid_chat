class DocumentModel {
  final String docId;
  final String filename;
  final String userId;
  final String fileType;
  final int totalChunks;

  DocumentModel({
    required this.docId,
    required this.filename,
    required this.userId,
    required this.fileType,
    required this.totalChunks,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      docId: json['doc_id'] ?? '',
      filename: json['filename'] ?? '',
      userId: json['user_id'] ?? '',
      fileType: json['file_type'] ?? '',
      totalChunks: json['total_chunks'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doc_id': docId,
      'filename': filename,
      'user_id': userId,
      'file_type': fileType,
      'total_chunks': totalChunks,
    };
  }

  DocumentModel copyWith({
    String? docId,
    String? filename,
    String? userId,
    String? fileType,
    int? totalChunks,
  }) {
    return DocumentModel(
      docId: docId ?? this.docId,
      filename: filename ?? this.filename,
      userId: userId ?? this.userId,
      fileType: fileType ?? this.fileType,
      totalChunks: totalChunks ?? this.totalChunks,
    );
  }
}