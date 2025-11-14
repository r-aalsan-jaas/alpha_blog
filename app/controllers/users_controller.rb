# class UsersController < ApplicationController

#     def index

#         @users = User.paginate(page: params[:page], per_page: 5)

#     end

#     def show
#         @user = User.find(params[:id])
#         # @posts = @users.posts
#         @articles = @user.articles
#     end

#     def new
#         @user = User.new
#     end

#     def create
#         @user = User.new(user_params)
#         if @user.save
#             flash[:notice] = "Welcome to Alpha Blog, you have successfully signed in"
#             redirect_to "/users"
#         else
#             redirect_to signup_path
#         end
#     end

#     def edit
#         @user = User.find(params[:id])
#     end

#     def update
#         @user = User.find(params[:id])
#         if @user.update(user_params)
#             redirect_to user_path
#         else
#             redirect_to edit_user_path(@user)
#         end
#     end

#     def destroy
#         @user = User.find(params[:id])
#         @user.destroy
#         redirect_to "/users"
#     end

#     private

#     def user_params
#       params.require(:user).permit(:username, :email, :password)
#     end

# end


class UsersController < ApplicationController
  def index
    @users = User.order(created_at: :asc)
  end

  def show
    @user = User.find(params[:id])
    @articles = @user.articles
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      flash[:notice] = "Welcome to Alpha Blog, you have successfully signed up"
      redirect_to user_path(@user) 
    else
      flash[:alert] = "Signup failed"
      render 'new'
    end
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      flash[:notice] = "Profile updated successfully"
      redirect_to user_path(@user)
    else
      flash[:alert] = "Update failed"
      render 'edit'
    end
  end

  def destroy
    @user = User.find(params[:id])
    @user.destroy
    flash[:notice] = "User deleted successfully"
    redirect_to users_path
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password)
  end
end