package androidx.mediarouter.app;

import android.app.Dialog;
import android.content.res.Configuration;
import androidx.appcompat.app.w;
import androidx.mediarouter.media.v;

/* JADX INFO: loaded from: classes.dex */
public class i extends j1.a {

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final boolean f3235l0 = false;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public w f3236m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public v f3237n0;

    public i() {
        this.f25438b0 = true;
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            dialog.setCancelable(true);
        }
    }

    @Override // j1.a, androidx.fragment.app.c
    public final void G() {
        super.G();
        w wVar = this.f3236m0;
        if (wVar == null || this.f3235l0) {
            return;
        }
        ((f) wVar).h(false);
    }

    @Override // j1.a
    public final Dialog Q() {
        if (this.f3235l0) {
            n nVar = new n(j());
            this.f3236m0 = nVar;
            nVar.h(this.f3237n0);
        } else {
            this.f3236m0 = new f(j());
        }
        return this.f3236m0;
    }

    @Override // androidx.fragment.app.c, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        this.E = true;
        w wVar = this.f3236m0;
        if (wVar != null) {
            if (this.f3235l0) {
                ((n) wVar).i();
            } else {
                ((f) wVar).p();
            }
        }
    }
}
