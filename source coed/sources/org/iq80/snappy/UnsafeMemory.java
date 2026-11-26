package org.iq80.snappy;

import java.lang.reflect.Field;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
class UnsafeMemory implements Memory {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final long BYTE_ARRAY_OFFSET;
    private static final long SHORT_ARRAY_OFFSET;
    private static final long SHORT_ARRAY_STRIDE;
    private static final Unsafe unsafe;

    static {
        try {
            Field declaredField = Unsafe.class.getDeclaredField("theUnsafe");
            declaredField.setAccessible(true);
            Unsafe unsafe2 = (Unsafe) declaredField.get(null);
            unsafe = unsafe2;
            new UnsafeMemory().copyMemory(new byte[1], 0, new byte[1], 0, 1);
            BYTE_ARRAY_OFFSET = unsafe2.arrayBaseOffset(byte[].class);
            SHORT_ARRAY_OFFSET = unsafe2.arrayBaseOffset(short[].class);
            SHORT_ARRAY_STRIDE = unsafe2.arrayIndexScale(short[].class);
        } catch (Exception e10) {
            throw new RuntimeException(e10);
        }
    }

    @Override // org.iq80.snappy.Memory
    public void copyLong(byte[] bArr, int i10, byte[] bArr2, int i11) {
        Unsafe unsafe2 = unsafe;
        long j = BYTE_ARRAY_OFFSET;
        unsafe2.putLong(bArr2, j + ((long) i11), unsafe2.getLong(bArr, ((long) i10) + j));
    }

    @Override // org.iq80.snappy.Memory
    public void copyMemory(byte[] bArr, int i10, byte[] bArr2, int i11, int i12) {
        Unsafe unsafe2 = unsafe;
        long j = BYTE_ARRAY_OFFSET;
        unsafe2.copyMemory(bArr, ((long) i10) + j, bArr2, ((long) i11) + j, i12);
    }

    @Override // org.iq80.snappy.Memory
    public boolean fastAccessSupported() {
        return true;
    }

    @Override // org.iq80.snappy.Memory
    public int loadByte(byte[] bArr, int i10) {
        return unsafe.getByte(bArr, BYTE_ARRAY_OFFSET + ((long) i10)) & 255;
    }

    @Override // org.iq80.snappy.Memory
    public int loadInt(byte[] bArr, int i10) {
        return unsafe.getInt(bArr, BYTE_ARRAY_OFFSET + ((long) i10));
    }

    @Override // org.iq80.snappy.Memory
    public long loadLong(byte[] bArr, int i10) {
        return unsafe.getLong(bArr, BYTE_ARRAY_OFFSET + ((long) i10));
    }

    @Override // org.iq80.snappy.Memory
    public int lookupShort(short[] sArr, int i10) {
        return unsafe.getShort(sArr, (((long) i10) * SHORT_ARRAY_STRIDE) + SHORT_ARRAY_OFFSET) & 65535;
    }
}
