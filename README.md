# Nginx Log Analyser

## Requirements
This is a roadmaps.sh project and can be found here:

https://roadmap.sh/projects/nginx-log-analyser

The nginx log analyser bash script tool should do the following for a given nginx log file:
- Read the provided log file
- provide the top 5 IP addresses with the most requests
- provide the top 5 most requested paths
- provide the top 5 response status codes
- provide the top 5 users agents

## Clone the repository to get the tool
```bash
git clone git@github.com:jjk66/nginx-log-analyser.git
```

## Get the example nginx log file
```bash
https://gist.githubusercontent.com/nilbuild/e66c3b9ea89a1a030d3b739eeeef22d0/raw/77fb3ac837a73c4f0206e78a236d885590b7ae35/nginx-access.log
```

## Run the tool
```bash
 <cloned git repo dir>/analyser.sh <nginx logfile>
```

### Example run using curl redirection to tool
```bash
analyser.sh <(curl -s https://gist.githubusercontent.com/nilbuild/e66c3b9ea89a1a030d3b739eeeef22d0/raw/77fb3ac837a73c4f0206e78a236d885590b7ae35/nginx-access.log)

# Output to stdout
Top 5 IP addresses with the most requests:
178.128.94.113 -    1087 requests
142.93.136.176 -    1087 requests
138.68.248.85 -    1087 requests
159.89.185.30 -    1086 requests
86.134.118.70 -     277 requests

Top 5 most requested paths:
/v1-health -    4560 requests
/ -     270 requests
/v1-me -     232 requests
/v1-list-workspaces -     127 requests
/v1-list-timezone-teams -      75 requests

Top 5 response status codes:
200 -    5740 responses
404 -     937 responses
304 -     621 responses
400 -     192 responses
"-" -      31 responses

Top 5 user agents:
DigitalOcean Uptime Probe 0.22.0 (https://digitalocean.com) -    4347 requests
Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 -     513 requests
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 -     332 requests
Custom-AsyncHttpClient -     294 requests
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36 -     282 requests
```

### Example run using local log file
```bash
curl -s https://gist.githubusercontent.com/nilbuild/e66c3b9ea89a1a030d3b739eeeef22d0/raw/77fb3ac837a73c4f0206e78a236d885590b7ae35/nginx-access.log > /tmp/nginx-file.log
./analyser.sh /tmp/nginx-file.log

# Output
Top 5 IP addresses with the most requests:
178.128.94.113 -    1087 requests
142.93.136.176 -    1087 requests
138.68.248.85 -    1087 requests
159.89.185.30 -    1086 requests
86.134.118.70 -     277 requests

Top 5 most requested paths:
/v1-health -    4560 requests
/ -     270 requests
/v1-me -     232 requests
/v1-list-workspaces -     127 requests
/v1-list-timezone-teams -      75 requests

Top 5 response status codes:
200 -    5740 responses
404 -     937 responses
304 -     621 responses
400 -     192 responses
"-" -      31 responses

Top 5 user agents:
DigitalOcean Uptime Probe 0.22.0 (https://digitalocean.com) -    4347 requests
Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 -     513 requests
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 -     332 requests
Custom-AsyncHttpClient -     294 requests
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36 -     282 requests
```