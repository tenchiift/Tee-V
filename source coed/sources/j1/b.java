package j1;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class b implements androidx.lifecycle.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ androidx.fragment.app.c f25454a;

    public b(androidx.fragment.app.c cVar) {
        this.f25454a = cVar;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(androidx.lifecycle.r rVar, androidx.lifecycle.k.a aVar) {
        View view;
        if (aVar != androidx.lifecycle.k.a.ON_STOP || (view = this.f25454a.G) == null) {
            return;
        }
        view.cancelPendingInputEvents();
    }
}
