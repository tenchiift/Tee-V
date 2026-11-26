package jg;

/* JADX INFO: loaded from: classes4.dex */
public final class t1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.i f25778a;

    public t1(studio.scillarium.ottnavigator.i iVar) {
        this.f25778a = iVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        studio.scillarium.ottnavigator.i iVar = this.f25778a;
        try {
            cc.n nVar = og.l.f30053a;
            og.l.i iVar2 = new og.l.i(iVar.f33615a, false);
            studio.scillarium.ottnavigator.f.a aVar = iVar.f33616b.f33540c;
            iVar2.f30060d = (aVar != null ? aVar : null).f33562a;
            if (aVar == null) {
                aVar = null;
            }
            iVar2.a(aVar.f33563b);
            og.l.a(iVar2, 2);
            iVar.f33615a.finish();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
