require "test_helper"

class MarketingTest < ActionDispatch::IntegrationTest
  setup { host! "localhost" }

  test "apex root opens the German site whatever the browser language" do
    get "/", headers: { "Accept-Language" => "nl-NL,nl;q=0.9,en;q=0.8" }
    assert_redirected_to "http://localhost/de"
  end

  test "landing page renders in every locale" do
    MarketingController::LOCALES.each do |locale|
      get "/#{locale}"
      assert_response :success
      assert_select "html[lang=?]", locale
      assert_select "h1", I18n.t("marketing.hero.title", locale: locale)
      assert_select "link[rel=alternate][hreflang]", MarketingController::LOCALES.size + 1 # plus x-default
      assert_select ".tv-mock"
    end
  end

  test "legal pages render" do
    MarketingController::LOCALES.each do |locale|
      get "/#{locale}/impressum"
      assert_response :success
      assert_select ".site-footer a[href=?]", "mailto:info@everline.io", "info@everline.io"
      assert_select "h2", I18n.t("marketing.imprint.director", locale: locale)
      get "/#{locale}/privacy"
      assert_response :success
      assert_select "html[lang=#{locale}] .legal h2", minimum: 10
      get "/#{locale}/terms"
      assert_response :success
      assert_select "html[lang=#{locale}] .legal h2", minimum: 12
    end
  end

  test "www also serves the marketing site" do
    host! "www.localhost"
    get "/en"
    assert_response :success
    assert_select ".hero"
  end

  test "mosque subdomains keep listener routes" do
    host! "demo.localhost"
    get "/nl"
    assert_select "#translationFeed"
  end
end
