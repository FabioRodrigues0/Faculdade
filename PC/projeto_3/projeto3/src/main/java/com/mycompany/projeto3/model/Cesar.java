package com.mycompany.projeto3.model;

// o encode/decode da parte do html terá niveis diferentes do texto em si
// texto: shift 4, html: shift 8 (o dobro para confundir)
// § marca inicio/fim de partes HTML codificadas
public class Cesar {

    private static final int SHIFT_TEXTO = 4;
    private static final int SHIFT_HTML = 8;
    private static final char MARCADOR = '§';

    private static String shift(String texto, int shift) {
        StringBuilder resultado = new StringBuilder();
        for (char c : texto.toCharArray()) {
            resultado.append((char) (c + shift));
        }
        return resultado.toString();
    }

    public static String encode(String html) {
        StringBuilder resultado = new StringBuilder();
        int i = 0;

        while (i < html.length()) {
            if (html.charAt(i) == '<') {
                // encontrar o fim da tag HTML
                int fim = html.indexOf('>', i);
                if (fim == -1) fim = html.length() - 1;
                String tag = html.substring(i, fim + 1);
                resultado.append(MARCADOR);
                resultado.append(shift(tag, SHIFT_HTML));
                resultado.append(MARCADOR);
                i = fim + 1;
            } else {
                // texto normal ate a proxima tag
                int proxTag = html.indexOf('<', i);
                if (proxTag == -1) proxTag = html.length();
                String texto = html.substring(i, proxTag);
                resultado.append(shift(texto, SHIFT_TEXTO));
                i = proxTag;
            }
        }

        return resultado.toString();
    }

    public static String decode(String codificado) {
        StringBuilder resultado = new StringBuilder();
        int i = 0;

        while (i < codificado.length()) {
            if (codificado.charAt(i) == MARCADOR) {
                // encontrar o marcador de fim
                int fim = codificado.indexOf(MARCADOR, i + 1);
                if (fim == -1) fim = codificado.length();
                String tagCodificada = codificado.substring(i + 1, fim);
                resultado.append(shift(tagCodificada, -SHIFT_HTML));
                i = fim + 1;
            } else {
                // texto normal ate o proximo marcador
                int proxMarcador = codificado.indexOf(MARCADOR, i);
                if (proxMarcador == -1) proxMarcador = codificado.length();
                String textoCodificado = codificado.substring(i, proxMarcador);
                resultado.append(shift(textoCodificado, -SHIFT_TEXTO));
                i = proxMarcador;
            }
        }

        return resultado.toString();
    }
}