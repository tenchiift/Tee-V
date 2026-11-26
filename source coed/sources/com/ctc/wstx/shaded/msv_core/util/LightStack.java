package com.ctc.wstx.shaded.msv_core.util;

/* JADX INFO: loaded from: classes.dex */
public final class LightStack {
    private Object[] buf = new Object[8];
    private int len = 0;

    public boolean contains(Object obj) {
        for (int i10 = 0; i10 < this.len; i10++) {
            if (this.buf[i10] == obj) {
                return true;
            }
        }
        return false;
    }

    public Object pop() {
        Object[] objArr = this.buf;
        int i10 = this.len - 1;
        this.len = i10;
        return objArr[i10];
    }

    public void push(Object obj) {
        try {
            Object[] objArr = this.buf;
            int i10 = this.len;
            objArr[i10] = obj;
            this.len = i10 + 1;
        } catch (ArrayIndexOutOfBoundsException unused) {
            Object[] objArr2 = this.buf;
            Object[] objArr3 = new Object[objArr2.length * 2];
            System.arraycopy(objArr2, 0, objArr3, 0, objArr2.length);
            this.buf = objArr3;
            int i11 = this.len;
            this.len = i11 + 1;
            objArr3[i11] = obj;
        }
    }

    public int size() {
        return this.len;
    }

    public Object top() {
        return this.buf[this.len - 1];
    }
}
