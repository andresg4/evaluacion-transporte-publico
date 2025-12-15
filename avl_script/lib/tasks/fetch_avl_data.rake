desc 'Obtener data AVL y guardarla en la base de datos'
task fetch_avl_data: :environment do
  AvlService.new.call
end
