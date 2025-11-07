class ArticlesController < ApplicationController

    def index
        @articles = Article.all
    end

    def new
        @articles = Article.new
    end

    def show
        @article = Article.find(params[:id])
    end

    def create
        @article = Article.new(user_params)
        if @article.save
            redirect_to "/"
        else
            redirect_to new_article_path
        end
    end

    def edit
        @article = Article.find(params[:id])
    end

    def update
        @article = Article.find(params[:id])
        if @article.update(user_params)
            redirect_to "/"
        else
            redirect_to :edit
        end
    end

    def destroy
        @article = Article.find(params[:id])
        @article.destroy
        redirect_to "/"
    end

    def user_params
      params.require(:article).permit(:title, :description)
    end
end
