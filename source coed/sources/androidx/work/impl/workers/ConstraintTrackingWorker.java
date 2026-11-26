package androidx.work.impl.workers;

import android.content.Context;
import android.text.TextUtils;
import androidx.work.ListenableWorker;
import androidx.work.WorkerParameters;
import java.util.Collections;
import java.util.List;
import k2.k;
import l2.j;
import o7.d0;
import p2.c;
import p2.d;
import t2.p;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public class ConstraintTrackingWorker extends ListenableWorker implements c {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f4319f = k.e("ConstraintTrkngWrkr");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WorkerParameters f4320a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f4321b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile boolean f4322c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final v2.c<ListenableWorker.a> f4323d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ListenableWorker f4324e;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ConstraintTrackingWorker constraintTrackingWorker = ConstraintTrackingWorker.this;
            String strC = constraintTrackingWorker.getInputData().c("androidx.work.impl.workers.ConstraintTrackingWorker.ARGUMENT_CLASS_NAME");
            if (TextUtils.isEmpty(strC)) {
                k.c().b(ConstraintTrackingWorker.f4319f, "No worker to delegate to.", new Throwable[0]);
                constraintTrackingWorker.f4323d.i(new ListenableWorker.a.C0042a());
                return;
            }
            ListenableWorker listenableWorkerA = constraintTrackingWorker.getWorkerFactory().a(constraintTrackingWorker.getApplicationContext(), strC, constraintTrackingWorker.f4320a);
            constraintTrackingWorker.f4324e = listenableWorkerA;
            if (listenableWorkerA == null) {
                k kVarC = k.c();
                String str = ConstraintTrackingWorker.f4319f;
                kVarC.a(new Throwable[0]);
                constraintTrackingWorker.f4323d.i(new ListenableWorker.a.C0042a());
                return;
            }
            p pVarH = ((z) j.c(constraintTrackingWorker.getApplicationContext()).f27098c.n()).h(constraintTrackingWorker.getId().toString());
            if (pVarH == null) {
                constraintTrackingWorker.f4323d.i(new ListenableWorker.a.C0042a());
                return;
            }
            d dVar = new d(constraintTrackingWorker.getApplicationContext(), constraintTrackingWorker.getTaskExecutor(), constraintTrackingWorker);
            dVar.c(Collections.singletonList(pVarH));
            if (!dVar.a(constraintTrackingWorker.getId().toString())) {
                k kVarC2 = k.c();
                String str2 = ConstraintTrackingWorker.f4319f;
                kVarC2.a(new Throwable[0]);
                constraintTrackingWorker.f4323d.i(new ListenableWorker.a.b());
                return;
            }
            k kVarC3 = k.c();
            String str3 = ConstraintTrackingWorker.f4319f;
            kVarC3.a(new Throwable[0]);
            try {
                t9.a<ListenableWorker.a> aVarStartWork = constraintTrackingWorker.f4324e.startWork();
                aVarStartWork.a(new d0(constraintTrackingWorker, aVarStartWork), constraintTrackingWorker.getBackgroundExecutor());
            } catch (Throwable th2) {
                k kVarC4 = k.c();
                String str4 = ConstraintTrackingWorker.f4319f;
                kVarC4.a(th2);
                synchronized (constraintTrackingWorker.f4321b) {
                    try {
                        if (constraintTrackingWorker.f4322c) {
                            k.c().a(new Throwable[0]);
                            constraintTrackingWorker.f4323d.i(new ListenableWorker.a.b());
                        } else {
                            constraintTrackingWorker.f4323d.i(new ListenableWorker.a.C0042a());
                        }
                    } catch (Throwable th3) {
                        throw th3;
                    }
                }
            }
        }
    }

    public ConstraintTrackingWorker(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
        this.f4320a = workerParameters;
        this.f4321b = new Object();
        this.f4322c = false;
        this.f4323d = new v2.c();
    }

    @Override // p2.c
    public final void b(List<String> list) {
        k kVarC = k.c();
        String.format("Constraints changed for %s", list);
        kVarC.a(new Throwable[0]);
        synchronized (this.f4321b) {
            this.f4322c = true;
        }
    }

    @Override // p2.c
    public final void e(List<String> list) {
    }

    @Override // androidx.work.ListenableWorker
    public final w2.a getTaskExecutor() {
        return j.c(getApplicationContext()).f27099d;
    }

    @Override // androidx.work.ListenableWorker
    public final boolean isRunInForeground() {
        ListenableWorker listenableWorker = this.f4324e;
        return listenableWorker != null && listenableWorker.isRunInForeground();
    }

    @Override // androidx.work.ListenableWorker
    public final void onStopped() {
        super.onStopped();
        ListenableWorker listenableWorker = this.f4324e;
        if (listenableWorker == null || listenableWorker.isStopped()) {
            return;
        }
        this.f4324e.stop();
    }

    @Override // androidx.work.ListenableWorker
    public final t9.a<ListenableWorker.a> startWork() {
        getBackgroundExecutor().execute(new a());
        return this.f4323d;
    }
}
