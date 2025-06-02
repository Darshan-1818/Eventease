json.extract! event, :id, :name, :date, :time, :price, :description, :created_at, :updated_at
json.url event_url(event, format: :json)
