package androidx.mediarouter.app;

import android.app.Dialog;
import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import androidx.appcompat.app.w;
import androidx.mediarouter.media.v;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class b extends j1.a {

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final boolean f3170l0 = false;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public w f3171m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public v f3172n0;

    public b() {
        this.f25438b0 = true;
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            dialog.setCancelable(true);
        }
    }

    @Override // j1.a
    public final Dialog Q() {
        if (this.f3170l0) {
            l lVar = new l(j());
            this.f3171m0 = lVar;
            R();
            lVar.f(this.f3172n0);
        } else {
            a aVar = new a(j());
            this.f3171m0 = aVar;
            R();
            aVar.f(this.f3172n0);
        }
        return this.f3171m0;
    }

    public final void R() {
        if (this.f3172n0 == null) {
            Bundle bundle = this.f2809f;
            if (bundle != null) {
                this.f3172n0 = v.b(bundle.getBundle("selector"));
            }
            if (this.f3172n0 == null) {
                this.f3172n0 = v.f3534c;
            }
        }
    }

    @Override // androidx.fragment.app.c, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        this.E = true;
        w wVar = this.f3171m0;
        if (wVar == null) {
            return;
        }
        if (!this.f3170l0) {
            a aVar = (a) wVar;
            aVar.getWindow().setLayout(k.a(aVar.getContext()), -2);
        } else {
            l lVar = (l) wVar;
            Context context = lVar.f3241h;
            lVar.getWindow().setLayout(!context.getResources().getBoolean(R.bool.is_tablet) ? -1 : k.a(context), context.getResources().getBoolean(R.bool.is_tablet) ? -2 : -1);
        }
    }
}
