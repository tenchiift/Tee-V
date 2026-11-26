package com.google.android.gms.internal.cast;

import java.lang.reflect.Field;
import java.nio.Buffer;
import java.nio.ByteOrder;
import java.security.AccessController;
import java.util.logging.Level;
import java.util.logging.Logger;
import org.iq80.snappy.SnappyFramed;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class p8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Unsafe f11109a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Class<?> f11110b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final o8 f11111c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f11112d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f11113e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long f11114f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final boolean f11115g;

    static {
        Unsafe unsafe;
        char c10;
        Unsafe unsafe2;
        boolean z10;
        o8 o8Var;
        Unsafe unsafeF = f();
        f11109a = unsafeF;
        f11110b = p5.a();
        Class<?> cls = Long.TYPE;
        boolean zK = k(cls);
        Class<?> cls2 = Integer.TYPE;
        boolean zK2 = k(cls2);
        o8 m8Var = null;
        if (unsafeF != null) {
            if (zK) {
                m8Var = new n8(unsafeF);
            } else if (zK2) {
                m8Var = new m8(unsafeF);
            }
        }
        f11111c = m8Var;
        boolean z11 = false;
        if (m8Var != null && (unsafe = m8Var.f11098a) != null) {
            try {
                Class<?> cls3 = unsafe.getClass();
                cls3.getMethod("objectFieldOffset", Field.class);
                cls3.getMethod("getLong", Object.class, cls);
                if (b() != null) {
                    z11 = true;
                }
            } catch (Throwable th2) {
                c10 = 0;
                Logger.getLogger(p8.class.getName()).logp(Level.WARNING, "com.google.protobuf.UnsafeUtil", "logMissingMethod", "platform method missing - proto runtime falling back to safer methods: ".concat(th2.toString()));
                z11 = false;
            }
        }
        c10 = 0;
        f11112d = z11;
        o8 o8Var2 = f11111c;
        if (o8Var2 == null || (unsafe2 = o8Var2.f11098a) == null) {
            z10 = false;
        } else {
            try {
                Class<?> cls4 = unsafe2.getClass();
                Class<?>[] clsArr = new Class[1];
                clsArr[c10] = Field.class;
                cls4.getMethod("objectFieldOffset", clsArr);
                Class<?>[] clsArr2 = new Class[1];
                clsArr2[c10] = Class.class;
                cls4.getMethod("arrayBaseOffset", clsArr2);
                Class<?>[] clsArr3 = new Class[1];
                clsArr3[c10] = Class.class;
                cls4.getMethod("arrayIndexScale", clsArr3);
                Class<?>[] clsArr4 = new Class[2];
                clsArr4[c10] = Object.class;
                clsArr4[1] = cls;
                cls4.getMethod("getInt", clsArr4);
                Class<?>[] clsArr5 = new Class[3];
                clsArr5[c10] = Object.class;
                clsArr5[1] = cls;
                clsArr5[2] = cls2;
                cls4.getMethod("putInt", clsArr5);
                Class<?>[] clsArr6 = new Class[2];
                clsArr6[c10] = Object.class;
                clsArr6[1] = cls;
                cls4.getMethod("getLong", clsArr6);
                Class<?>[] clsArr7 = new Class[3];
                clsArr7[c10] = Object.class;
                clsArr7[1] = cls;
                clsArr7[2] = cls;
                cls4.getMethod("putLong", clsArr7);
                Class<?>[] clsArr8 = new Class[2];
                clsArr8[c10] = Object.class;
                clsArr8[1] = cls;
                cls4.getMethod("getObject", clsArr8);
                Class<?>[] clsArr9 = new Class[3];
                clsArr9[c10] = Object.class;
                clsArr9[1] = cls;
                clsArr9[2] = Object.class;
                cls4.getMethod("putObject", clsArr9);
                z10 = true;
            } catch (Throwable th3) {
                Logger.getLogger(p8.class.getName()).logp(Level.WARNING, "com.google.protobuf.UnsafeUtil", "logMissingMethod", "platform method missing - proto runtime falling back to safer methods: ".concat(th3.toString()));
                z10 = false;
            }
        }
        f11113e = z10;
        f11114f = l(byte[].class);
        l(boolean[].class);
        a(boolean[].class);
        l(int[].class);
        a(int[].class);
        l(long[].class);
        a(long[].class);
        l(float[].class);
        a(float[].class);
        l(double[].class);
        a(double[].class);
        l(Object[].class);
        a(Object[].class);
        Field fieldB = b();
        if (fieldB != null && (o8Var = f11111c) != null) {
            o8Var.l(fieldB);
        }
        f11115g = ByteOrder.nativeOrder() == ByteOrder.BIG_ENDIAN;
    }

    public static void a(Class cls) {
        if (f11113e) {
            f11111c.i(cls);
        }
    }

    public static Field b() {
        Field declaredField;
        Field declaredField2;
        int i10 = p5.f11106a;
        try {
            declaredField = Buffer.class.getDeclaredField("effectiveDirectAddress");
        } catch (Throwable unused) {
            declaredField = null;
        }
        if (declaredField != null) {
            return declaredField;
        }
        try {
            declaredField2 = Buffer.class.getDeclaredField("address");
        } catch (Throwable unused2) {
            declaredField2 = null;
        }
        if (declaredField2 == null || declaredField2.getType() != Long.TYPE) {
            return null;
        }
        return declaredField2;
    }

    public static void c(Object obj, long j, byte b10) {
        long j10 = (-4) & j;
        o8 o8Var = f11111c;
        int iJ = o8Var.j(obj, j10);
        int i10 = ((~((int) j)) & 3) << 3;
        o8Var.n(obj, j10, ((255 & b10) << i10) | (iJ & (~(SnappyFramed.STREAM_IDENTIFIER_FLAG << i10))));
    }

    public static void d(Object obj, long j, byte b10) {
        long j10 = (-4) & j;
        o8 o8Var = f11111c;
        int i10 = (((int) j) & 3) << 3;
        o8Var.n(obj, j10, ((255 & b10) << i10) | (o8Var.j(obj, j10) & (~(SnappyFramed.STREAM_IDENTIFIER_FLAG << i10))));
    }

    public static <T> T e(Class<T> cls) {
        try {
            return (T) f11109a.allocateInstance(cls);
        } catch (InstantiationException e10) {
            throw new IllegalStateException(e10);
        }
    }

    public static Unsafe f() {
        try {
            return (Unsafe) AccessController.doPrivileged(new l8());
        } catch (Throwable unused) {
            return null;
        }
    }

    public static void g(Object obj, long j, int i10) {
        f11111c.n(obj, j, i10);
    }

    public static void h(long j, Object obj, Object obj2) {
        f11111c.p(j, obj, obj2);
    }

    public static /* synthetic */ boolean i(Object obj, long j) {
        return ((byte) ((f11111c.j(obj, (-4) & j) >>> ((int) (((~j) & 3) << 3))) & SnappyFramed.STREAM_IDENTIFIER_FLAG)) != 0;
    }

    public static /* synthetic */ boolean j(Object obj, long j) {
        return ((byte) ((f11111c.j(obj, (-4) & j) >>> ((int) ((j & 3) << 3))) & SnappyFramed.STREAM_IDENTIFIER_FLAG)) != 0;
    }

    public static boolean k(Class<?> cls) {
        int i10 = p5.f11106a;
        try {
            Class<?> cls2 = f11110b;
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

    public static int l(Class<?> cls) {
        if (f11113e) {
            return f11111c.h(cls);
        }
        return -1;
    }
}
