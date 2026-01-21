let botaoCategoria = $("#menu ul li:eq(1)")
let submenuCategorias = $("#submenuCategorias");

botaoCategoria.click(function() {
    if (submenuCategorias.css("display") == "none") {
        submenuCategorias.show(300);
    }
    else {
        submenuCategorias.hide(300);
    }
});