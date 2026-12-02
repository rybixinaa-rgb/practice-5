BEGIN {
FS = "!"
}

{
name = $2
sub(/^[[:space:]]+/, "", name)
split(name, words, /[[:space:]]+/)

company = words[1]
sub(/:$/, "", company)

date = $5
gsub(/[[:space:]]/, "", date)

if (!(company in firstDate)) {
firstDate[company] = date
}
else if (firstDate[company] != date) {
different[company] = 1
}
}

END {
for (company in firstDate) {
if (!(company in different)) {
print company
}
}
}