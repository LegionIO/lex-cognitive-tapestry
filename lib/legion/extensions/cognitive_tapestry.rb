# frozen_string_literal: true

require 'securerandom'

require_relative 'cognitive_tapestry/version'
require_relative 'cognitive_tapestry/helpers/constants'
require_relative 'cognitive_tapestry/helpers/thread'
require_relative 'cognitive_tapestry/helpers/tapestry'
require_relative 'cognitive_tapestry/helpers/loom_engine'
require_relative 'cognitive_tapestry/runners/cognitive_tapestry'
require_relative 'cognitive_tapestry/client'

module Legion
  module Extensions
    module CognitiveTapestry
      extend Legion::Extensions::Core if Legion::Extensions.const_defined? :Core
    end
  end
end
