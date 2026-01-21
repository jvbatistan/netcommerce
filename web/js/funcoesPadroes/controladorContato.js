let botaoContato = $("#menu ul li:eq(6)");
let submenuContato = $("#submenuContato");

botaoContato.click(function() {
    if (submenuContato.css("display") == "none") {
        $(this).css("background", "#000000");
        submenuContato.show(300);
    }
    else if (($("#submenuContato input:eq(0)").is(":focus") == false) &&
             ($("#submenuContato input:eq(1)").is(":focus") == false) &&
             ($("#submenuContato textarea").is(":focus") == false)) {
        $(this).css("background", "#2A2D34");
        submenuContato.hide(300);
    }
});