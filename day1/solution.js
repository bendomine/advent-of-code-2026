// Note: this was solved entirely in the devtools console. I’ve reproduced the relevant lines below.
let a = [];
let data = document.getElementById('data').textContent.split("\n")
for (let i = 0; i < data.length; ++i) a[+data[i]] = a[+data[i]] ? a[+data[i]] + 1 : 0
for (let i = 0; i < data.length; ++i) a[+data[i]]++