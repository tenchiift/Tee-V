package com.google.android.gms.internal.cast;

import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class d6 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f10976c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v7 f10977a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f10978b;

    static {
        new d6(0);
    }

    public d6() {
        this.f10977a = new v7(16);
    }

    public d6(int i10) {
        v7 v7Var = new v7(0);
        this.f10977a = v7Var;
        if (!this.f10978b) {
            v7Var.a();
            this.f10978b = true;
        }
        if (this.f10978b) {
            return;
        }
        v7Var.a();
        this.f10978b = true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:25:0x0041 A[RETURN] */
    /* JADX WARN: Incorrect types in method signature: (TT;Ljava/lang/Object;)V */
    public static final void b(c6 c6Var, Object obj) {
        boolean z10;
        c6Var.a0();
        Charset charset = p6.f11107a;
        obj.getClass();
        s8[] s8VarArr = s8.f11175b;
        t8 t8Var = t8.INT;
        switch (r0.f11176a) {
            case INT:
                z10 = obj instanceof Integer;
                if (z10) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case LONG:
                z10 = obj instanceof Long;
                if (z10) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case FLOAT:
                z10 = obj instanceof Float;
                if (z10) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case DOUBLE:
                z10 = obj instanceof Double;
                if (z10) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case BOOLEAN:
                z10 = obj instanceof Boolean;
                if (z10) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case STRING:
                z10 = obj instanceof String;
                if (z10) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case BYTE_STRING:
                if ((obj instanceof u5) || (obj instanceof byte[])) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case ENUM:
                if ((obj instanceof Integer) || (obj instanceof c2)) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            case MESSAGE:
                if (obj instanceof i7) {
                    return;
                }
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
            default:
                throw new IllegalArgumentException(String.format("Wrong object type used with protocol message reflection.\nField number: %d, field java type: %s, value type: %s\n", Integer.valueOf(c6Var.b0()), c6Var.a0().f11176a, obj.getClass().getName()));
        }
    }

    /* JADX WARN: Incorrect types in method signature: (TT;Ljava/lang/Object;)V */
    public final void a(c6 c6Var, Object obj) {
        if (!c6Var.zzc()) {
            b(c6Var, obj);
        } else {
            if (!(obj instanceof List)) {
                throw new IllegalArgumentException("Wrong object type used with protocol message reflection.");
            }
            ArrayList arrayList = new ArrayList();
            arrayList.addAll((List) obj);
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                b(c6Var, arrayList.get(i10));
            }
            obj = arrayList;
        }
        this.f10977a.put(c6Var, obj);
    }

    public final Object clone() throws CloneNotSupportedException {
        v7 v7Var;
        d6 d6Var = new d6();
        int i10 = 0;
        while (true) {
            v7Var = this.f10977a;
            if (i10 >= v7Var.f10923b.size()) {
                break;
            }
            y7 y7Var = v7Var.f10923b.get(i10);
            d6Var.a((c6) y7Var.getKey(), y7Var.getValue());
            i10++;
        }
        for (Map.Entry entry : v7Var.f10924c.isEmpty() ? q1.f11124e : v7Var.f10924c.entrySet()) {
            d6Var.a((c6) entry.getKey(), entry.getValue());
        }
        return d6Var;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof d6) {
            return this.f10977a.equals(((d6) obj).f10977a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f10977a.hashCode();
    }
}
