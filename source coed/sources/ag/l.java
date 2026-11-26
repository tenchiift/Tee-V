package ag;

import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes.dex */
public final class l implements OnCompleteListener, j7.h, kd.s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f607a;

    public l(int i10) {
        ReentrantLock[] reentrantLockArr = new ReentrantLock[i10];
        for (int i11 = 0; i11 < i10; i11++) {
            reentrantLockArr[i11] = new ReentrantLock();
        }
        this.f607a = reentrantLockArr;
    }

    public /* synthetic */ l(Object obj) {
        this.f607a = obj;
    }

    public l(qd.d dVar, Iterable iterable, a1.s sVar) {
        this.f607a = a1.h.h(iterable, new pd.h(dVar, sVar), new pd.i(dVar, sVar));
    }

    public ReentrantLock a(Object obj) {
        int iHashCode = obj.hashCode() & NetworkUtil.UNAVAILABLE;
        ReentrantLock[] reentrantLockArr = (ReentrantLock[]) this.f607a;
        return reentrantLockArr[iHashCode % reentrantLockArr.length];
    }

    public boolean b(pc.a aVar) {
        return ((kd.s) this.f607a).execute(new qd.b(aVar));
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void c(j7.f fVar) {
    }

    @Override // kd.s
    public boolean execute(Runnable runnable) {
        return ((kd.s) this.f607a).execute(runnable);
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void f(j7.f fVar, int i10) {
    }

    @Override // j7.h
    public /* synthetic */ void g(j7.f fVar, int i10) {
        ((ExpandedControllerActivity) this.f607a).finish();
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void h(j7.f fVar, String str) {
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void i(j7.f fVar, int i10) {
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void j(j7.f fVar, boolean z10) {
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void k(j7.f fVar) {
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void m(j7.f fVar, int i10) {
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void o(j7.f fVar, String str) {
    }

    @Override // com.google.android.gms.tasks.OnCompleteListener
    public void onComplete(Task task) {
        j7.c.l(((j7.d0) this.f607a).f25592a, "joinApplication", task);
    }

    @Override // kd.s
    public void terminate() {
        ((kd.s) this.f607a).terminate();
    }
}
