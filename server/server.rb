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
        puts "Cliente conectado!"
        client.close
      end
    end
end

server = HTTPServer.new(3000)
server.start

