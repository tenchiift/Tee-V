package i3;

import android.view.ViewTreeObserver;
import androidx.appcompat.app.s;

/* JADX INFO: loaded from: classes.dex */
public final class j implements ViewTreeObserver.OnPreDrawListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f24203a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f24204b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ViewTreeObserver f24205c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ zc.i f24206d;

    public j(e eVar, ViewTreeObserver viewTreeObserver, zc.i iVar) {
        this.f24204b = eVar;
        this.f24205c = viewTreeObserver;
        this.f24206d = iVar;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public final boolean onPreDraw() {
        e eVar = this.f24204b;
        g gVarB = s.b(eVar);
        if (gVarB != null) {
            ViewTreeObserver viewTreeObserver = this.f24205c;
            if (viewTreeObserver.isAlive()) {
                viewTreeObserver.removeOnPreDrawListener(this);
            } else {
                eVar.f24193a.getViewTreeObserver().removeOnPreDrawListener(this);
            }
            if (!this.f24203a) {
                this.f24203a = true;
                this.f24206d.resumeWith(gVarB);
            }
        }
        return true;
    }
}
