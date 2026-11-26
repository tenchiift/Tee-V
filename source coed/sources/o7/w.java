package o7;

import android.os.Bundle;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public final class w extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TaskCompletionSource f29729a;

    public w(TaskCompletionSource taskCompletionSource) {
        this.f29729a = taskCompletionSource;
    }

    @Override // o7.d
    public final void W0(Bundle bundle) {
        this.f29729a.setResult(bundle);
    }
}
