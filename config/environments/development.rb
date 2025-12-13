require "active_support/core_ext/integer/time"

Rails.application.configure do
  config.enable_reloading = true
  config.eager_load = false
  config.consider_all_requests_local = true
  config.server_timing = true

  # Caching
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.public_file_server.headers = {
      "cache-control" => "public, max-age=#{2.days.to_i}"
    }
    config.action_controller.perform_caching = true
  else
    config.action_controller.perform_caching = false
  end

  config.cache_store = :memory_store
  config.active_storage.service = :local

  config.active_support.deprecation = :log
  config.active_record.migration_error = :page_load
  config.active_record.verbose_query_logs = true
  config.active_record.query_log_tags_enabled = true
  config.active_job.verbose_enqueue_logs = true
  config.action_dispatch.verbose_redirect_logs = true
  config.action_view.annotate_rendered_view_with_filenames = true
  config.action_controller.raise_on_missing_callback_actions = true

  # ===========================
  # 🚀 MAILER (LETTER OPENER)
  # ===========================
  config.action_mailer.delivery_method = :letter_opener_web
  config.action_mailer.perform_deliveries = true
  config.action_mailer.default_url_options = { host: "localhost", port: 8000 }
  config.action_mailer.asset_host = "http://localhost:8000"


  # Interface Web:
  # http://localhost:8000/letter_opener
end
# Isso configura o ambiente de desenvolvimento da aplicação Rails,
# incluindo cache, logs detalhados e o uso do Letter Opener para
# visualizar e-mails enviados durante o desenvolvimento.
# o env.fetch("APP_DOMAIN", "localhost:8000") define o domínio padrão para localhost. por meio do docker-compose.