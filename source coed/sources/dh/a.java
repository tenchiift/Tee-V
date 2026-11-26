package dh;

import ah.e2;
import ah.p2;
import cc.r;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f21829a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ j f21830b;

    public /* synthetic */ a(boolean z10, j jVar) {
        this.f21829a = z10;
        this.f21830b = jVar;
    }

    @Override // pc.a
    public final Object invoke() {
        if (!this.f21829a) {
            j jVar = this.f21830b;
            if (!jVar.f21855d) {
                e2.f761a.getClass();
                e2.f764d.getClass();
                p2.m(false);
                jVar.f21855d = false;
                jVar.g();
            }
        }
        return r.f5602a;
    }
}
