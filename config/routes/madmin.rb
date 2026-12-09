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
  resources :posts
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
