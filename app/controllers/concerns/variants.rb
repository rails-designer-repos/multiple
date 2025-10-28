module Variants
  extend ActiveSupport::Concern

  included do
    before_action :set_variant
  end

  private

  def set_variant
    # request.variant = :rails_designer
    request.variant = Config::App.variant&.to_sym
  end
end
