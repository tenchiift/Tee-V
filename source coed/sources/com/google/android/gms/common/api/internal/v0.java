package com.google.android.gms.common.api.internal;

import android.os.DeadObjectException;
import android.os.RemoteException;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class v0 extends g0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r0 f10790b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TaskCompletionSource<ResultT> f10791c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ah.s0 f10792d;

    public v0(int i10, r0 r0Var, TaskCompletionSource taskCompletionSource, ah.s0 s0Var) {
        super(i10);
        this.f10791c = taskCompletionSource;
        this.f10790b = r0Var;
        this.f10792d = s0Var;
        if (i10 == 2 && r0Var.f10761b) {
            throw new IllegalArgumentException("Best-effort write calls cannot pass methods that should auto-resolve missing features.");
        }
    }

    @Override // com.google.android.gms.common.api.internal.x0
    public final void a(Status status) {
        this.f10792d.getClass();
        this.f10791c.trySetException(status.f10665d != null ? new r7.g(status) : new r7.b(status));
    }

    @Override // com.google.android.gms.common.api.internal.x0
    public final void b(Exception exc) {
        this.f10791c.trySetException(exc);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // com.google.android.gms.common.api.internal.x0
    public final void c(a0<?> a0Var) throws DeadObjectException {
        TaskCompletionSource<ResultT> taskCompletionSource = this.f10791c;
        try {
            r0 r0Var = this.f10790b;
            r0Var.f10785d.f10763a.accept(a0Var.f10681b, taskCompletionSource);
        } catch (DeadObjectException e10) {
            throw e10;
        } catch (RemoteException e11) {
            a(x0.e(e11));
        } catch (RuntimeException e12) {
            taskCompletionSource.trySetException(e12);
        }
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // com.google.android.gms.common.api.internal.x0
    public final void d(q qVar, boolean z10) {
        Map<TaskCompletionSource<?>, Boolean> map = qVar.f10776b;
        Boolean boolValueOf = Boolean.valueOf(z10);
        TaskCompletionSource<ResultT> taskCompletionSource = this.f10791c;
        map.put((TaskCompletionSource<?>) taskCompletionSource, boolValueOf);
        taskCompletionSource.getTask().addOnCompleteListener(new p(qVar, taskCompletionSource));
    }

    @Override // com.google.android.gms.common.api.internal.g0
    public final boolean f(a0<?> a0Var) {
        return this.f10790b.f10761b;
    }

    @Override // com.google.android.gms.common.api.internal.g0
    public final Feature[] g(a0<?> a0Var) {
        return this.f10790b.f10760a;
    }
}
