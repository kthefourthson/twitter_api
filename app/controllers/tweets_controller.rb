class TweetsController < ApplicationController
  def index
    @tweets = Tweet.includes(:user).all
    render json: @tweets, include: :user
  end

  def show
    render json: @tweet, include: :user
  end

  def create
    @tweet = Tweet.new(tweet_params)

    if @tweet.save
      render json: @tweet, include: :user, status: :created
    else
      render json: @tweet.errors, status: :unprocessable_entity
    end
  end


  def update
    if @tweet.update(tweet_params)
      render json: @tweet, include: :user
    else
      render json: @tweet.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet.destroy
    head :no_content
  end
end

