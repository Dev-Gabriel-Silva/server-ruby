# http_server ruby

require 'socket'
class HTTPServer
    def initialize(port)
      @server = TCPServer.new port
      puts "Servidor aberto na porta: #{port}"
    end

    def start(max_requests = nil)
      handled = 0
      loop do
        client = @server.accept
        client.puts "HTTP/1.1 200 OK\r\n\r\nOlá!"
        client.close

        handled += 1
        break if max_requests && handled >= max_requests
      end
    end
end

