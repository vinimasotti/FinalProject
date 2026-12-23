require "rails_helper"

RSpec.describe "Community feed", type: :request do
  include Devise::Test::IntegrationHelpers

  let(:user) { FactoryBot.create(:user) }
  let(:other_user) { FactoryBot.create(:user) }

  before { sign_in user }

  it "shows posts from all signed-in users in the feed" do
    own_post = FactoryBot.create(:post, user: user)
    community_post = FactoryBot.create(:post, user: other_user, title: "Community post")

    get posts_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(own_post.title, community_post.title)
  end

  it "assigns newly created posts to the signed-in user" do
    expect do
      post posts_path, params: {
        post: {
          title: "A new post",
          description: "A post shared with the community",
          user_id: other_user.id
        }
      }
    end.to change(Post, :count).by(1)

    expect(Post.order(:created_at).last.user).to eq(user)
  end

  it "shows songs shared by other users" do
    song = FactoryBot.create(:song, user: other_user)

    get songs_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(song.title, other_user.username)
  end

  it "redirects home to the feed for a signed-in user" do
    get root_path

    expect(response).to redirect_to(posts_path)
  end

  it "redirects successful logins to the feed" do
    sign_out user

    post user_session_path, params: {
      user: { email: user.email, password: "ComplexA#!" }
    }

    expect(response).to redirect_to(posts_path)
  end

  it "allows a signed-in user to open another user's song" do
    song = FactoryBot.create(:song, user: other_user)

    get song_path(song)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(song.title)
  end

  it "does not allow users to edit someone else's post" do
    other_post = FactoryBot.create(:post, user: other_user)

    get edit_post_path(other_post)

    expect(response).to have_http_status(:not_found)
  end

  it "attributes comments to the signed-in user, not the submitted user id" do
    post_record = FactoryBot.create(:post, user: other_user)

    expect do
      post comments_path, params: {
        comment: {
          post_id: post_record.id,
          user_id: other_user.id,
          text: "Nice post!"
        }
      }
    end.to change(Comment, :count).by(1)

    comment = Comment.order(:created_at).last
    expect(comment.user).to eq(user)
    expect(comment.post).to eq(post_record)
  end

  it "does not allow users to delete someone else's comment" do
    comment = FactoryBot.create(:comment, user: other_user)

    expect do
      delete comment_path(comment)
    end.not_to change(Comment, :count)

    expect(response).to redirect_to(comments_path)
  end

  it "allows a signed-in user to like a post" do
    post_record = FactoryBot.create(:post, user: other_user)

    expect do
      post post_like_path(post_record)
    end.to change(Like, :count).by(1)

    expect(Like.order(:created_at).last.user).to eq(user)
  end
end
