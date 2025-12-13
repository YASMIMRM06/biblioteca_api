require 'jwt'

class JwtServices
  ALGORITHM = 'HS256'
  SECRET = ENV.fetch("JWT_SECRET") do
    raise "JWT_SECRET is missing. Add it to .env or docker-compose.yml"
  end

  def self.encode(payload, exp = 12.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, SECRET, ALGORITHM)
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET, true, { algorithm: ALGORITHM })
    decoded[0]
  rescue JWT::ExpiredSignature => e
    Rails.logger.info "AUTH ERROR: #{e.class} - #{e.message}"
    raise e
  rescue JWT::VerificationError, JWT::DecodeError => e
    Rails.logger.info "AUTH ERROR: #{e.class} - #{e.message}"
    raise e
  end
end
