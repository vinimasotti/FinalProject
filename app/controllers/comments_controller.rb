class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_comment, only: %i[ show edit update destroy ]

  # GET /comments or /comments.json
  def index
    @comments = Comment.all
  end

  # GET /comments/1 or /comments/1.json
  def show
    if @comment.user == current_user
      render :show
    else
      redirect_to comments_path, alert: "You are not authorized to view this comment."
    end
  end

  # GET /comments/new
  def new
    @comment = Comment.new
    @post_id = params[:post_id] 
  end

  # GET /comments/1/edit
  def edit
  end

  # POST /comments or /comments.json
  def create
    @post = Post.find(params.require(:comment).fetch(:post_id))
    @comment = @post.comments.build(comment_params.merge(user: current_user))

    respond_to do |format|
      if @comment.save
        format.html { redirect_to @comment.post, notice: "Comment was successfully created." }
        format.json { render :show, status: :created, location: @comment }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @comment.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /comments/1 or /comments/1.json
  def update
    if @comment.user == current_user
      respond_to do |format|
        if @comment.update(comment_params)
          format.html { redirect_to @comment.post, notice: "Comment was successfully updated." }
          format.json { render :show, status: :ok, location: @comment }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @comment.errors, status: :unprocessable_entity }
        end
      end
    else
      redirect_to comments_path, alert: "You are not authorized to update this comment."
    end

  end

  # DELETE /comments/1 or /comments/1.json
  def destroy
    if @comment.user == current_user
      @comment.destroy!

      respond_to do |format|
        format.html { redirect_to @comment.post, status: :see_other, notice: "Comment was successfully destroyed." }
        format.json { head :no_content }
      end
    else
      redirect_to comments_path, alert: "You are not authorized to delete this comment."
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_comment
      @comment = Comment.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def comment_params
      params.require(:comment).permit(:text)
    end
end
