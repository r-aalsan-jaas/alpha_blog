class UsersController < ApplicationController

    def index

        @users = User.all

    end

    def show
        @users = User.find(params[:id])
        # @posts = @users.posts
        @articles = @users.articles
    end

    def new
        @user = User.new
    end

    def create
        @user = User.new(user_params)
        if @user.save
            flash[:notice] = "Welcome to Alpha Blog, you have successfully signed in"
            redirect_to "/users"
        else
            redirect_to signup_path
        end
    end

    def edit
        @user = User.find(params[:id])
    end

    def update
        @user = User.find(params[:id])
        if @user.update(user_params)
            redirect_to "/users"
        else
            redirect_to edit_user_path(@user)
        end
    end

    def destroy
        @user = User.find(params[:id])
        @user.destroy
        redirect_to "/users"
    end

    private

    def user_params
      params.require(:user).permit(:username, :email, :password)
    end

end
