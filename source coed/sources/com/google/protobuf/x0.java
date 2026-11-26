package com.google.protobuf;

import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.AccessController;
import java.security.PrivilegedExceptionAction;
import java.util.logging.Level;
import java.util.logging.Logger;
import org.iq80.snappy.SnappyFramed;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Unsafe f12604a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Class<?> f12605b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e f12606c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f12607d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f12608e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long f12609f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final long f12610g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final boolean f12611h;

    public class a implements PrivilegedExceptionAction<Unsafe> {
        public static Unsafe a() throws Exception {
            for (java.lang.reflect.Field field : Unsafe.class.getDeclaredFields()) {
                field.setAccessible(true);
                Object obj = field.get(null);
                if (Unsafe.class.isInstance(obj)) {
                    return (Unsafe) Unsafe.class.cast(obj);
                }
            }
            return null;
        }

        @Override // java.security.PrivilegedExceptionAction
        public final /* bridge */ /* synthetic */ Unsafe run() throws Exception {
            return a();
        }
    }

    public static final class b extends e {
        @Override // com.google.protobuf.x0.e
        public final void c(long j, byte[] bArr, long j10, long j11) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final void d(byte[] bArr, long j, long j10, long j11) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final boolean e(Object obj, long j) {
            if (x0.f12611h) {
                return x0.j(obj, j) != 0;
            }
            return x0.k(obj, j) != 0;
        }

        @Override // com.google.protobuf.x0.e
        public final byte f(long j) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final byte g(Object obj, long j) {
            return x0.f12611h ? x0.j(obj, j) : x0.k(obj, j);
        }

        @Override // com.google.protobuf.x0.e
        public final double h(Object obj, long j) {
            return Double.longBitsToDouble(l(obj, j));
        }

        @Override // com.google.protobuf.x0.e
        public final float i(Object obj, long j) {
            return Float.intBitsToFloat(j(obj, j));
        }

        @Override // com.google.protobuf.x0.e
        public final long k(long j) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final void o(Object obj, long j, boolean z10) {
            if (x0.f12611h) {
                x0.o(obj, j, z10 ? (byte) 1 : (byte) 0);
            } else {
                x0.p(obj, j, z10 ? (byte) 1 : (byte) 0);
            }
        }

        @Override // com.google.protobuf.x0.e
        public final void p(byte b10, long j) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final void q(Object obj, long j, byte b10) {
            if (x0.f12611h) {
                x0.o(obj, j, b10);
            } else {
                x0.p(obj, j, b10);
            }
        }

        @Override // com.google.protobuf.x0.e
        public final void r(Object obj, long j, double d10) {
            u(obj, j, Double.doubleToLongBits(d10));
        }

        @Override // com.google.protobuf.x0.e
        public final void s(Object obj, long j, float f10) {
            t(obj, j, Float.floatToIntBits(f10));
        }

        @Override // com.google.protobuf.x0.e
        public final boolean x() {
            return false;
        }
    }

    public static final class c extends e {
        @Override // com.google.protobuf.x0.e
        public final void c(long j, byte[] bArr, long j10, long j11) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final void d(byte[] bArr, long j, long j10, long j11) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final boolean e(Object obj, long j) {
            if (x0.f12611h) {
                return x0.j(obj, j) != 0;
            }
            return x0.k(obj, j) != 0;
        }

        @Override // com.google.protobuf.x0.e
        public final byte f(long j) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final byte g(Object obj, long j) {
            return x0.f12611h ? x0.j(obj, j) : x0.k(obj, j);
        }

        @Override // com.google.protobuf.x0.e
        public final double h(Object obj, long j) {
            return Double.longBitsToDouble(l(obj, j));
        }

        @Override // com.google.protobuf.x0.e
        public final float i(Object obj, long j) {
            return Float.intBitsToFloat(j(obj, j));
        }

        @Override // com.google.protobuf.x0.e
        public final long k(long j) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final void o(Object obj, long j, boolean z10) {
            if (x0.f12611h) {
                x0.o(obj, j, z10 ? (byte) 1 : (byte) 0);
            } else {
                x0.p(obj, j, z10 ? (byte) 1 : (byte) 0);
            }
        }

        @Override // com.google.protobuf.x0.e
        public final void p(byte b10, long j) {
            throw new UnsupportedOperationException();
        }

        @Override // com.google.protobuf.x0.e
        public final void q(Object obj, long j, byte b10) {
            if (x0.f12611h) {
                x0.o(obj, j, b10);
            } else {
                x0.p(obj, j, b10);
            }
        }

        @Override // com.google.protobuf.x0.e
        public final void r(Object obj, long j, double d10) {
            u(obj, j, Double.doubleToLongBits(d10));
        }

        @Override // com.google.protobuf.x0.e
        public final void s(Object obj, long j, float f10) {
            t(obj, j, Float.floatToIntBits(f10));
        }

        @Override // com.google.protobuf.x0.e
        public final boolean x() {
            return false;
        }
    }

    public static final class d extends e {
        @Override // com.google.protobuf.x0.e
        public final void c(long j, byte[] bArr, long j10, long j11) {
            this.f12612a.copyMemory((Object) null, j, bArr, x0.f12609f + j10, j11);
        }

        @Override // com.google.protobuf.x0.e
        public final void d(byte[] bArr, long j, long j10, long j11) {
            this.f12612a.copyMemory(bArr, x0.f12609f + j, (Object) null, j10, j11);
        }

        @Override // com.google.protobuf.x0.e
        public final boolean e(Object obj, long j) {
            return this.f12612a.getBoolean(obj, j);
        }

        @Override // com.google.protobuf.x0.e
        public final byte f(long j) {
            return this.f12612a.getByte(j);
        }

        @Override // com.google.protobuf.x0.e
        public final byte g(Object obj, long j) {
            return this.f12612a.getByte(obj, j);
        }

        @Override // com.google.protobuf.x0.e
        public final double h(Object obj, long j) {
            return this.f12612a.getDouble(obj, j);
        }

        @Override // com.google.protobuf.x0.e
        public final float i(Object obj, long j) {
            return this.f12612a.getFloat(obj, j);
        }

        @Override // com.google.protobuf.x0.e
        public final long k(long j) {
            return this.f12612a.getLong(j);
        }

        @Override // com.google.protobuf.x0.e
        public final void o(Object obj, long j, boolean z10) {
            this.f12612a.putBoolean(obj, j, z10);
        }

        @Override // com.google.protobuf.x0.e
        public final void p(byte b10, long j) {
            this.f12612a.putByte(j, b10);
        }

        @Override // com.google.protobuf.x0.e
        public final void q(Object obj, long j, byte b10) {
            this.f12612a.putByte(obj, j, b10);
        }

        @Override // com.google.protobuf.x0.e
        public final void r(Object obj, long j, double d10) {
            this.f12612a.putDouble(obj, j, d10);
        }

        @Override // com.google.protobuf.x0.e
        public final void s(Object obj, long j, float f10) {
            this.f12612a.putFloat(obj, j, f10);
        }

        @Override // com.google.protobuf.x0.e
        public final boolean w() {
            if (!super.w()) {
                return false;
            }
            try {
                Class<?> cls = this.f12612a.getClass();
                Class<?> cls2 = Long.TYPE;
                cls.getMethod("getByte", Object.class, cls2);
                cls.getMethod("putByte", Object.class, cls2, Byte.TYPE);
                cls.getMethod("getBoolean", Object.class, cls2);
                cls.getMethod("putBoolean", Object.class, cls2, Boolean.TYPE);
                cls.getMethod("getFloat", Object.class, cls2);
                cls.getMethod("putFloat", Object.class, cls2, Float.TYPE);
                cls.getMethod("getDouble", Object.class, cls2);
                cls.getMethod("putDouble", Object.class, cls2, Double.TYPE);
                return true;
            } catch (Throwable th2) {
                x0.a(th2);
                return false;
            }
        }

        @Override // com.google.protobuf.x0.e
        public final boolean x() {
            Unsafe unsafe = this.f12612a;
            if (unsafe != null) {
                try {
                    Class<?> cls = unsafe.getClass();
                    cls.getMethod("objectFieldOffset", java.lang.reflect.Field.class);
                    Class<?> cls2 = Long.TYPE;
                    cls.getMethod("getLong", Object.class, cls2);
                    if (x0.f() != null) {
                        try {
                            Class<?> cls3 = this.f12612a.getClass();
                            cls3.getMethod("getByte", cls2);
                            cls3.getMethod("putByte", cls2, Byte.TYPE);
                            cls3.getMethod("getInt", cls2);
                            cls3.getMethod("putInt", cls2, Integer.TYPE);
                            cls3.getMethod("getLong", cls2);
                            cls3.getMethod("putLong", cls2, cls2);
                            cls3.getMethod("copyMemory", cls2, cls2, cls2);
                            cls3.getMethod("copyMemory", Object.class, cls2, Object.class, cls2, cls2);
                            return true;
                        } catch (Throwable th2) {
                            x0.a(th2);
                            return false;
                        }
                    }
                } catch (Throwable th3) {
                    x0.a(th3);
                }
            }
            return false;
        }
    }

    public static abstract class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Unsafe f12612a;

        public e(Unsafe unsafe) {
            this.f12612a = unsafe;
        }

        public final int a(Class<?> cls) {
            return this.f12612a.arrayBaseOffset(cls);
        }

        public final int b(Class<?> cls) {
            return this.f12612a.arrayIndexScale(cls);
        }

        public abstract void c(long j, byte[] bArr, long j10, long j11);

        public abstract void d(byte[] bArr, long j, long j10, long j11);

        public abstract boolean e(Object obj, long j);

        public abstract byte f(long j);

        public abstract byte g(Object obj, long j);

        public abstract double h(Object obj, long j);

        public abstract float i(Object obj, long j);

        public final int j(Object obj, long j) {
            return this.f12612a.getInt(obj, j);
        }

        public abstract long k(long j);

        public final long l(Object obj, long j) {
            return this.f12612a.getLong(obj, j);
        }

        public final Object m(Object obj, long j) {
            return this.f12612a.getObject(obj, j);
        }

        public final long n(java.lang.reflect.Field field) {
            return this.f12612a.objectFieldOffset(field);
        }

        public abstract void o(Object obj, long j, boolean z10);

        public abstract void p(byte b10, long j);

        public abstract void q(Object obj, long j, byte b10);

        public abstract void r(Object obj, long j, double d10);

        public abstract void s(Object obj, long j, float f10);

        public final void t(Object obj, long j, int i10) {
            this.f12612a.putInt(obj, j, i10);
        }

        public final void u(Object obj, long j, long j10) {
            this.f12612a.putLong(obj, j, j10);
        }

        public final void v(long j, Object obj, Object obj2) {
            this.f12612a.putObject(obj, j, obj2);
        }

        public boolean w() {
            Unsafe unsafe = this.f12612a;
            if (unsafe == null) {
                return false;
            }
            try {
                Class<?> cls = unsafe.getClass();
                cls.getMethod("objectFieldOffset", java.lang.reflect.Field.class);
                cls.getMethod("arrayBaseOffset", Class.class);
                cls.getMethod("arrayIndexScale", Class.class);
                Class<?> cls2 = Long.TYPE;
                cls.getMethod("getInt", Object.class, cls2);
                cls.getMethod("putInt", Object.class, cls2, Integer.TYPE);
                cls.getMethod("getLong", Object.class, cls2);
                cls.getMethod("putLong", Object.class, cls2, cls2);
                cls.getMethod("getObject", Object.class, cls2);
                cls.getMethod("putObject", Object.class, cls2, Object.class);
                return true;
            } catch (Throwable th2) {
                x0.a(th2);
                return false;
            }
        }

        public abstract boolean x();
    }

    static {
        Unsafe unsafeL = l();
        f12604a = unsafeL;
        f12605b = com.google.protobuf.b.f12470a;
        boolean zH = h(Long.TYPE);
        boolean zH2 = h(Integer.TYPE);
        e dVar = null;
        if (unsafeL != null) {
            if (!com.google.protobuf.b.a()) {
                dVar = new d(unsafeL);
            } else if (zH) {
                dVar = new c(unsafeL);
            } else if (zH2) {
                dVar = new b(unsafeL);
            }
        }
        f12606c = dVar;
        f12607d = dVar == null ? false : dVar.x();
        f12608e = dVar == null ? false : dVar.w();
        f12609f = d(byte[].class);
        d(boolean[].class);
        e(boolean[].class);
        d(int[].class);
        e(int[].class);
        d(long[].class);
        e(long[].class);
        d(float[].class);
        e(float[].class);
        d(double[].class);
        e(double[].class);
        d(Object[].class);
        e(Object[].class);
        java.lang.reflect.Field fieldF = f();
        f12610g = (fieldF == null || dVar == null) ? -1L : dVar.n(fieldF);
        f12611h = ByteOrder.nativeOrder() == ByteOrder.BIG_ENDIAN;
    }

    public static void a(Throwable th2) {
        Logger.getLogger(x0.class.getName()).log(Level.WARNING, "platform method missing - proto runtime falling back to safer methods: " + th2);
    }

    public static long b(ByteBuffer byteBuffer) {
        return f12606c.l(byteBuffer, f12610g);
    }

    public static <T> T c(Class<T> cls) {
        try {
            return (T) f12604a.allocateInstance(cls);
        } catch (InstantiationException e10) {
            throw new IllegalStateException(e10);
        }
    }

    public static int d(Class<?> cls) {
        if (f12608e) {
            return f12606c.a(cls);
        }
        return -1;
    }

    public static void e(Class cls) {
        if (f12608e) {
            f12606c.b(cls);
        }
    }

    public static java.lang.reflect.Field f() {
        java.lang.reflect.Field declaredField;
        java.lang.reflect.Field declaredField2;
        if (com.google.protobuf.b.a()) {
            try {
                declaredField2 = Buffer.class.getDeclaredField("effectiveDirectAddress");
            } catch (Throwable unused) {
                declaredField2 = null;
            }
            if (declaredField2 != null) {
                return declaredField2;
            }
        }
        try {
            declaredField = Buffer.class.getDeclaredField("address");
        } catch (Throwable unused2) {
            declaredField = null;
        }
        if (declaredField == null || declaredField.getType() != Long.TYPE) {
            return null;
        }
        return declaredField;
    }

    public static void g(long j, byte[] bArr, long j10, long j11) {
        f12606c.c(j, bArr, j10, j11);
    }

    public static boolean h(Class<?> cls) {
        if (!com.google.protobuf.b.a()) {
            return false;
        }
        try {
            Class<?> cls2 = f12605b;
            Class<?> cls3 = Boolean.TYPE;
            cls2.getMethod("peekLong", cls, cls3);
            cls2.getMethod("pokeLong", cls, Long.TYPE, cls3);
            Class<?> cls4 = Integer.TYPE;
            cls2.getMethod("pokeInt", cls, cls4, cls3);
            cls2.getMethod("peekInt", cls, cls3);
            cls2.getMethod("pokeByte", cls, Byte.TYPE);
            cls2.getMethod("peekByte", cls);
            cls2.getMethod("pokeByteArray", cls, byte[].class, cls4, cls4);
            cls2.getMethod("peekByteArray", cls, byte[].class, cls4, cls4);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static byte i(long j, byte[] bArr) {
        return f12606c.g(bArr, f12609f + j);
    }

    public static byte j(Object obj, long j) {
        return (byte) ((f12606c.j(obj, (-4) & j) >>> ((int) (((~j) & 3) << 3))) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
    }

    public static byte k(Object obj, long j) {
        return (byte) ((f12606c.j(obj, (-4) & j) >>> ((int) ((j & 3) << 3))) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
    }

    public static Unsafe l() {
        try {
            return (Unsafe) AccessController.doPrivileged(new a());
        } catch (Throwable unused) {
            return null;
        }
    }

    public static void m(byte b10, long j) {
        f12606c.p(b10, j);
    }

    public static void n(byte[] bArr, long j, byte b10) {
        f12606c.q(bArr, f12609f + j, b10);
    }

    public static void o(Object obj, long j, byte b10) {
        long j10 = (-4) & j;
        int iJ = f12606c.j(obj, j10);
        int i10 = ((~((int) j)) & 3) << 3;
        q(obj, j10, ((255 & b10) << i10) | (iJ & (~(SnappyFramed.STREAM_IDENTIFIER_FLAG << i10))));
    }

    public static void p(Object obj, long j, byte b10) {
        long j10 = (-4) & j;
        int i10 = (((int) j) & 3) << 3;
        q(obj, j10, ((255 & b10) << i10) | (f12606c.j(obj, j10) & (~(SnappyFramed.STREAM_IDENTIFIER_FLAG << i10))));
    }

    public static void q(Object obj, long j, int i10) {
        f12606c.t(obj, j, i10);
    }

    public static void r(Object obj, long j, long j10) {
        f12606c.u(obj, j, j10);
    }

    public static void s(long j, Object obj, Object obj2) {
        f12606c.v(j, obj, obj2);
    }
}
