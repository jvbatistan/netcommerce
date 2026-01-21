package modelo.carrinhocompra;

import java.util.ArrayList;
import java.util.List;
import modelo.produto.Produto;
import modelo.produto.ProdutoModelo;

public final class CarrinhoCompraNegocio {
    private static final String SEPARADOR_DE_ITENS = "SEP_ITENS";
    private static final String SEPARADOR_NO_ITEM = "SEP_REGISTRO";

    private CarrinhoCompraNegocio() {
    }
    
    public static final List<CarrinhoCompraItem> obterCarrinhoCompra(String valor) {
        List<CarrinhoCompraItem> carrinhoCompraItens = new ArrayList<>();
        
        if (valor == null || valor.trim().length() == 0 || !valor.contains(SEPARADOR_NO_ITEM)) {
            return carrinhoCompraItens;
        }
        
        ProdutoModelo produtoModelo = new ProdutoModelo();
        
        if (valor.contains(SEPARADOR_DE_ITENS)) {
            String[] itens = valor.split(SEPARADOR_DE_ITENS);
            for (int i = 0; itens != null && i < itens.length; i++) {
                String[] item = itens[i].split(SEPARADOR_NO_ITEM);
                CarrinhoCompraItem carrinhoCompraItem = new CarrinhoCompraItem();
                Produto produto = produtoModelo.listarProduto(Integer.parseInt(item[0]));
                carrinhoCompraItem.setProduto(produto);
                carrinhoCompraItem.setQuantidade(Integer.parseInt(item[1]));
                carrinhoCompraItens.add(carrinhoCompraItem);
            }
            
        } else {
            String[] item = valor.split(SEPARADOR_NO_ITEM);
            CarrinhoCompraItem carrinhoCompraItem = new CarrinhoCompraItem();
            Produto produto = produtoModelo.listarProduto(Integer.parseInt(item[0]));
            carrinhoCompraItem.setProduto(produto);
            carrinhoCompraItem.setQuantidade(Integer.parseInt(item[1]));
            carrinhoCompraItens.add(carrinhoCompraItem);
        }
        return carrinhoCompraItens;
    }

    public static final String adicionarItem(int produtoId, int quantidade, String valor) {
        List<CarrinhoCompraItem> carrinhoCompraItens = obterCarrinhoCompra(valor);
        if (carrinhoCompraItens.isEmpty()) {
            return produtoId + SEPARADOR_NO_ITEM + quantidade;
        }
        boolean adicionou = false;
        String resultado = "";
        for (CarrinhoCompraItem carrinhoCompraItem : carrinhoCompraItens) {
            if (carrinhoCompraItem.getProduto().getId() == produtoId) {
                carrinhoCompraItem.setQuantidade(carrinhoCompraItem.getQuantidade() + quantidade);
                adicionou = true;
            }
            if (!resultado.isEmpty()) {
                resultado += SEPARADOR_DE_ITENS;
            }
            resultado += carrinhoCompraItem.getProduto().getId() + SEPARADOR_NO_ITEM + carrinhoCompraItem.getQuantidade();
        }
        if (!adicionou) {
            resultado += SEPARADOR_DE_ITENS + produtoId + SEPARADOR_NO_ITEM + quantidade;
        }
        
        return resultado;
    }

    public static final String removerItem(int produtoId, String valor) {
        List<CarrinhoCompraItem> carrinhoCompraItens = obterCarrinhoCompra(valor);
        if (carrinhoCompraItens.isEmpty()) {
            return "";
        }
        String resultado = "";
        for (CarrinhoCompraItem carrinhoCompraItem : carrinhoCompraItens) {
            if (carrinhoCompraItem.getProduto().getId() == produtoId) {
                continue;
            }
            if (!resultado.isEmpty()) {
                resultado += SEPARADOR_DE_ITENS;
            }
            resultado += carrinhoCompraItem.getProduto().getId() + SEPARADOR_NO_ITEM + carrinhoCompraItem.getQuantidade();
        }
        return resultado;
    }

}
