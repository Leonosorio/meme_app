class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    post = Post.find(params[:post_id])
    comment = current_user.comments.build(comment_params)
    comment.post = post

    if comment.save
      redirect_to posts_path(anchor: "post-#{post.id}")
    else
      redirect_to posts_path, alert: "Error al comentar"
    end
  end
end

private

def comment_params
  params.require(:comment).permit(:contenido)
end