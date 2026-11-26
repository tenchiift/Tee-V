package org.msgpack.core.buffer;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.nio.BufferOverflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public class MessageBuffer {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    static final int ARRAY_BYTE_BASE_OFFSET;
    private static final String BIGENDIAN_MESSAGE_BUFFER = "org.msgpack.core.buffer.MessageBufferBE";
    private static final String DEFAULT_MESSAGE_BUFFER = "org.msgpack.core.buffer.MessageBuffer";
    private static final String UNIVERSAL_MESSAGE_BUFFER = "org.msgpack.core.buffer.MessageBufferU";
    static final boolean isUniversalBuffer;
    static final int javaVersion;
    private static final Constructor<?> mbArrConstructor;
    private static final Constructor<?> mbBBConstructor;
    static final Unsafe unsafe;
    protected final long address;
    protected final Object base;
    protected final ByteBuffer reference;
    protected final int size;

    /* JADX WARN: Code duplicated, block: B:84:0x0165  */
    /* JADX WARN: Code duplicated, block: B:86:0x016d  */
    /* JADX WARN: Code duplicated, block: B:90:0x0175  */
    /* JADX WARN: Code duplicated, block: B:96:0x012d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x017a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    static {
        boolean z10;
        char c10;
        char c11;
        boolean z11;
        Unsafe unsafe2;
        String str = BIGENDIAN_MESSAGE_BUFFER;
        Class<?> cls = Integer.TYPE;
        String str2 = UNIVERSAL_MESSAGE_BUFFER;
        int javaVersion2 = getJavaVersion();
        javaVersion = javaVersion2;
        int iArrayBaseOffset = 16;
        try {
            Class.forName("sun.misc.Unsafe");
            z11 = true;
        } catch (Exception unused) {
            z11 = false;
        } catch (Throwable th2) {
            th = th2;
            z10 = 0;
            c10 = 2;
            c11 = 0;
            unsafe = 0;
            ARRAY_BYTE_BASE_OFFSET = 16;
            isUniversalBuffer = z10;
            if (z10 == 0) {
                if (ByteOrder.nativeOrder() == ByteOrder.LITTLE_ENDIAN) {
                    str = DEFAULT_MESSAGE_BUFFER;
                }
                str2 = str;
            }
            if (DEFAULT_MESSAGE_BUFFER.equals(str2)) {
                mbArrConstructor = null;
                mbBBConstructor = null;
            } else {
                try {
                    Class<?> cls2 = Class.forName(str2);
                    Class<?>[] clsArr = new Class[3];
                    clsArr[c11] = byte[].class;
                    clsArr[1] = cls;
                    clsArr[c10] = cls;
                    Constructor<?> declaredConstructor = cls2.getDeclaredConstructor(clsArr);
                    declaredConstructor.setAccessible(true);
                    mbArrConstructor = declaredConstructor;
                    Class<?>[] clsArr2 = new Class[1];
                    clsArr2[c11] = ByteBuffer.class;
                    Constructor<?> declaredConstructor2 = cls2.getDeclaredConstructor(clsArr2);
                    declaredConstructor2.setAccessible(true);
                    mbBBConstructor = declaredConstructor2;
                } catch (Exception e10) {
                    e10.printStackTrace(System.err);
                    throw new RuntimeException(e10);
                }
            }
            throw th;
        }
        try {
            try {
                c10 = 2;
                c11 = 0;
                try {
                    boolean z12 = Boolean.parseBoolean(System.getProperty("msgpack.universal-buffer", "false")) || System.getProperty("java.runtime.name", "").toLowerCase().contains("android") || (System.getProperty("com.google.appengine.runtime.version") != null) || javaVersion < 7 || !z11;
                    if (z12) {
                        unsafe2 = null;
                    } else {
                        try {
                            Field declaredField = Unsafe.class.getDeclaredField("theUnsafe");
                            declaredField.setAccessible(true);
                            unsafe2 = (Unsafe) declaredField.get(null);
                            try {
                                if (unsafe2 == null) {
                                    throw new RuntimeException("Unsafe is unavailable");
                                }
                                iArrayBaseOffset = unsafe2.arrayBaseOffset(byte[].class);
                                int iArrayIndexScale = unsafe2.arrayIndexScale(byte[].class);
                                if (iArrayIndexScale != 1) {
                                    throw new IllegalStateException("Byte array index scale must be 1, but is " + iArrayIndexScale);
                                }
                            } catch (Exception e11) {
                                e = e11;
                                e.printStackTrace(System.err);
                                unsafe = unsafe2;
                                ARRAY_BYTE_BASE_OFFSET = 16;
                                isUniversalBuffer = true;
                                if (!DEFAULT_MESSAGE_BUFFER.equals(UNIVERSAL_MESSAGE_BUFFER)) {
                                    try {
                                        Class<?> cls3 = Class.forName(UNIVERSAL_MESSAGE_BUFFER);
                                        Class<?>[] clsArr3 = new Class[3];
                                        clsArr3[c11] = byte[].class;
                                        clsArr3[1] = cls;
                                        clsArr3[c10] = cls;
                                        Constructor<?> declaredConstructor3 = cls3.getDeclaredConstructor(clsArr3);
                                        declaredConstructor3.setAccessible(true);
                                        mbArrConstructor = declaredConstructor3;
                                        Class<?>[] clsArr4 = new Class[1];
                                        clsArr4[c11] = ByteBuffer.class;
                                        Constructor<?> declaredConstructor4 = cls3.getDeclaredConstructor(clsArr4);
                                        declaredConstructor4.setAccessible(true);
                                        mbBBConstructor = declaredConstructor4;
                                        return;
                                    } catch (Exception e12) {
                                        e12.printStackTrace(System.err);
                                        throw new RuntimeException(e12);
                                    }
                                }
                            }
                        } catch (Exception e13) {
                            e = e13;
                            unsafe2 = null;
                        } catch (Throwable th3) {
                            th = th3;
                            z10 = z12;
                            unsafe = 0;
                            ARRAY_BYTE_BASE_OFFSET = 16;
                            isUniversalBuffer = z10;
                            if (z10 == 0) {
                                if (ByteOrder.nativeOrder() == ByteOrder.LITTLE_ENDIAN) {
                                    str = DEFAULT_MESSAGE_BUFFER;
                                }
                                str2 = str;
                            }
                            if (DEFAULT_MESSAGE_BUFFER.equals(str2)) {
                                mbArrConstructor = null;
                                mbBBConstructor = null;
                            } else {
                                Class<?> cls4 = Class.forName(str2);
                                Class<?>[] clsArr5 = new Class[3];
                                clsArr5[c11] = byte[].class;
                                clsArr5[1] = cls;
                                clsArr5[c10] = cls;
                                Constructor<?> declaredConstructor5 = cls4.getDeclaredConstructor(clsArr5);
                                declaredConstructor5.setAccessible(true);
                                mbArrConstructor = declaredConstructor5;
                                Class<?>[] clsArr6 = new Class[1];
                                clsArr6[c11] = ByteBuffer.class;
                                Constructor<?> declaredConstructor6 = cls4.getDeclaredConstructor(clsArr6);
                                declaredConstructor6.setAccessible(true);
                                mbBBConstructor = declaredConstructor6;
                            }
                            throw th;
                        }
                    }
                    unsafe = unsafe2;
                    ARRAY_BYTE_BASE_OFFSET = iArrayBaseOffset;
                    isUniversalBuffer = z12;
                    if (!z12) {
                        if (ByteOrder.nativeOrder() == ByteOrder.LITTLE_ENDIAN) {
                            str = DEFAULT_MESSAGE_BUFFER;
                        }
                        str2 = str;
                    }
                    if (!DEFAULT_MESSAGE_BUFFER.equals(str2)) {
                        try {
                            Class<?> cls5 = Class.forName(str2);
                            Constructor<?> declaredConstructor7 = cls5.getDeclaredConstructor(byte[].class, cls, cls);
                            declaredConstructor7.setAccessible(true);
                            mbArrConstructor = declaredConstructor7;
                            Constructor<?> declaredConstructor8 = cls5.getDeclaredConstructor(ByteBuffer.class);
                            declaredConstructor8.setAccessible(true);
                            mbBBConstructor = declaredConstructor8;
                            return;
                        } catch (Exception e14) {
                            e14.printStackTrace(System.err);
                            throw new RuntimeException(e14);
                        }
                    }
                } catch (Exception e15) {
                    e = e15;
                    unsafe2 = null;
                    e.printStackTrace(System.err);
                    unsafe = unsafe2;
                    ARRAY_BYTE_BASE_OFFSET = 16;
                    isUniversalBuffer = true;
                    if (!DEFAULT_MESSAGE_BUFFER.equals(UNIVERSAL_MESSAGE_BUFFER)) {
                        Class<?> cls6 = Class.forName(UNIVERSAL_MESSAGE_BUFFER);
                        Class<?>[] clsArr7 = new Class[3];
                        clsArr7[c11] = byte[].class;
                        clsArr7[1] = cls;
                        clsArr7[c10] = cls;
                        Constructor<?> declaredConstructor9 = cls6.getDeclaredConstructor(clsArr7);
                        declaredConstructor9.setAccessible(true);
                        mbArrConstructor = declaredConstructor9;
                        Class<?>[] clsArr8 = new Class[1];
                        clsArr8[c11] = ByteBuffer.class;
                        Constructor<?> declaredConstructor10 = cls6.getDeclaredConstructor(clsArr8);
                        declaredConstructor10.setAccessible(true);
                        mbBBConstructor = declaredConstructor10;
                        return;
                    }
                    mbArrConstructor = null;
                    mbBBConstructor = null;
                } catch (Throwable th4) {
                    th = th4;
                    z10 = 0;
                    unsafe = 0;
                    ARRAY_BYTE_BASE_OFFSET = 16;
                    isUniversalBuffer = z10;
                    if (z10 == 0) {
                        if (ByteOrder.nativeOrder() == ByteOrder.LITTLE_ENDIAN) {
                            str = DEFAULT_MESSAGE_BUFFER;
                        }
                        str2 = str;
                    }
                    if (DEFAULT_MESSAGE_BUFFER.equals(str2)) {
                        mbArrConstructor = null;
                        mbBBConstructor = null;
                    } else {
                        Class<?> cls7 = Class.forName(str2);
                        Class<?>[] clsArr9 = new Class[3];
                        clsArr9[c11] = byte[].class;
                        clsArr9[1] = cls;
                        clsArr9[c10] = cls;
                        Constructor<?> declaredConstructor11 = cls7.getDeclaredConstructor(clsArr9);
                        declaredConstructor11.setAccessible(true);
                        mbArrConstructor = declaredConstructor11;
                        Class<?>[] clsArr10 = new Class[1];
                        clsArr10[c11] = ByteBuffer.class;
                        Constructor<?> declaredConstructor12 = cls7.getDeclaredConstructor(clsArr10);
                        declaredConstructor12.setAccessible(true);
                        mbBBConstructor = declaredConstructor12;
                    }
                    throw th;
                }
            } catch (Throwable th5) {
                th = th5;
                z10 = javaVersion2;
            }
        } catch (Exception e16) {
            e = e16;
            c10 = 2;
            c11 = 0;
        } catch (Throwable th6) {
            th = th6;
            c10 = 2;
            c11 = 0;
        }
        mbArrConstructor = null;
        mbBBConstructor = null;
    }

    public MessageBuffer(Object obj, long j, int i10) {
        this.base = obj;
        this.address = j;
        this.size = i10;
        this.reference = null;
    }

    public MessageBuffer(ByteBuffer byteBuffer) {
        if (!byteBuffer.isDirect()) {
            if (!byteBuffer.hasArray()) {
                throw new IllegalArgumentException("Only the array-backed ByteBuffer or DirectBuffer is supported");
            }
            this.base = byteBuffer.array();
            this.address = byteBuffer.position() + byteBuffer.arrayOffset() + ARRAY_BYTE_BASE_OFFSET;
            this.size = byteBuffer.remaining();
            this.reference = null;
            return;
        }
        if (isUniversalBuffer) {
            this.base = null;
            this.address = 0L;
            this.size = byteBuffer.remaining();
            this.reference = null;
            return;
        }
        this.base = null;
        this.address = DirectBufferAccess.getAddress(byteBuffer) + ((long) byteBuffer.position());
        this.size = byteBuffer.remaining();
        this.reference = byteBuffer;
    }

    public MessageBuffer(byte[] bArr, int i10, int i11) {
        this.base = bArr;
        this.address = ARRAY_BYTE_BASE_OFFSET + i10;
        this.size = i11;
        this.reference = null;
    }

    public static MessageBuffer allocate(int i10) {
        if (i10 >= 0) {
            return wrap(new byte[i10]);
        }
        throw new IllegalArgumentException("size must not be negative");
    }

    private static int getJavaVersion() {
        String property = System.getProperty("java.specification.version", "");
        int iIndexOf = property.indexOf(46);
        if (iIndexOf == -1) {
            try {
                return Integer.parseInt(property);
            } catch (NumberFormatException e10) {
                e10.printStackTrace(System.err);
                return 6;
            }
        }
        try {
            int i10 = Integer.parseInt(property.substring(0, iIndexOf));
            return i10 > 1 ? i10 : Integer.parseInt(property.substring(iIndexOf + 1));
        } catch (NumberFormatException e11) {
            e11.printStackTrace(System.err);
            return 6;
        }
    }

    private static MessageBuffer newInstance(Constructor<?> constructor, Object... objArr) {
        try {
            return (MessageBuffer) constructor.newInstance(objArr);
        } catch (IllegalAccessException e10) {
            throw new IllegalStateException(e10);
        } catch (InstantiationException e11) {
            throw new IllegalStateException(e11);
        } catch (InvocationTargetException e12) {
            if (e12.getCause() instanceof RuntimeException) {
                throw ((RuntimeException) e12.getCause());
            }
            if (e12.getCause() instanceof Error) {
                throw ((Error) e12.getCause());
            }
            throw new IllegalStateException(e12.getCause());
        }
    }

    private static MessageBuffer newMessageBuffer(ByteBuffer byteBuffer) {
        byteBuffer.getClass();
        Constructor<?> constructor = mbBBConstructor;
        return constructor != null ? newInstance(constructor, byteBuffer) : new MessageBuffer(byteBuffer);
    }

    private static MessageBuffer newMessageBuffer(byte[] bArr, int i10, int i11) {
        bArr.getClass();
        Constructor<?> constructor = mbArrConstructor;
        return constructor != null ? newInstance(constructor, bArr, Integer.valueOf(i10), Integer.valueOf(i11)) : new MessageBuffer(bArr, i10, i11);
    }

    public static void releaseBuffer(MessageBuffer messageBuffer) {
        if (isUniversalBuffer || messageBuffer.hasArray()) {
            return;
        }
        if (DirectBufferAccess.isDirectByteBufferInstance(messageBuffer.reference)) {
            DirectBufferAccess.clean(messageBuffer.reference);
        } else {
            unsafe.freeMemory(messageBuffer.address);
        }
    }

    public static MessageBuffer wrap(ByteBuffer byteBuffer) {
        return newMessageBuffer(byteBuffer);
    }

    public static MessageBuffer wrap(byte[] bArr) {
        return newMessageBuffer(bArr, 0, bArr.length);
    }

    public static MessageBuffer wrap(byte[] bArr, int i10, int i11) {
        return newMessageBuffer(bArr, i10, i11);
    }

    public byte[] array() {
        return (byte[]) this.base;
    }

    public int arrayOffset() {
        return ((int) this.address) - ARRAY_BYTE_BASE_OFFSET;
    }

    public void copyTo(int i10, MessageBuffer messageBuffer, int i11, int i12) {
        unsafe.copyMemory(this.base, this.address + ((long) i10), messageBuffer.base, ((long) i11) + messageBuffer.address, i12);
    }

    public boolean getBoolean(int i10) {
        return unsafe.getBoolean(this.base, this.address + ((long) i10));
    }

    public byte getByte(int i10) {
        return unsafe.getByte(this.base, this.address + ((long) i10));
    }

    public void getBytes(int i10, int i11, ByteBuffer byteBuffer) {
        if (byteBuffer.remaining() < i11) {
            throw new BufferOverflowException();
        }
        byteBuffer.put(sliceAsByteBuffer(i10, i11));
    }

    public void getBytes(int i10, byte[] bArr, int i11, int i12) {
        unsafe.copyMemory(this.base, this.address + ((long) i10), bArr, ARRAY_BYTE_BASE_OFFSET + i11, i12);
    }

    public double getDouble(int i10) {
        return Double.longBitsToDouble(getLong(i10));
    }

    public float getFloat(int i10) {
        return Float.intBitsToFloat(getInt(i10));
    }

    public int getInt(int i10) {
        return Integer.reverseBytes(unsafe.getInt(this.base, this.address + ((long) i10)));
    }

    public long getLong(int i10) {
        return Long.reverseBytes(unsafe.getLong(this.base, this.address + ((long) i10)));
    }

    public short getShort(int i10) {
        return Short.reverseBytes(unsafe.getShort(this.base, this.address + ((long) i10)));
    }

    public boolean hasArray() {
        return this.base != null;
    }

    public void putBoolean(int i10, boolean z10) {
        unsafe.putBoolean(this.base, this.address + ((long) i10), z10);
    }

    public void putByte(int i10, byte b10) {
        unsafe.putByte(this.base, this.address + ((long) i10), b10);
    }

    public void putByteBuffer(int i10, ByteBuffer byteBuffer, int i11) {
        if (byteBuffer.isDirect()) {
            unsafe.copyMemory((Object) null, DirectBufferAccess.getAddress(byteBuffer) + ((long) byteBuffer.position()), this.base, this.address + ((long) i10), i11);
            byteBuffer.position(byteBuffer.position() + i11);
            return;
        }
        if (byteBuffer.hasArray()) {
            unsafe.copyMemory(byteBuffer.array(), byteBuffer.position() + ARRAY_BYTE_BASE_OFFSET, this.base, this.address + ((long) i10), i11);
            byteBuffer.position(byteBuffer.position() + i11);
            return;
        }
        if (hasArray()) {
            byteBuffer.get((byte[]) this.base, i10, i11);
            return;
        }
        for (int i12 = 0; i12 < i11; i12++) {
            unsafe.putByte(this.base, this.address + ((long) i10), byteBuffer.get());
        }
    }

    public void putBytes(int i10, byte[] bArr, int i11, int i12) {
        unsafe.copyMemory(bArr, ARRAY_BYTE_BASE_OFFSET + i11, this.base, this.address + ((long) i10), i12);
    }

    public void putDouble(int i10, double d10) {
        putLong(i10, Double.doubleToRawLongBits(d10));
    }

    public void putFloat(int i10, float f10) {
        putInt(i10, Float.floatToRawIntBits(f10));
    }

    public void putInt(int i10, int i11) {
        unsafe.putInt(this.base, this.address + ((long) i10), Integer.reverseBytes(i11));
    }

    public void putLong(int i10, long j) {
        unsafe.putLong(this.base, ((long) i10) + this.address, Long.reverseBytes(j));
    }

    public void putMessageBuffer(int i10, MessageBuffer messageBuffer, int i11, int i12) {
        unsafe.copyMemory(messageBuffer.base, messageBuffer.address + ((long) i11), this.base, ((long) i10) + this.address, i12);
    }

    public void putShort(int i10, short s10) {
        unsafe.putShort(this.base, this.address + ((long) i10), Short.reverseBytes(s10));
    }

    public int size() {
        return this.size;
    }

    public MessageBuffer slice(int i10, int i11) {
        if (i10 == 0 && i11 == size()) {
            return this;
        }
        if (i10 + i11 <= size()) {
            return new MessageBuffer(this.base, this.address + ((long) i10), i11);
        }
        throw new IllegalArgumentException();
    }

    public ByteBuffer sliceAsByteBuffer() {
        return sliceAsByteBuffer(0, size());
    }

    public ByteBuffer sliceAsByteBuffer(int i10, int i11) {
        return hasArray() ? ByteBuffer.wrap((byte[]) this.base, (int) ((this.address - ((long) ARRAY_BYTE_BASE_OFFSET)) + ((long) i10)), i11) : DirectBufferAccess.newByteBuffer(this.address, i10, i11, this.reference);
    }

    public byte[] toByteArray() {
        byte[] bArr = new byte[size()];
        unsafe.copyMemory(this.base, this.address, bArr, ARRAY_BYTE_BASE_OFFSET, size());
        return bArr;
    }

    public String toHexString(int i10, int i11) {
        StringBuilder sb2 = new StringBuilder();
        for (int i12 = i10; i12 < i11; i12++) {
            if (i12 != i10) {
                sb2.append(" ");
            }
            sb2.append(String.format("%02x", Byte.valueOf(getByte(i12))));
        }
        return sb2.toString();
    }
}
