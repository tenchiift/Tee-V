package org.codehaus.stax2.typed;

/* JADX INFO: loaded from: classes.dex */
public abstract class TypedArrayDecoder {
    public abstract boolean decodeValue(String str) throws IllegalArgumentException;

    public abstract boolean decodeValue(char[] cArr, int i10, int i11) throws IllegalArgumentException;

    public abstract int getCount();

    public abstract boolean hasRoom();
}
