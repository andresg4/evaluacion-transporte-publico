require 'clockwork'
require 'active_support/time'
require './config/boot'
require './config/environment'

module Clockwork
  handler do |job|
    Rails.logger.info("Running #{job}")
  end

  # Schedule tasks
  every(
    15.seconds,
    'Obtener data AVL y guardarla cada 15 segundos a las 6am',
    at: '06:**',
    tz: 'America/Montevideo'
  ) { puts `rake fetch_avl_data` }

  every(
    15.seconds,
    'Obtener data AVL y guardarla cada 15 segundos a las 7am',
    at: '07:**',
    tz: 'America/Montevideo'
  ) { puts `rake fetch_avl_data` }

  every(
    15.seconds,
    'Obtener data AVL y guardarla cada 15 segundos a las 8am',
    at: '08:**',
    tz: 'America/Montevideo'
  ) { puts `rake fetch_avl_data` }

  every(
    15.seconds,
    'Obtener data AVL y guardarla cada 15 segundos a las 9am',
    at: '09:**',
    tz: 'America/Montevideo'
  ) { puts `rake fetch_avl_data` }

  every(
    15.seconds,
    'Obtener data AVL y guardarla cada 15 segundos a las 10am',
    at: '10:**',
    tz: 'America/Montevideo'
  ) { puts `rake fetch_avl_data` }

  if ENV['clock_test'].present?
    every(
      15.seconds,
      'Obtener data AVL y guardarla test',
      at: ENV['clock_test'],
      tz: 'America/Montevideo'
    ) { puts `rake fetch_avl_data` }
  end
end
