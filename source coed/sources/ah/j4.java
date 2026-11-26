package ah;

import java.util.ArrayList;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f861a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ jh.j f862b;

    public /* synthetic */ j4(int i10, jh.j jVar) {
        this.f861a = i10;
        this.f862b = jVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f861a) {
            case 0:
                jh.j jVar = this.f862b;
                String strE = jVar.f25967c.e();
                LinkedList<jh.j> linkedListL = jVar.l();
                ArrayList arrayList = new ArrayList(dc.m.O(linkedListL));
                for (jh.j jVar2 : linkedListL) {
                    arrayList.add(d5.b.f752a[jVar2.f25966b.ordinal()] == 3 ? a9.b.c(jVar2.f25967c.e(), "🗀", jVar2.f25976m) : jVar2.f25967c.e());
                }
                jh.d0.a aVar = new jh.d0.a(jVar.f25969e, strE, arrayList, jVar.f25967c.f22882p);
                ArrayList arrayListA = jh.d0.a();
                if (!arrayListA.isEmpty()) {
                    int size = arrayListA.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayListA.get(i10);
                        i10++;
                        jh.d0.a aVar2 = (jh.d0.a) obj;
                        if (kotlin.jvm.internal.l.a(aVar2.f25901a, aVar.f25901a) && aVar2.f25902b.equals(aVar.f25902b)) {
                            break;
                        }
                    }
                }
                arrayListA.add(aVar);
                jh.d0.b(arrayListA);
                break;
            default:
                e2.f761a.getClass();
                e2.f768h.G(this.f862b);
                break;
        }
        return cc.r.f5602a;
    }
}
