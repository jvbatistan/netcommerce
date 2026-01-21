/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package modelo.compra;

import java.sql.Date;
import java.util.List;
import modelo.compraProduto.CompraProduto;
/**
 *
 * @author JV
 */
public class Compra {
    private int id;
    private Date data;
    private int idCliente;
    private List<CompraProduto> compraProduto;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Date getData() {
        return data;
    }

    public void setData(Date data) {
        this.data = data;
    }

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    public List<CompraProduto> getCompraProduto() {
        return compraProduto;
    }

    public void setCompraProduto(List<CompraProduto> compraProduto) {
        this.compraProduto = compraProduto;
    }
}
