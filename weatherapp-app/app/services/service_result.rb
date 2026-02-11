class ServiceResult
  attr_reader :payload, :error

  def self.success(payload)
    new(success: true, payload: payload)
  end

  def self.failure(error)
    new(success: false, error: error)
  end

  def success?
    @success
  end

  def failure?
    !@success
  end

  private

  def initialize(success:, payload: nil, error: nil)
    @success = success
    @payload = payload
    @error = error
    freeze
  end
end