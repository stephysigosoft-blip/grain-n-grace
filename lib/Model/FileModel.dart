// To parse this JSON data, do
//
//     final fileModel = fileModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

FileModel fileModelFromJson(String str) => FileModel.fromJson(json.decode(str));

String fileModelToJson(FileModel data) => json.encode(data.toJson());

class FileModel {
  final Message message;

  FileModel({
    required this.message,
  });

  factory FileModel.fromJson(Map<String, dynamic> json) => FileModel(
    message: Message.fromJson(json["message"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message.toJson(),
  };
}

class Message {
  final dynamic name;
  final dynamic owner;
  final dynamic creation;
  final dynamic modified;
  final dynamic modifiedBy;
  final dynamic idx;
  final dynamic docstatus;
  final dynamic fileName;
  final dynamic isPrivate;
  final dynamic isHomeFolder;
  final dynamic isAttachmentsFolder;
  final dynamic fileSize;
  final dynamic fileUrl;
  final dynamic folder;
  final dynamic isFolder;
  final dynamic contentHash;
  final dynamic uploadedToDropbox;
  final dynamic uploadedToGoogleDrive;
  final dynamic doctype;

  Message({
    required this.name,
    required this.owner,
    required this.creation,
    required this.modified,
    required this.modifiedBy,
    required this.idx,
    required this.docstatus,
    required this.fileName,
    required this.isPrivate,
    required this.isHomeFolder,
    required this.isAttachmentsFolder,
    required this.fileSize,
    required this.fileUrl,
    required this.folder,
    required this.isFolder,
    required this.contentHash,
    required this.uploadedToDropbox,
    required this.uploadedToGoogleDrive,
    required this.doctype,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    name: json["name"],
    owner: json["owner"],
    creation: DateTime.parse(json["creation"]),
    modified: DateTime.parse(json["modified"]),
    modifiedBy: json["modified_by"],
    idx: json["idx"],
    docstatus: json["docstatus"],
    fileName: json["file_name"],
    isPrivate: json["is_private"],
    isHomeFolder: json["is_home_folder"],
    isAttachmentsFolder: json["is_attachments_folder"],
    fileSize: json["file_size"],
    fileUrl: json["file_url"],
    folder: json["folder"],
    isFolder: json["is_folder"],
    contentHash: json["content_hash"],
    uploadedToDropbox: json["uploaded_to_dropbox"],
    uploadedToGoogleDrive: json["uploaded_to_google_drive"],
    doctype: json["doctype"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "owner": owner,
    "creation": creation.toIso8601String(),
    "modified": modified.toIso8601String(),
    "modified_by": modifiedBy,
    "idx": idx,
    "docstatus": docstatus,
    "file_name": fileName,
    "is_private": isPrivate,
    "is_home_folder": isHomeFolder,
    "is_attachments_folder": isAttachmentsFolder,
    "file_size": fileSize,
    "file_url": fileUrl,
    "folder": folder,
    "is_folder": isFolder,
    "content_hash": contentHash,
    "uploaded_to_dropbox": uploadedToDropbox,
    "uploaded_to_google_drive": uploadedToGoogleDrive,
    "doctype": doctype,
  };
}
