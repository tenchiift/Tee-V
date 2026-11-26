package com.google.android.gms.internal.cast;

import java.lang.reflect.Field;
import java.security.AccessController;
import java.security.PrivilegedActionException;
import java.security.PrivilegedExceptionAction;
import javax.annotation.CheckForNull;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class i5 extends x4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Unsafe f11022a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final long f11023b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final long f11024c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final long f11025d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final long f11026e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long f11027f;

    public class a implements PrivilegedExceptionAction<Unsafe> {
        public static final Unsafe a() throws Exception {
            for (Field field : Unsafe.class.getDeclaredFields()) {
                field.setAccessible(true);
                Object obj = field.get(null);
                if (Unsafe.class.isInstance(obj)) {
                    return (Unsafe) Unsafe.class.cast(obj);
                }
            }
            throw new NoSuchFieldError("the Unsafe");
        }

        @Override // java.security.PrivilegedExceptionAction
        public final /* bridge */ /* synthetic */ Unsafe run() throws Exception {
            return a();
        }
    }

    static {
        Unsafe unsafe;
        try {
            try {
                unsafe = Unsafe.getUnsafe();
            } catch (PrivilegedActionException e10) {
                throw new RuntimeException("Could not initialize intrinsics", e10.getCause());
            }
        } catch (SecurityException unused) {
            unsafe = (Unsafe) AccessController.doPrivileged(new a());
        }
        try {
            f11024c = unsafe.objectFieldOffset(k5.class.getDeclaredField("c"));
            f11023b = unsafe.objectFieldOffset(k5.class.getDeclaredField("b"));
            f11025d = unsafe.objectFieldOffset(k5.class.getDeclaredField("a"));
            f11026e = unsafe.objectFieldOffset(j5.class.getDeclaredField("a"));
            f11027f = unsafe.objectFieldOffset(j5.class.getDeclaredField("b"));
            f11022a = unsafe;
        } catch (Exception e11) {
            Object obj = n0.f11088a;
            if (!(e11 instanceof RuntimeException)) {
                throw new RuntimeException(e11);
            }
            throw ((RuntimeException) e11);
        }
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final void a(j5 j5Var, @CheckForNull j5 j5Var2) {
        f11022a.putObject(j5Var, f11027f, j5Var2);
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final void b(j5 j5Var, Thread thread) {
        f11022a.putObject(j5Var, f11026e, thread);
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean c(k5<?> k5Var, @CheckForNull a5 a5Var, a5 a5Var2) {
        return g5.a(f11022a, k5Var, f11023b, a5Var, a5Var2);
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean d(k5<?> k5Var, @CheckForNull Object obj, Object obj2) {
        return h5.a(f11022a, k5Var, f11025d, obj, obj2);
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean e(k5<?> k5Var, @CheckForNull j5 j5Var, @CheckForNull j5 j5Var2) {
        return f5.a(f11022a, k5Var, f11024c, j5Var, j5Var2);
    }
}
