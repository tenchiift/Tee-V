package org.codehaus.stax2.typed;

/* JADX INFO: loaded from: classes.dex */
public abstract class TypedValueDecoder {
    public abstract void decode(String str) throws IllegalArgumentException;

    public abstract void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException;

    public abstract void handleEmptyValue() throws IllegalArgumentException;
}
