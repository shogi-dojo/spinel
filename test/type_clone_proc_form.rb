# A method that yields has a second form that takes its block as a proc, for
# a call on a receiver known only at run time. Its parameters are boxed, so
# it calls the method itself where the first form calls the copy made for the
# one type it passes (make_type_clones): the method has to be written out for
# the second form, though no other call reaches it.
class Steps
  def initialize(size)
    @size = size
  end

  def self.width(type)
    case type
    when Symbol then type == :wide ? 2 : 1
    when Integer then type
    else raise ArgumentError, "no width: #{type.inspect}"
    end
  end

  def each(type = :narrow)
    width = Steps.width(type)
    at = 0
    while at <= @size - width
      yield at
      at += width
    end
    self
  end
end

def walk(list, &block)
  list.each(&block)
end

p Steps.width(4)
Steps.new(4).each(:wide) { |at| p at }
walk([7, 8]) { |n| p n }
walk(Steps.new(2)) { |at| p at }
