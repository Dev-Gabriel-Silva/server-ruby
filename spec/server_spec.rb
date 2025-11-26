# spec/server_spec.rb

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
end

