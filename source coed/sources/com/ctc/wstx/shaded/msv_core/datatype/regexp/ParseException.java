package com.ctc.wstx.shaded.msv_core.datatype.regexp;

/* JADX INFO: loaded from: classes.dex */
class ParseException extends RuntimeException {
    int location;

    public ParseException(String str, int i10) {
        super(str);
        this.location = i10;
    }

    public int getLocation() {
        return this.location;
    }
}
