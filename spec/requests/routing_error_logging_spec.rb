# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Routing error logging', type: :request do
  include RequestSpecHelper

  let(:log) { StringIO.new }

  before do
    configure_host_platform

    # Handle exceptions as production does, and capture what gets logged for them
    env_config = Rails.application.env_config.merge(
      'action_dispatch.show_exceptions' => :all,
      'action_dispatch.show_detailed_exceptions' => false,
      'action_dispatch.logger' => ActiveSupport::Logger.new(log)
    )
    allow(Rails.application).to receive(:env_config).and_return(env_config)
  end

  it 'returns 404 for an unknown URL without logging a RoutingError' do
    get '/es/meaning'

    expect(response).to have_http_status(:not_found)
    expect(log.string).not_to include('RoutingError')
  end
end
