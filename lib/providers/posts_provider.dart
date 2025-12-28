import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/posts_feed_model.dart';
import 'package:flutter_application_1/models/status_model.dart';
import 'package:flutter_application_1/services/posts_service.dart';

class PostsProvider extends ChangeNotifier{

  PostsFeedModel? postsFeedModel;
  StatusModel? statusModel;

  Future<void> GetPosts() async{
    postsFeedModel = await PostsService.GetPosts();
    notifyListeners();
  }

  Future<void> CreatePost(int id, String content) async{
    await PostsService.CreatePost(id, content);
    await GetPosts();
    notifyListeners();
  }

  //http://socialmediaapi.runasp.net/api/Post/773/User/36

  Future<void> deletePost({required int postId, required int userId}) async{
    statusModel = await PostsService.deletePost(postId: postId, userId: userId);
    await GetPosts();
    notifyListeners();
  }

}