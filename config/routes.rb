Rails.application.routes.draw do
  get "new" => "user#new"
   post "saveUser" => "user#saveUser"
  get "showAll" => "user#showAll"
   get "showById/:id" => "user#showById"
   delete "deleteUser/:id" => "user#deleteUser"
   get "edit/:id" => "user#edit"
   post "update/:id" => "user#update"
   get "login" => "user#login"
   post "loginUser" => "user#loginUser"

   root 'user#new'
end
