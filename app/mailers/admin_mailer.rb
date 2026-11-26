# Notes for the people running Hutba, sent to ADMIN_EMAIL
class AdminMailer < ApplicationMailer
  def bank_transfer_requested
    @payment = params[:payment]
    @account = @payment.account
    mail to: Rails.configuration.x.admin_email,
         subject: "Bank transfer expected: #{@payment.reference}, #{@account.name}"
  end

  # Sent to SIGNUP_NOTICE_EMAIL whenever a mosque registers
  def account_created
    @account = params[:account]
    @user = params[:user]
    mail to: Rails.configuration.x.signup_notice_email,
         subject: "New signup: #{@account.name}#{", #{@account.city}" if @account.city.present?}"
  end
end
