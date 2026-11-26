package com.google.android.gms.internal.cast;

import java.lang.reflect.Field;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public abstract class o8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Unsafe f11098a;

    public o8(Unsafe unsafe) {
        this.f11098a = unsafe;
    }

    public abstract double a(Object obj, long j);

    public abstract float b(Object obj, long j);

    public abstract void c(Object obj, long j, boolean z10);

    public abstract void d(Object obj, long j, byte b10);

    public abstract void e(Object obj, long j, double d10);

    public abstract void f(Object obj, long j, float f10);

    public abstract boolean g(Object obj, long j);

    public final int h(Class<?> cls) {
        return this.f11098a.arrayBaseOffset(cls);
    }

    public final int i(Class<?> cls) {
        return this.f11098a.arrayIndexScale(cls);
    }

    public final int j(Object obj, long j) {
        return this.f11098a.getInt(obj, j);
    }

    public final long k(Object obj, long j) {
        return this.f11098a.getLong(obj, j);
    }

    public final void l(Field field) {
        this.f11098a.objectFieldOffset(field);
    }

    public final Object m(Object obj, long j) {
        return this.f11098a.getObject(obj, j);
    }

    public final void n(Object obj, long j, int i10) {
        this.f11098a.putInt(obj, j, i10);
    }

    public final void o(Object obj, long j, long j10) {
        this.f11098a.putLong(obj, j, j10);
    }

    public final void p(long j, Object obj, Object obj2) {
        this.f11098a.putObject(obj, j, obj2);
    }
}
