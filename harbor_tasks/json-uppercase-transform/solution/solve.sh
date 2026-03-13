
#!/bin/bash

python3 - <<EOF
import json

with open("/app/input.txt") as f:
    data = json.load(f)

data["name"] = data["name"].upper()

with open("/app/output.txt","w") as f:
    json.dump(data,f)
EOF
