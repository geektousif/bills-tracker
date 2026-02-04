class ApplicationController < ActionController::Base
  include Authentication

  allow_browser versions: :modern

  layout :determine_layout

  private

  def determine_layout
    authenticated? ? "vertical" : "base"
  end
end
