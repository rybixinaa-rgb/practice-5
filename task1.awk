{
sub(/\r$/, "")
print

if ($0 ~ /[.,]$/) {
print ""
}
}
