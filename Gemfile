source "https://rubygems.org"

#serve para definir a fonte dos gems
gem "rails", "~> 8.1.0"
gem "sqlite3", ">= 2.1"
#gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "image_processing", "~> 1.2"

# ADICIONAR – Autenticação JWT manual (requisito obrigatório)
# ela serve para autenticar usuários via tokens JWT
gem "jwt"

# ADICIONAR – Policies (requisito obrigatório)
gem "pundit"

# ADICIONAR – Envio de e-mail externo (opcional, pode usar só ActionMailer)
# gem "mailgun-ruby", "~> 1.2", require: false

# ADICIONAR – Documentação Swagger (rswag)
# ela serve para gerar documentação interativa da API
gem "rswag-api"
gem "rswag-ui"
gem "rswag-specs"

# ADICIONAR – Variáveis de ambiente (boas práticas obrigatórias)
# ela serve para gerenciar variáveis de ambiente em desenvolvimento
gem "dotenv-rails"

# ADICIONAR – Para User.has_secure_password
# ela serve para criptografar senhas e facilitar a autenticação
gem "bcrypt", "~> 3.1.21"

# Outros gems padrões do Rails
# servem para facilitar o desenvolvimento e são recomendados
gem "tzinfo-data", platforms: %i[windows jruby]
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false

# mailer
gem "mail"
gem "actionmailer"
# Isso adiciona funcionalidades de envio de e-mails na aplicação.
group :development do
  gem 'letter_opener'
  gem 'letter_opener_web'
end


# sao usados no desenvolvimento e testes
group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end
