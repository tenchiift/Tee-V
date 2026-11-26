package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public class g6 implements Cloneable, j7 {

    /* JADX INFO: Incorrect field signature: TMessageType; */
    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i6 f11004a;

    /* JADX INFO: Incorrect field signature: TMessageType; */
    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public i6 f11005b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f11006c = false;

    /* JADX WARN: Incorrect types in method signature: (TMessageType;)V */
    public g6(i6 i6Var) {
        this.f11004a = i6Var;
        this.f11005b = (i6) i6Var.e(4, null);
    }

    /* JADX WARN: Incorrect types in method signature: (TMessageType;TMessageType;)V */
    public static final void b(i6 i6Var, i6 i6Var2) {
        q7.f11139c.a(i6Var.getClass()).g(i6Var, i6Var2);
    }

    @Override // com.google.android.gms.internal.cast.j7
    public final /* synthetic */ i7 a() {
        throw null;
    }

    public final void c(i6 i6Var) {
        if (this.f11006c) {
            f();
            this.f11006c = false;
        }
        b(this.f11005b, i6Var);
    }

    public final Object clone() throws CloneNotSupportedException {
        g6 g6Var = (g6) this.f11004a.e(5, null);
        g6Var.c(e());
        return g6Var;
    }

    /* JADX WARN: Incorrect return type in method signature: ()TMessageType; */
    public final i6 d() {
        i6 i6VarE = e();
        boolean z10 = true;
        byte bByteValue = ((Byte) i6VarE.e(1, null)).byteValue();
        if (bByteValue != 1) {
            if (bByteValue == 0) {
                z10 = false;
            } else {
                boolean zA = q7.f11139c.a(i6VarE.getClass()).a(i6VarE);
                i6VarE.e(2, true == zA ? i6VarE : null);
                z10 = zA;
            }
        }
        if (z10) {
            return i6VarE;
        }
        throw new e8("Message was missing required fields.  (Lite runtime could not determine which fields were missing).");
    }

    /* JADX WARN: Incorrect return type in method signature: ()TMessageType; */
    public final i6 e() {
        if (this.f11006c) {
            return this.f11005b;
        }
        i6 i6Var = this.f11005b;
        q7.f11139c.a(i6Var.getClass()).b(i6Var);
        this.f11006c = true;
        return this.f11005b;
    }

    public final void f() {
        i6 i6Var = (i6) this.f11005b.e(4, null);
        b(i6Var, this.f11005b);
        this.f11005b = i6Var;
    }
}
