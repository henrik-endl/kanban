Kanban::Engine.routes.draw do
  resources :boards, except: :new, shallow: true do
    resources :columns, only: %i[create edit update destroy] do
      resources :cards, only: %i[new create show edit update destroy] do
        patch :move, on: :member
        resources :comments, only: %i[create destroy]
      end
    end
  end

  root "boards#index"
end
