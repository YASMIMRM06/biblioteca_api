config.action_mailer.default_url_options = {
  host: ENV.fetch("APP_DOMAIN", "example.com"),
  protocol: "https"
}

config.action_mailer.smtp_settings = {
  user_name: ENV["EMAIL_USERNAME"],
  password: ENV["EMAIL_PASSWORD"],
  address: "smtp.gmail.com",
  port: 587,
  domain: "gmail.com",
  authentication: :plain,
  enable_starttls_auto: true
}
# Isso configura o ambiente de produção da aplicação Rails,
# incluindo as opções de URL padrão e as configurações SMTP
# para envio de e-mails usando o Gmail.