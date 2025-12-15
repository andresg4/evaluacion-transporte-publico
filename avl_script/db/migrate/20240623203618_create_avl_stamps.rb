class CreateAvlStamps < ActiveRecord::Migration[7.1]
  def change
    create_table :avl_stamps do |t|
      t.string :timestamp
      t.string :trip_id
      t.string :latitud
      t.string :longitud
      t.string :codigoBus
      t.string :codigoEmpresa
      t.string :frecuencia
      t.string :variante
      t.string :linea

      t.timestamps
    end
  end
end
