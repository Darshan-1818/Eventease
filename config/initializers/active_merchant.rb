require 'active_merchant'

ActiveMerchant::Billing::Base.mode = :test

GATEWAY = ActiveMerchant::Billing::BogusGateway.new
