class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
  post = Post.find(params[:post_id])
  current_user.likes.create(post: post)
  redirect_to posts_path(anchor: "post-#{post.id}")
end

def destroy
  like = current_user.likes.find(params[:id])
  post = like.post
  like.destroy
  redirect_to posts_path(anchor: "post-#{post.id}")
end
end