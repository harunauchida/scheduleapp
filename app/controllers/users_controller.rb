class UsersController < ApplicationController
  def index
    @users = User.all#allメソッドはusersテーブルのレコードを全て取得できるメソッド
    @total_users = User.count
    @today = Date.today
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(params.require(:user).permit(:title, :start_date, :end_date, :allday, :introduction))
    if @user.save
      flash[ :notice] ="予定を新規登録しました"
      redirect_to :users
    else
      render "new", status: :unprocessable_entity
    end
  end

  def show
    @user =User.find(params[ :id])
  end

  def edit
    @user = User.find(params[ :id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(params.require(:user).permit(:title, :start_date, :end_date, :allday, :introduction))
       flash[:notice] = "ユーザーIDが「#{@user.id}」の情報を更新しました"
       redirect_to :users
    else
      render "edit", status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.find(params[:id])
    @user.destroy
    flash[:notice] ="予定を削除しました"
    redirect_to :users
  end
end
