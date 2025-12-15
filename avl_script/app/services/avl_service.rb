class AvlService
  def call
    response = HTTParty.post('http://www.montevideo.gub.uy/buses/rest/stm-online', body:, headers:)

    if response.success?
      body = response.body.to_s
      data = JSON.parse(body)

      process_data(data)
    else
      Rails.logger.error("Error al obtener la data: #{response.message}")
    end
  end

  private

  def body
    "{\n\"empresa\": -1\n}"
  end

  def headers
    { 'Content-Type' => 'application/json' }
  end

  def process_data(data)
    timestamp = Time.now.in_time_zone('Montevideo').strftime('%Y-%m-%d %H:%M:%S')

    data['features'].each do |feature|
      AvlStamp.create!(
        timestamp:,
        trip_id: feature['properties']['id'],
        latitud: feature['geometry']['coordinates'][1],
        longitud: feature['geometry']['coordinates'][0],
        codigoBus: feature['properties']['codigoBus'],
        codigoEmpresa: feature['properties']['codigoEmpresa'],
        frecuencia: feature['properties']['frecuencia'],
        variante: feature['properties']['variante'],
        linea: feature['properties']['linea']
      )
    end
  rescue StandardError => e
    Rails.logger.error("Error al guardar la data: #{e.message}")
  end
end
