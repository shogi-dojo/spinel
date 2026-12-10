# A fresh typed array (a split's) handed through a method's parameter to a C
# extension's method, which takes it as a boxed one: the parser refuses its
# first element, a String where a [token, value] pair belongs. The slot that
# holds the array for the extension took the split's type every round and its
# pinned one at the round's end, and the inference ran to its round cap
# (infer-test counts this program's rounds).
require "racc/parser"
require_relative "calc/calc_parser"

class Calc
  def from(source) = yyparse(source, :each)
end

begin
  p Calc.new.from("1 + 2".split(" "))
rescue TypeError => e
  puts e.message
end
