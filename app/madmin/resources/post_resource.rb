class PostResource < Madmin::Resource
  attribute :id, form: false
  attribute :title
  attribute :name
  attribute :created_at, form: false
  attribute :updated_at, form: false
  attribute :body, index: false
  attribute :image, index: false
  #attribute :image, direct_upload: true
  #attribute :attachments, direct_upload: true

  collection_action do
    link_to "Bulk Import", bulk_import_madmin_posts_path, class: "btn btn-secondary"
  end

  collection_action do
    link_to "Export CSV", export_madmin_posts_path(format: :csv), class: "btn btn-secondary"
  end

  #def self.scope_label(name)
  #  name.to_s.titleize
  #end

  #member_action do |record|
  #  link_to "Publish", publish_admin_post_path(record), class: "btn btn-secondary"
  #end
  #member_action collection: true do |record|
  #  link_to "Publish", publish_admin_post_path(record), class: "btn btn-secondary"
  #end

  # scope :published

  # member_action do |record|
  #   link_to "Do Something", some_path
  # end

  # collection_action do
  #   link_to "Bulk Import", bulk_import_path, class: "btn btn-secondary"
  # end

  # Customize the display name of records in the admin area.
  # def self.display_name(record) = record.name

  # Customize the confirmation shown before deleting a record. Return nil to skip it.
  # def self.delete_confirmation(record) = "Delete #{record.name}? This can't be undone."

  # Customize the default sort column and direction.
  # def self.default_sort_column = "created_at"
  #
  # def self.default_sort_direction = "desc"
end
