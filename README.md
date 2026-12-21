# ScrApify

ScrApify is a gem which scraps static html pages and exposes them as JSON APIs

This is a sample Rails application using scrapify to expose data in static page via Models or JSON APIs

## JSON API (Rails example)

Scrapify comes with a Rack application called Jsonify which can be used in rails routes to expose scraped models as JSON.

1 Add scrapify to Gemfile

```
gem 'scrapify'
```

2 Define model to scrap data in app/models

```
class Pizza
  include Scrapify::Base
end
```

3 Model can be used to scrap and read data in the controller

```
Pizza.all

pizza = Pizza.find('mushroom')
pizza.name
pizza.image_url
```

4 Add index and show url to routes

```
  pizza_api = Jsonify.new("/pizzas", Pizza)
  get "pizzas/:id", to: pizza_api
  get "pizzas", to: pizza_api
```

Jsonify scraps url and exposes index and show as JSON APIs

## Running this example

This app runs on Rails 8.1 and Ruby 4.0 (see `.ruby-version`), with its JavaScript written in TypeScript and bundled by esbuild through [jsbundling-rails](https://github.com/rails/jsbundling-rails). You need Ruby 3.3 or newer and Node 22 or newer.

```
bin/setup --skip-server   # bundle install, npm install, prepare the database
bin/dev                   # Rails server plus esbuild in watch mode, on http://localhost:3000
```

Then open http://localhost:3000/pizzas or http://localhost:3000/pizzas/:name.

Other useful commands:

```
bin/rails test       # builds the TypeScript bundle, then runs the tests
npm run typecheck    # type checks app/javascript with tsc
npm run build        # builds app/assets/builds/application.js
```

In production, set `SECRET_KEY_BASE` (for example with `bin/rails secret`) and run `bin/rails assets:precompile`, which also builds the TypeScript bundle.

