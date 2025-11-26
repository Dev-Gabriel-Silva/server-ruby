# http_server ruby

require 'socket'
class HTTPServer
    def initialize(port)
      @server = TCPServer.new port
      puts "Servidor aberto na porta: #{port}"
    end

    def start
      loop do
        client = @server.accept
        client.puts "HTTP/1.1 200 OK\r\n\r\nOlá!"
        client.close
      end
    end
end

