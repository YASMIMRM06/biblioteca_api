class TestMailer < ApplicationMailer
  def sample_email
    @user_email = params[:user_email]
    mail(
      to: @user_email,
      subject: "Teste de email no Rails + Docker"
    )
  end
end
# Isso define um mailer de teste que envia um e-mail simples para um endereço especificado.
# O método sample_email configura o destinatário e o assunto do e-mail.
# test_mailer.rb é usado para verificar se a funcionalidade de envio de e-mails está funcionando corretamente.