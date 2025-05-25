class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_comment, only: [:destroy, :edit, :update]
  before_action :authorize_user!, only: [:destroy, :edit, :update]

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user
    if @comment.save
      redirect_to @post, notice: "Comentario agregado."
    else
      redirect_to @post, alert: "Error al guardar comentario."
    end
  end

  def edit; end

  def update
    if @comment.update(comment_params)
      redirect_to @comment.post, notice: "Comentario actualizado."
    else
      render :edit
    end
  end

  def destroy
    @comment.destroy
    redirect_to @comment.post, notice: "Comentario eliminado."
  end

  private

  def set_comment
    @comment = Comment.find(params[:id])
  end

  def authorize_user!
    redirect_to @comment.post, alert: "No autorizado" unless @comment.user == current_user
  end

  def comment_params
    params.require(:comment).permit(:content)
  end
end
