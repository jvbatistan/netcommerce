let visibleMenuCliente = true;

let botaoCliente = document.getElementById("sectionCliente").getElementsByTagName("header")[0].getElementsByTagName("h3")[0];
let alturaPadraoCliente = document.getElementById("sectionCliente").getElementsByTagName("section")[0].clientHeight;
let botoesMenu = document.getElementById("sectionCliente").getElementsByTagName("section")[0].getElementsByTagName("li");

if (visibleMenuCliente) {
    document.getElementById("sectionCliente").getElementsByTagName("section")[0].style.height = 0 + 'px';
    document.getElementById("sectionCliente").getElementsByTagName("section")[0].style.padding = 0 + 'px';
    document.getElementById("sectionCliente").getElementsByTagName("section")[0].style.borderTop = 'none';
    document.getElementById("sectionCliente").style.borderTop = "none";
    botaoCliente.style.borderBottom = "none";
    visibleMenuCliente = false;
}

botaoCliente.onclick = function () {
    let menu = document.getElementById("header").getElementsByTagName("section")[1].getElementsByTagName("section")[0];

    if (!visibleMenuCliente) {
        menu.style.transition = "all ease 0.5s";
        menu.style.height = alturaPadraoCliente + "px";
        menu.style.overflow = "hidden";

        this.style.border = "1px solid #FDE74C";
        this.style.borderBottom = "none";

        menu.style.marginTop = "-1px";

        visibleMenuCliente = true;
    } else {
        menu.style.transition = "all ease 0.5s";
        menu.style.height = 0;
        menu.style.marginBottom = 0;
        menu.style.marginTop = "0px";

        this.style.border = "none";

        visibleMenuCliente = false;
    }
}

botaoCliente.onmouseover = function () {
    document.getElementById("sectionCliente").getElementsByTagName("header")[0].style.background = "#000000";
    this.style.cursor = "pointer";
}

botaoCliente.onmouseout = function () {
    document.getElementById("sectionCliente").getElementsByTagName("header")[0].style.background = "#2A2D34";
    this.style.cursor = "default";
}

for (let i = 0; i < botoesMenu.length; i++) {
    botoesMenu[i].onmouseover = function () {
        this.style.background = "#000000";
        this.style.borderBottom = "none";
        this.style.cursor = "pointer";
    }

    botoesMenu[i].onmouseout = function () {
        this.style.background = "#2A2D34";
        this.style.borderBottom = "none";
        this.style.cursor = "default";
    }
}