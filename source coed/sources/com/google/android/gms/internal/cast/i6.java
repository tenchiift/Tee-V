package com.google.android.gms.internal.cast;

import j$.util.concurrent.ConcurrentHashMap;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class i6 extends n5 {
    private static final Map<Object, i6<?, ?>> zzb = new ConcurrentHashMap();
    protected g8 zzc = g8.f11007d;
    protected int zzd = -1;

    public static <T extends i6> void d(Class<T> cls, T t10) {
        zzb.put(cls, t10);
    }

    public static <T extends i6> T g(Class<T> cls) {
        Map<Object, i6<?, ?>> map = zzb;
        i6<?, ?> i6Var = map.get(cls);
        if (i6Var == null) {
            try {
                Class.forName(cls.getName(), true, cls.getClassLoader());
                i6Var = map.get(cls);
            } catch (ClassNotFoundException e10) {
                throw new IllegalStateException("Class initialization cannot fail.", e10);
            }
        }
        if (i6Var != null) {
            return i6Var;
        }
        i6<?, ?> i6Var2 = (i6) ((i6) p8.e(cls)).e(6, null);
        if (i6Var2 == null) {
            throw new IllegalStateException();
        }
        map.put(cls, i6Var2);
        return i6Var2;
    }

    public static Object h(Method method, i6 i6Var, Object... objArr) {
        try {
            return method.invoke(i6Var, objArr);
        } catch (IllegalAccessException e10) {
            throw new RuntimeException("Couldn't use Java reflection to implement protocol message reflection.", e10);
        } catch (InvocationTargetException e11) {
            Throwable cause = e11.getCause();
            if (cause instanceof RuntimeException) {
                throw ((RuntimeException) cause);
            }
            if (cause instanceof Error) {
                throw ((Error) cause);
            }
            throw new RuntimeException("Unexpected exception thrown by generated accessor method.", cause);
        }
    }

    @Override // com.google.android.gms.internal.cast.j7
    public final /* synthetic */ i7 a() {
        return (i6) e(6, null);
    }

    @Override // com.google.android.gms.internal.cast.n5
    public final int b() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.cast.n5
    public final void c(int i10) {
        this.zzd = i10;
    }

    public abstract Object e(int i10, i6 i6Var);

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            return q7.f11139c.a(getClass()).f(this, (i6) obj);
        }
        return false;
    }

    public final <MessageType extends i6<MessageType, BuilderType>, BuilderType extends g6<MessageType, BuilderType>> BuilderType f() {
        return (BuilderType) e(5, null);
    }

    public final int hashCode() {
        int i10 = this.zza;
        if (i10 != 0) {
            return i10;
        }
        int iE = q7.f11139c.a(getClass()).e(this);
        this.zza = iE;
        return iE;
    }

    @Override // com.google.android.gms.internal.cast.i7
    public final int m() {
        int i10 = this.zzd;
        if (i10 != -1) {
            return i10;
        }
        int iD = q7.f11139c.a(getClass()).d(this);
        this.zzd = iD;
        return iD;
    }

    @Override // com.google.android.gms.internal.cast.i7
    public final /* synthetic */ g6 n() {
        g6 g6Var = (g6) e(5, null);
        g6Var.c(this);
        return g6Var;
    }

    public final String toString() {
        String string = super.toString();
        StringBuilder sb2 = new StringBuilder();
        sb2.append("# ");
        sb2.append(string);
        k7.c(this, sb2, 0);
        return sb2.toString();
    }
}
