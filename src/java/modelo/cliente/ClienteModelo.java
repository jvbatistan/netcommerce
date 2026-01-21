package modelo.cliente;

import java.util.List;

public class ClienteModelo {
    public boolean cadastrar(String login, String email, String senha, String nome, String endereco) {
        ClienteDAO dao = new ClienteDAO();
        
        Cliente c = new Cliente();
        
        c.setId(999999);
        c.setLogin(login);
        c.setEmail(email);
        c.setSenha(senha);
        c.setNome(nome);
        c.setEndereco(endereco);
        
        return dao.cadastrar(c);
    }
    
    public Cliente recuperarDadosCliente(String login, String senha) {
        ClienteDAO dao = new ClienteDAO();
        
        return dao.listar(login, senha);
    }
    
    public Cliente recuperarDadosCliente(int id) {
        ClienteDAO dao = new ClienteDAO();
        
        return dao.listar(id);
    }
    
    public List<Cliente> recuperarTodosClientes() {
        List<Cliente> clientes = null;
        
        ClienteDAO clienteDAO = new ClienteDAO();
        clientes = clienteDAO.listar();
        
        return clientes;
    }
    
    public boolean atualizar(int id, String login, String email, String nome, String endereco) {
        ClienteDAO dao = new ClienteDAO();
        Cliente cliente = new Cliente();
        
        if (!email.isEmpty() && !nome.isEmpty() && !endereco.isEmpty()) {
            cliente.setId(id);
            cliente.setLogin(login);
            cliente.setEmail(email);
            cliente.setNome(nome);
            cliente.setEndereco(endereco);
            
            return dao.atualizar(cliente);
        }
        
        return false;
    }
    
    public boolean deletar(int id) {
        ClienteDAO clienteDAO = new ClienteDAO();
        
        return clienteDAO.deletar(id);
    }
}
