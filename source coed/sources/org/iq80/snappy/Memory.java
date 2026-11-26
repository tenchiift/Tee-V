package org.iq80.snappy;

/* JADX INFO: loaded from: classes.dex */
interface Memory {
    void copyLong(byte[] bArr, int i10, byte[] bArr2, int i11);

    void copyMemory(byte[] bArr, int i10, byte[] bArr2, int i11, int i12);

    boolean fastAccessSupported();

    int loadByte(byte[] bArr, int i10);

    int loadInt(byte[] bArr, int i10);

    long loadLong(byte[] bArr, int i10);

    int lookupShort(short[] sArr, int i10);
}
