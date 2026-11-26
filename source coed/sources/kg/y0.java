package kg;

import studio.scillarium.ottnavigator.MainActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class y0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k f26979a;

    public y0(k kVar) {
        this.f26979a = kVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            studio.scillarium.ottnavigator.c cVarP = ((MainActivity) this.f26979a.f26826a).p();
            if (cVarP != null) {
                cVarP.h0();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
