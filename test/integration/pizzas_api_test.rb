require "test_helper"

# Exercises the Jsonify routes end to end with a saved copy of the menu page,
# so the tests don't depend on the real site being reachable.
class PizzasApiTest < ActionDispatch::IntegrationTest
  FakeHeader = Struct.new(:values) do
    def to_hash = values
  end
  FakeResponse = Struct.new(:body, :header)

  setup do
    html = file_fixture("pizza_menu.html").read
    header = FakeHeader.new({ "cache-control" => ["max-age=60"], "content-type" => ["text/html"] })
    Pizza.doc = nil
    Pizza.instance_variable_set(:@http_response, FakeResponse.new(html, header))
  end

  teardown do
    Pizza.doc = nil
    Pizza.remove_instance_variable(:@http_response)
  end

  test "lists all pizzas as JSON" do
    # Puma sets REQUEST_PATH, which Jsonify reads; the test client doesn't.
    get "/pizzas", env: { "REQUEST_PATH" => "/pizzas" }

    assert_response :success
    assert_equal "application/json", response.media_type
    assert_equal "max-age=60", response.headers["cache-control"]
    # The list wraps each pizza in "attributes" while the show route doesn't.
    # That comes from how ActiveSupport encodes arrays of scrapify models, and
    # Rails 3.2 encoded them the same way, so the shape is kept as it was.
    assert_equal [
      { "attributes" => { "name" => "Margherita", "image_url" => "http://example.com/margherita.jpg" } },
      { "attributes" => { "name" => "Mushroom", "image_url" => "http://example.com/mushroom.jpg" } }
    ], response.parsed_body
  end

  test "shows one pizza by name as JSON" do
    get "/pizzas/Mushroom", env: { "REQUEST_PATH" => "/pizzas/Mushroom" }

    assert_response :success
    assert_equal({ "name" => "Mushroom", "image_url" => "http://example.com/mushroom.jpg" }, response.parsed_body)
  end

  test "serves the static home page" do
    get "/"

    assert_response :success
    assert_includes response.body, "Welcome aboard"
  end
end
