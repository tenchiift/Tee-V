package d9;

import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
public final class b implements i9.a.InterfaceC0248a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f21589a;

    public b(c cVar) {
        this.f21589a = cVar;
    }

    @Override // i9.a.InterfaceC0248a
    public final void a(Typeface typeface) {
        c cVar = this.f21589a;
        if (cVar.m(typeface)) {
            cVar.j(false);
        }
    }
}
