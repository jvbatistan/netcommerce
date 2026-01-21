package modelo.administrador;

import java.util.List;

public class AdministradorModelo {
    public Administrador recuperarDadosAdmin(String login, String senha) {
        AdministradorDAO dao = new AdministradorDAO();
        
        Administrador a = dao.listar(login, senha);
        
        return a;
    }
    
    public List<Administrador> recuperarDadosAdmin() {
        AdministradorDAO dao = new AdministradorDAO();
        
        List<Administrador> a = dao.listar();
        
        return a;
    }
    
    public boolean atualizar(int id, String login, String email, String nome) {
        AdministradorDAO dao = new AdministradorDAO();
        Administrador admin = new Administrador();
        
        if (!email.isEmpty() && !nome.isEmpty()) {
            admin.setId(id);
            admin.setLogin(login);
            admin.setEmail(email);
            admin.setNome(nome);
            
            return dao.atualizar(admin);
        }
        
        return false;
    }
    
    public boolean deletar(int id) {
        AdministradorDAO dao = new AdministradorDAO();
        
        return dao.deletar(id);
    }
}
