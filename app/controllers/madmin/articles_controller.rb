module Madmin
  class ArticlesController < Madmin::ResourceController
    private

    def scoped_resources
      super.includes(:user)
    end
  end
end
