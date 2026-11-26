package o7;

import android.os.Bundle;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public final class y extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TaskCompletionSource f29731a;

    public y(TaskCompletionSource taskCompletionSource) {
        this.f29731a = taskCompletionSource;
    }

    @Override // o7.d
    public final void W0(Bundle bundle) {
        this.f29731a.setResult(bundle);
    }
}
