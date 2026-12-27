  function mitm --description 'Run command through mitmproxy'
      env http_proxy=http://127.0.0.1:8080 https_proxy=http://127.0.0.1:8080 NODE_EXTRA_CA_CERTS=$HOME/.mitmproxy/mitmproxy-ca-cert.pem $argv
  end
