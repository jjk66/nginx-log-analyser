# Nginx Log Analyser

## Requirements for Tool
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

### Example of expected output text
```bash
Top 5 IP addresses with the most requests:
45.76.135.253 - 1000 requests
142.93.143.8 - 600 requests
178.128.94.113 - 50 requests
43.224.43.187 - 30 requests
178.128.94.113 - 20 requests

Top 5 most requested paths:
/api/v1/users - 1000 requests
/api/v1/products - 600 requests
/api/v1/orders - 50 requests
/api/v1/payments - 30 requests
/api/v1/reviews - 20 requests

Top 5 response status codes:
200 - 1000 requests
404 - 600 requests
500 - 50 requests
401 - 30 requests
304 - 20 requests
```