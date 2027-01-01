# Below are the routes for madmin
namespace :madmin do
  namespace :active_storage do
    resources :variant_records
  end
  namespace :action_text do
    resources :rich_texts
  end
  namespace :action_text do
    resources :encrypted_rich_texts
  end
  resources :users
  resources :arts
  resources :articles
  resources :posts do
    collection do
      get :bulk_import
      get :export
    end
  end
  resources :tags
  resources :taggables
  namespace :active_storage do
    resources :blobs
  end
  resources :lists
  namespace :active_storage do
    resources :attachments
  end
  root to: "dashboard#show"
end
