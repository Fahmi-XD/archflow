import 'dart:convert';

INekoModel nekoModelFromJson(String str) => INekoModel.fromJson(json.decode(str));

String nekoModelToJson(INekoModel data) => json.encode(data.toJson());

class INekoModel {
    bool status;
    Result result;

    INekoModel({
        required this.status,
        required this.result,
    });

    factory INekoModel.fromJson(Map<String, dynamic> json) => INekoModel(
        status: json["status"],
        result: Result.fromJson(json["result"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "result": result.toJson(),
    };
}

class Result {
    String title;
    String cover;
    String createAt;
    Stats stats;
    MusicInfo musicInfo;
    Author author;
    String musicUrl;
    String videoUrl;

    Result({
        required this.title,
        required this.cover,
        required this.createAt,
        required this.stats,
        required this.musicInfo,
        required this.author,
        required this.musicUrl,
        required this.videoUrl,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        title: json["title"],
        cover: json["cover"],
        createAt: json["create_at"],
        stats: Stats.fromJson(json["stats"]),
        musicInfo: MusicInfo.fromJson(json["music_info"]),
        author: Author.fromJson(json["author"]),
        musicUrl: json["musicUrl"],
        videoUrl: json["videoUrl"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "cover": cover,
        "create_at": createAt,
        "stats": stats.toJson(),
        "music_info": musicInfo.toJson(),
        "author": author.toJson(),
        "musicUrl": musicUrl,
        "videoUrl": videoUrl,
    };
}

class Author {
    String name;
    String username;
    String avatar;

    Author({
        required this.name,
        required this.username,
        required this.avatar,
    });

    factory Author.fromJson(Map<String, dynamic> json) => Author(
        name: json["name"],
        username: json["username"],
        avatar: json["avatar"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "username": username,
        "avatar": avatar,
    };
}

class MusicInfo {
    String title;
    String author;

    MusicInfo({
        required this.title,
        required this.author,
    });

    factory MusicInfo.fromJson(Map<String, dynamic> json) => MusicInfo(
        title: json["title"],
        author: json["author"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "author": author,
    };
}

class Stats {
    String play;
    String like;
    String comment;
    String share;

    Stats({
        required this.play,
        required this.like,
        required this.comment,
        required this.share,
    });

    factory Stats.fromJson(Map<String, dynamic> json) => Stats(
        play: json["play"],
        like: json["like"],
        comment: json["comment"],
        share: json["share"],
    );

    Map<String, dynamic> toJson() => {
        "play": play,
        "like": like,
        "comment": comment,
        "share": share,
    };
}
