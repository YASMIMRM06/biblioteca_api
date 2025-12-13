require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module BibliotecaApi
  class Application < Rails::Application
    config.load_defaults 8.1
    config.api_only = true

    # 🔴 CORREÇÃO PARA MAILERS EM API-ONLY
    config.autoload_paths << Rails.root.join("app/mailers")
    config.eager_load_paths << Rails.root.join("app/mailers")

    # ===========================
    # 🔑 NECESSÁRIO PARA MAILERS
    # ===========================
    config.action_mailer.preview_paths << Rails.root.join("app/mailers/previews")

    # Reativa views para mailer
    config.middleware.use ActionDispatch::Flash
    config.middleware.use ActionDispatch::Cookies
    config.middleware.use ActionDispatch::Session::CookieStore

    # Permite renderização ERB dos emails
    config.paths.add "app/views", eager_load: true
  end
end
