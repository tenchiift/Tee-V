package fa;

import com.huawei.hmf.tasks.Task;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class f extends Task {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f22799b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TResult f22800c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Exception f22801d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f22798a = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f22802e = new ArrayList();

    @Override // com.huawei.hmf.tasks.Task
    public final Exception a() {
        Exception exc;
        synchronized (this.f22798a) {
            exc = this.f22801d;
        }
        return exc;
    }

    @Override // com.huawei.hmf.tasks.Task
    public final TResult b() {
        TResult tresult;
        synchronized (this.f22798a) {
            try {
                if (this.f22801d != null) {
                    throw new RuntimeException(this.f22801d);
                }
                tresult = this.f22800c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return tresult;
    }

    @Override // com.huawei.hmf.tasks.Task
    public final boolean c() {
        boolean z10;
        synchronized (this.f22798a) {
            z10 = this.f22799b;
        }
        return z10;
    }

    @Override // com.huawei.hmf.tasks.Task
    public final boolean d() {
        boolean z10;
        synchronized (this.f22798a) {
            try {
                z10 = this.f22799b && this.f22801d == null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }

    public final void e(ea.a aVar) {
        boolean zC;
        synchronized (this.f22798a) {
            try {
                zC = c();
                if (!zC) {
                    this.f22802e.add(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (zC) {
            aVar.a(this);
        }
    }

    public final void f() {
        synchronized (this.f22798a) {
            ArrayList arrayList = this.f22802e;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                try {
                    ((ea.a) obj).a(this);
                } catch (RuntimeException e10) {
                    throw e10;
                } catch (Exception e11) {
                    throw new RuntimeException(e11);
                }
            }
            this.f22802e = null;
        }
    }
}
