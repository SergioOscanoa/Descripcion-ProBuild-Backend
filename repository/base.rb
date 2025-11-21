class RepositoryBase
  def initialize(model)
    @model = model
  end

  def find_all(filters = {})
    @model.where(filters).all
  rescue Sequel::Error => e
    puts "Error en find_all: #{e.message}"
    nil
  end

  def find_one(id)
    @model[id]
  rescue Sequel::Error => e
    puts "Error en find_one: #{e.message}"
    nil
  end

  def create(attributes)
    @model.create(attributes)
  rescue Sequel::Error => e
    puts "Error en create: #{e.message}"
    nil
  end

  def update(id, attributes)
    record = @model[id]
    return nil unless record

    record.update(attributes)
    record
  rescue Sequel::Error => e
    puts "Error en update: #{e.message}"
    nil
  end

  def remove(id)
    record = @model[id]
    return false unless record

    record.destroy
    true
  rescue Sequel::Error => e
    puts "Error en remove: #{e.message}"
    nil
  end
end
