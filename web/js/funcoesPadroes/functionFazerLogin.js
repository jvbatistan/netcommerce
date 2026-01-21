let botaoLogin = document.getElementById("sectionFazerLogin").getElementsByTagName("form")[0].getElementsByTagName("section")[1].getElementsByTagName("input")[0];

botaoLogin.onclick = function () {
    document.getElementById("sectionFazerLogin").getElementsByTagName("form")[0].addEventListener('submit', handleForm);

    let rotuloDados = document.getElementById("sectionFazerLogin").getElementsByTagName("form")[0].getElementsByTagName("section")[0].getElementsByTagName("span")[0];
    let dadosColhidos = document.getElementById("sectionFazerLogin").getElementsByTagName("form")[0].getElementsByTagName("section")[0].getElementsByTagName("input")[0];

    let dadosValidos = true;

    for (let i = 0; i < dadosColhidos.length; i++) {
        if (!validarCampos(dadosColhidos[i].value)) {
            dadosInvalidos(rotuloDados[i], 0);
            dadosValidos = false;
            dadosColhidos[i].focus();
            break;
        }
        if ((i == 0) && !validarCampoTextoTamanho(dadosColhidos[i].value, 5, 12)) {
            dadosInvalidos(rotuloDados[i], 1);
            dadosValidos = false;
            dadosColhidos[i].focus();
            break;
        }
        if ((i == 2) && !validarCampoTextoTamanho(dadosColhidos[i].value, 8, 14)) {
            dadosInvalidos(rotuloDados[i], 2);
            dadosValidos = false;
            dadosColhidos[i].focus();
            break;
        }
        // if ((i == 0) && !validarCampoTextoTamanho(dadosColhidos[i].value, 5, 12)) {
        // 	dadosInvalidos(rotuloDados[i], 3);
        // 	dadosValidos = false;
        // 	break;
        // }
    }

    if (dadosValidos) {
        document.getElementById("sectionFazerLogin").getElementsByTagName("form")[0].submit();
    }
}

botaoLogin.onmouseover = function () {
    this.style.cursor = "pointer";
}

botaoLogin.onmouseout = function () {
    this.style.cursor = "default";
}

function handleForm(event) {
    event.preventDefault();
}

function dadosInvalidos(dados, indice) {
    switch (indice) {
        case 0:
            window.alert("O campo '" + dados.innerText.split(":")[0] + "' não pode ser vazio e/ou conter " +
                    "caracteres especiais. Preencha o campo corretamente e tente novamente, por favor.");
            break;

        case 1:
            window.alert("O campo '" + dados.innerText.split(":")[0] + "' não preenche todos os requisitos " +
                    "corretos. O campo '" + dados.innerText.split(":")[0] + "' deve conter um login com tamanho " +
                    "entre 5 e 12 caracteres. Preencha o campo corretamente e tente novamente, por favor.");
            break;

        case 2:
            window.alert("O campo '" + dados.innerText.split(":")[0] + "' não preenche todos os requisitos " +
                    "corretos. O campo '" + dados.innerText.split(":")[0] + "' deve conter uma senha com tamanho " +
                    "entre 8 e 14 caracteres contendo letras maiúsculas, minúsculas e números. Preencha o " +
                    "campo corretamente e tente novamente, por favor.");
            break;

        case 3:
            window.alert("O campo '" + dados.innerText.split(":")[0] + "' já está sendo utilizado. " +
                    "Escolha outro 'login' e tente novamente, por favor.");
            break;
            // default:
            // 	dados.focus();
            // 	break;
    }
}

function validarCampos(dados) {
    if (dados == null || dados == "" || dados == " " || dados == undefined || dados == NaN) {
        return false;
    }
    return true;
}

function validarCampoTextoTamanho(dados, minimo, maximo) {
    if (dados == null || dados == "" || /^\s+$/.test(dados) || dados.length < minimo || dados.length > maximo) {
        return false;
    }
    return true;
}