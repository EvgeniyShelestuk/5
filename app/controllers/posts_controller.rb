class PostsController < ApplicationController
  before_action :set_post, only: %i[ show edit update destroy ]

  # GET /posts
  def index
    @categories = Post.distinct.order(:category).pluck(:category).compact_blank
    @active_category = params[:category].presence
    @query = params[:q].to_s.strip
    @posts = Post.featured_first

    if @active_category.present?
      @posts = @posts.where(category: @active_category)
    end

    if @query.present?
      pattern = "%#{Post.sanitize_sql_like(@query)}%"
      @posts = @posts.where("title LIKE :pattern OR deck LIKE :pattern OR body LIKE :pattern OR author LIKE :pattern", pattern: pattern)
    end

    @featured_post = @posts.detect(&:featured?) || @posts.first
    @list_posts = @featured_post ? @posts.reject { |post| post.id == @featured_post.id } : @posts
  end

  # GET /posts/1
  def show
  end

  # GET /posts/new
  def new
    @post = Post.new
  end

  # GET /posts/1/edit
  def edit
  end

  # POST /posts
  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post, notice: "Post published successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /posts/1
  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post updated successfully.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /posts/1
  def destroy
    @post.destroy
    redirect_to posts_url, notice: "Post deleted successfully.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_post
      @post = Post.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def post_params
      params.require(:post).permit(:title, :deck, :body, :author, :category, :published_at, :reading_minutes, :featured)
    end
end
