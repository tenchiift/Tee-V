package j8;

import android.content.Context;
import cc.k;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.concurrent.CancellationException;
import zc.i;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25619a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25620b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25621c;

    public /* synthetic */ b(int i10, Object obj, Object obj2) {
        this.f25619a = i10;
        this.f25620b = obj;
        this.f25621c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f25619a) {
            case 0:
                Context context = (Context) this.f25620b;
                TaskCompletionSource taskCompletionSource = (TaskCompletionSource) this.f25621c;
                try {
                    a.c(context);
                    taskCompletionSource.setResult(null);
                } catch (Exception e10) {
                    taskCompletionSource.setException(e10);
                    return;
                }
                break;
            default:
                i iVar = (i) this.f25620b;
                try {
                    iVar.resumeWith(((t9.a) this.f25621c).get());
                    break;
                } catch (Throwable th2) {
                    Throwable cause = th2.getCause();
                    if (cause == null) {
                        cause = th2;
                    }
                    if (th2 instanceof CancellationException) {
                        iVar.m(cause);
                        return;
                    }
                    iVar.resumeWith(new k.a(cause));
                }
                break;
        }
    }
}
