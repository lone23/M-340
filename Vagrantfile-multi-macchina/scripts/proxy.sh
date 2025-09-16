
PROXY_ADDRESS="web_server"
PROXY_PORT="8080"

echo "SET PROXY"
export http_proxy='http://${PROXY_ADDRESS}:${PROXY_PORT}'    
export https_proxy='https://${PROXY_ADDRESS}:${PROXY_PORT}'
