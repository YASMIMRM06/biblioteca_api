class TestEmailController < ApplicationController
  skip_before_action :authenticate_request

  def send_email
    TestMailer.with(user: User.first).welcome_email.deliver_now
    render json: { message: "Email enviado!" }
  end
end

# Isso define um controlador para enviar um e-mail de teste usando o TestMailer.
# A ação send_email envia um e-mail para um endereço de teste
# e retorna uma mensagem simples confirmando o envio.
# test_email_controller.rb é usado para verificar se a funcionalidade de envio de e-mails está funcionando corretamente.