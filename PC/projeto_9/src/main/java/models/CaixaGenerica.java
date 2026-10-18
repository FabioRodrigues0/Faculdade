package models;


public class CaixaGenerica<E> {
    private E elem;

    public CaixaGenerica(){
        this.elem = null;
    }

    public void guarda(E obj){
        this.elem = obj;
    }

    public E consulta(){
        return this.elem;
    }

    public E retira(){
        E r = elem;
        elem = null;
        return r;
    }

    public boolean isVazio(){
        return this.elem == null ? true : false;
    }
}
