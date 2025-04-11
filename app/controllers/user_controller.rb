class UserController < ApplicationController
def new
  @user=User.new
end
def saveUser
  @user=User.new(params.require(:user).permit(:name, :mail, :password))
  @user.save
  redirect_to "/login"
end

def showAll
  @users=User.all
end
def showById
  @user=User.find(params[:id])
end

def deleteUser
  @user = User.find(params[:id])
  if @user!=nil
    @user.destroy
  else
    redirect_to "/new"
  end
    redirect_to "/showAll"
end

def  edit
  @user=User.find(params[:id])
end

def  update
  @user=User.find(params[:id])
  @user.update(params.require(:user).permit(:name, :mail, :password))
  redirect_to "/showAll"
end

def login
end

def loginUser
  @user = User.find_by(mail: params[:mail])
  if @user!=nil
  if @user.password == params[:password]
     redirect_to "/showAll", notice: "Logged in successfully"
  else
  redirect_to '/login',  flash[:notice] = "Login successfully"
  end
  else
  redirect_to '/login', flash[:notice] = "Login successfully"
  end

end


end
