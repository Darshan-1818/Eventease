json.extract! booking, :id, :event_id, :name, :age, :email, :contact, :status, :created_at, :updated_at
json.url booking_url(booking, format: :json)
