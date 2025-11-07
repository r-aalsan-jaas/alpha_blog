class UsersController < ApplicationController

    def index

        @users = User.all

    end

    def show
        @users = User.find(params[:id])
        # @posts = @users.posts
    end

    def new
        @user = User.new
    end

    def create
        @user = User.new(user_params)
        if @user.save
            redirect_to "/users"
        else
            redirect_to new_user_url
        end
    end

    def edit
        @users = User.find(params[:id])
    end

    def update
        @users = User.find(params[:id])
        if @users.update(user_params)
            redirect_to "/users"
        else
            redirect_to edit_user_path(@users)
        end
    end

    def destroy
        @user = User.find(params[:id])
        @user.destroy
        redirect_to "/users"
    end

    private

    def user_params
      params.require(:user).permit(:username, :email)
    end

end
