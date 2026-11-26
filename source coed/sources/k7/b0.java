package k7;

import android.util.Log;
import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements o7.o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d0 f26329a;

    public b0(d0 d0Var) {
        this.f26329a = d0Var;
    }

    @Override // o7.o
    public final void a(long j) {
        try {
            this.f26329a.f(new c0(new Status(2103, null)));
        } catch (IllegalStateException e10) {
            Log.e("RemoteMediaClient", "Result already set when calling onRequestReplaced", e10);
        }
    }

    @Override // o7.o
    public final void e(Object obj, long j, int i10) {
        if (true != (obj instanceof o7.m)) {
            obj = null;
        }
        try {
            d0 d0Var = this.f26329a;
            Status status = new Status(i10, null);
            if (obj != null) {
            }
            if (obj != null) {
            }
            d0Var.f(new e0(status));
        } catch (IllegalStateException e10) {
            Log.e("RemoteMediaClient", "Result already set when calling onRequestCompleted", e10);
        }
    }
}
