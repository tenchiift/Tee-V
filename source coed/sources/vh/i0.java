package vh;

import java.util.ArrayList;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class i0 implements kd.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ CopyOnWriteArrayList<h0.a> f35890a;

    public i0(CopyOnWriteArrayList<h0.a> copyOnWriteArrayList) {
        this.f35890a = copyOnWriteArrayList;
    }

    @Override // kd.c
    public final void a(ld.v vVar) {
        Object obj;
        kd.a aVarA;
        kd.a aVarA2;
        String[] strArr = xa.k.f36809a;
        ah.a.f(14727442857984L, strArr);
        if (xc.l.w(vVar.j, ah.a.f(14757507629056L, strArr), false)) {
            String strF = ah.a.f(14937896255488L, strArr);
            ArrayList arrayList = vVar.f27734c;
            int size = arrayList.size();
            int i10 = 0;
            do {
                if (i10 >= size) {
                    obj = null;
                    break;
                } else {
                    obj = arrayList.get(i10);
                    i10++;
                }
            } while (!kotlin.jvm.internal.l.a(((kd.p) obj).b(), strF));
            kd.p pVar = (kd.p) obj;
            if (pVar == null || (aVarA = pVar.a(ah.a.f(15088220110848L, strArr))) == null || (aVarA2 = pVar.a(ah.a.f(15165529522176L, strArr))) == null) {
                return;
            }
            this.f35890a.add(new h0.a(vVar, aVarA, aVarA2));
        }
    }

    @Override // kd.c
    public final void b() {
        ah.a.f(14697378086912L, xa.k.f36809a);
    }
}
