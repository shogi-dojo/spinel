class Tuple
  def to_h
    yield :test, 1
  end
end

Piece = Data.define(:word, :reading) do
  def to_h = super.compact
end

p Piece.new("word", nil).to_h
p Tuple.new.to_h { |key, value| { key => value } }
