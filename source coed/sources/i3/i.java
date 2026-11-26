package i3;

import android.view.ViewTreeObserver;
import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes.dex */
public final class i implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f24200a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ViewTreeObserver f24201b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ j f24202c;

    public i(e eVar, ViewTreeObserver viewTreeObserver, j jVar) {
        this.f24200a = eVar;
        this.f24201b = viewTreeObserver;
        this.f24202c = jVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        ViewTreeObserver viewTreeObserver = this.f24201b;
        boolean zIsAlive = viewTreeObserver.isAlive();
        j jVar = this.f24202c;
        if (zIsAlive) {
            viewTreeObserver.removeOnPreDrawListener(jVar);
        } else {
            this.f24200a.f24193a.getViewTreeObserver().removeOnPreDrawListener(jVar);
        }
        return r.f5602a;
    }
}
