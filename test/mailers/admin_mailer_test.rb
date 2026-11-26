require "test_helper"

class AdminMailerTest < ActionMailer::TestCase
  test "new signup notice" do
    account = accounts(:demo)
    account.update!(heard_from: "flyer", utm_campaign: "igbd")
    mail = AdminMailer.with(account: account, user: users(:demo_owner)).account_created

    assert_equal ["developer@everline.io"], mail.to
    assert_match account.name, mail.subject
    assert_match users(:demo_owner).email, mail.body.encoded
    assert_match "igbd", mail.body.encoded
  end
end
