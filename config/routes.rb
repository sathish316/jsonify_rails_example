Rails.application.routes.draw do
  # Jsonify (from the scrapify gem) is a Rack app that exposes a scraped
  # model as a JSON API: /pizzas lists all pizzas, /pizzas/:id shows one.
  pizza_api = Jsonify.new("/pizzas", Pizza)
  get "pizzas/:id", to: pizza_api
  get "pizzas", to: pizza_api

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check
end
