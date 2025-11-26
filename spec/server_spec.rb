# spec/server_spec.rb
require 'net/http'
require 'uri'
require 'spec_helper'
require_relative '../server/server.rb'

RSpec.describe HTTPServer do
  describe '#initialize' do
    it 'cria um TCPServer com a porta correta' do
      # MOCK TCPServer
      fake_tcp_server = double("TCPServer")

      # Intercepta a chamada a TCPServer.new e retorna o MOCK
      allow(TCPServer).to receive(:new).with(3000).and_return(fake_tcp_server)

      server = HTTPServer.new(3000)

      # Verifica se o objeto é da classe HTTPServer
      expect(server).to be_a(HTTPServer)

      #Verifica se o @server está apontando para o MOCK
      expect(server.instance_variable_get(:@server)).to eq(fake_tcp_server)
    end
  end

  describe '#start' do
    it 'chama accept e envia resposta' do
      fake_tcp_server = double("TCPServer")
      fake_client = double("TCPSocket")

      allow(TCPServer).to receive(:new).and_return(fake_tcp_server)
      allow(fake_tcp_server).to receive(:accept).and_return(fake_client)
      allow(fake_client).to receive(:puts)
      allow(fake_client).to receive(:close)
      
      server = HTTPServer.new(3000)
      server.start(1)
      
      expect(fake_tcp_server).to have_received(:accept)
      expect(fake_client).to have_received(:puts).with("HTTP/1.1 200 OK\r\n\r\nOlá!")
      expect(fake_client).to have_received(:close)
    end
  end
end

