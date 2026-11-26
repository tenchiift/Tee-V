package sh;

import android.app.Activity;
import android.os.Handler;
import java.lang.ref.WeakReference;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class z3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f33385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p3 f33386b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0 f33387c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f33388d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0 f33389e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ pc.l f33390f;

    public z3(WeakReference weakReference, p3 p3Var, kotlin.jvm.internal.a0 a0Var, Object obj, kotlin.jvm.internal.a0 a0Var2, pc.l lVar) {
        this.f33385a = weakReference;
        this.f33386b = p3Var;
        this.f33387c = a0Var;
        this.f33388d = obj;
        this.f33389e = a0Var2;
        this.f33390f = lVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        pc.l lVar;
        Activity activity;
        kotlin.jvm.internal.a0 a0Var = this.f33389e;
        Object obj = this.f33388d;
        p3 p3Var = this.f33386b;
        try {
            WeakReference weakReference = this.f33385a;
            if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                return;
            }
            cc.j<? extends ng.c, ng.e> jVar = (cc.j) this.f33387c.f27018a;
            p3Var.f33098n = jVar;
            p3Var.f33101q.h((ng.c) jVar.f5588a, (ng.e) jVar.f5589b, obj, (List) a0Var.f27018a);
            if (obj == null || (lVar = this.f33390f) == null || !((List) a0Var.f27018a).contains(obj)) {
                return;
            }
            cc.n nVar = ag.g0.f588c;
            Activity activity2 = p3Var.f33086a;
            Integer num = -1;
            long jLongValue = num.longValue();
            a4 a4Var = new a4(activity2 != null ? new WeakReference(activity2) : null, lVar, obj);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(a4Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(a4Var, jLongValue);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
