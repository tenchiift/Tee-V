package l2;

import android.annotation.SuppressLint;
import androidx.work.ListenableWorker;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ v2.c f27108a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f27109b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ m f27110c;

    public l(m mVar, v2.c cVar, String str) {
        this.f27110c = mVar;
        this.f27108a = cVar;
        this.f27109b = str;
    }

    @Override // java.lang.Runnable
    @SuppressLint({"SyntheticAccessor"})
    public final void run() {
        String str = this.f27109b;
        m mVar = this.f27110c;
        try {
            try {
                ListenableWorker.a aVar = (ListenableWorker.a) this.f27108a.get();
                if (aVar == null) {
                    k2.k.c().b(m.f27111t, mVar.f27116e.f34068c + " returned a null result. Treating it as a failure.", new Throwable[0]);
                } else {
                    k2.k kVarC = k2.k.c();
                    String str2 = m.f27111t;
                    String.format("%s returned a %s result.", mVar.f27116e.f34068c, aVar);
                    kVarC.a(new Throwable[0]);
                    mVar.f27119h = aVar;
                }
                mVar.c();
            } catch (InterruptedException e10) {
                e = e10;
                k2.k.c().b(m.f27111t, str + " failed because it threw an exception/error", e);
                mVar.c();
            } catch (CancellationException e11) {
                k2.k.c().d(m.f27111t, str + " was cancelled", e11);
                mVar.c();
            } catch (ExecutionException e12) {
                e = e12;
                k2.k.c().b(m.f27111t, str + " failed because it threw an exception/error", e);
                mVar.c();
            }
        } catch (Throwable th2) {
            mVar.c();
            throw th2;
        }
    }
}
