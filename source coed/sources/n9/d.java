package n9;

import com.google.android.material.snackbar.BaseTransientBottomBar;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ BaseTransientBottomBar f28955a;

    public d(BaseTransientBottomBar baseTransientBottomBar) {
        this.f28955a = baseTransientBottomBar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f28955a.d();
    }
}
