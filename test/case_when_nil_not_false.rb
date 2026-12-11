# `when nil` matches nil alone: not false, not a Symbol and not a Range, when
# the subject's type is known and so it is compared unboxed.
def word(value)
  case value
  when nil then "None"
  when true then "True"
  when false then "False"
  when String then "'#{value}'"
  else value.to_s
  end
end

def set(value)
  case value
  when nil then "unset"
  else "set"
  end
end

few = ARGV.size < 5

# a method whose only calls pass true or false
puts set(few), set(!few)

# one also called with nil, a String and an Integer: the calls that pass a
# Boolean are compared as one too
puts word(!few), word(few), word(nil), word("a"), word(3)

# the case as a value and as a statement
puts(case !few when nil then "nil" else "not nil" end)
case !few
when nil then puts "nil"
when false then puts "false"
end
puts(case !few when nil, false then "either" else "neither" end)

# a nil that is no literal still runs
def none = puts("asked")
puts(case !few when none then "nil" else "not nil" end)

# the first Symbol of the program, and a Symbol never assigned
puts(case :first when nil then "nil" else "a Symbol" end)
name = :late unless few
puts(case name when nil then "nil" else "a Symbol" end)

last = ARGV.size
puts(case (0..last) when nil then "nil" else "a Range" end)
puts(case (0.5..last) when nil then "nil" else "a Range" end)
