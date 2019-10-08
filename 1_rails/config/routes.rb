Rails.application.routes.draw do
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html

  root to: "home#index"

  # -------------------------------------------
  # 大会・イベント情報関連
  resources :tournament, only: [:index, :show] do
    member do
      get :entry
    end
  end

  # -------------------------------------------
  # アカウント登録用のメール登録画面
  resources :emails, only: [:new]

  # 管理者画面
  namespace "admin" do
    get "/login", to: "users#login"
    resources :tournaments do
      member do
        get :confirm
      end
      collection do
        get :excel
      end
    end
    resources :users
  end

end
