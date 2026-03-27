json.extract! post, :id, :titulo, :imagen, :descripcion, :created_at, :updated_at
json.url post_url(post, format: :json)
