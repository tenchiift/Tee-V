package ah;

import android.os.Handler;
import coil.memory.MemoryCache;
import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.concurrent.ConcurrentLinkedQueue;
import org.msgpack.core.buffer.OutputStreamBufferOutput;
import studio.scillarium.ottnavigator.R;
import wh.k0.f;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f719a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f720b;

    public /* synthetic */ c1(d1.a aVar, jh.j jVar) {
        this.f719a = 0;
        this.f720b = aVar;
    }

    public /* synthetic */ c1(Object obj, int i10) {
        this.f719a = i10;
        this.f720b = obj;
    }

    public /* synthetic */ c1(th.h hVar, Object obj) {
        this.f719a = 14;
        this.f720b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        String str;
        int i10 = this.f719a;
        Object obj = this.f720b;
        switch (i10) {
            case 0:
                ((d1.a) obj).getClass();
                return cc.r.f5602a;
            case 1:
                a.h((LinkedHashSet) obj);
                return cc.r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                MemoryCache.a aVar = new MemoryCache.a((studio.scillarium.ottnavigator.b) obj);
                aVar.f5970b = 0.25d;
                return aVar.a();
            case 3:
                boolean z10 = vh.m1.f35931a;
                return Double.valueOf(((Number) vh.m1.v(((studio.scillarium.ottnavigator.f) obj).f33538a).f5589b).intValue());
            case 4:
                studio.scillarium.ottnavigator.f.a aVar2 = ((studio.scillarium.ottnavigator.i) obj).f33616b.f33540c;
                return (aVar2 != null ? aVar2 : null).f33563b;
            case 5:
                return new mg.t.d(((jh.c) obj).f25891d);
            case 6:
                ArrayList arrayList = (ArrayList) obj;
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    oe.g.b bVar2 = oe.g.f29834b;
                    oe.i iVar = new oe.i(new OutputStreamBufferOutput(byteArrayOutputStream, bVar2.f29838c), bVar2);
                    try {
                        ag.n nVar = new ag.n(iVar);
                        iVar.v((byte) -61);
                        nVar.c((byte) 1);
                        gh.h hVar = new gh.h(nVar, 4);
                        oe.i iVar2 = nVar.f611a;
                        ArrayList arrayList2 = arrayList;
                        if (arrayList2 == null || arrayList2.isEmpty()) {
                            iVar2.q();
                        } else {
                            iVar2.h(arrayList.size());
                            Iterator it = arrayList.iterator();
                            while (it.hasNext()) {
                                hVar.invoke(it.next());
                            }
                        }
                        cc.r rVar = cc.r.f5602a;
                        iVar.close();
                        cg.l.f5884v.a(new cg.w((fg.c) null, (Map) null, new cg.s(byteArrayOutputStream.toByteArray()), 7));
                        return cc.r.f5602a;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(iVar, th2);
                            throw th3;
                        }
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                    return cc.r.f5602a;
                }
            case 7:
                ConcurrentLinkedQueue concurrentLinkedQueue = ((d5.a) obj).f748a;
                ArrayList arrayList3 = new ArrayList();
                while (!concurrentLinkedQueue.isEmpty() && (str = (String) concurrentLinkedQueue.poll()) != null) {
                    arrayList3.add(str);
                }
                if (arrayList3.isEmpty()) {
                    return null;
                }
                return arrayList3;
            case 8:
                return Integer.valueOf((int) ((nh.f0) obj).f29123a.getResources().getDimension(R.dimen.play_menu_cell_edge_height2));
            case 9:
                oh.n1.a((oh.n1) obj);
                return cc.r.f5602a;
            case 10:
                jh.j jVar = (jh.j) obj;
                e2 e2Var = e2.f761a;
                e2Var.getClass();
                d5 d5Var = e2.f768h;
                ArrayList arrayList4 = new ArrayList((Collection) d5Var.f742c);
                int i11 = jVar.f25970f;
                int i12 = jVar.f25969e;
                fg.c cVar = jVar.f25967c;
                arrayList4.add(new jh.e0(cVar.f22868a, cVar.f22878l, i11, i12, cVar.j, cVar.f22877k, cVar.f22879m, jVar.j, jVar.f25976m, cVar.f22882p));
                d5Var.f742c = arrayList4;
                e2.f(e2Var, new c1(arrayList4, 6));
                return cc.r.f5602a;
            case 11:
                ((b0) obj).invoke("abc");
                return cc.r.f5602a;
            case 12:
                mg.s sVar = ((qh.a) obj).f31824c;
                og.a0 a0Var = og.a0.f29882a;
                sVar.invoke(og.a0.p(a.f(133118216372224L, xa.k.f36809a)));
                return cc.r.f5602a;
            case 13:
                sh.m mVar = (sh.m) obj;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                int i13 = mVar.f33011c;
                ng.c cVar2 = mVar.f33010b;
                v1Var.getClass();
                ng.e eVarE = v1.e(i13, true, cVar2);
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                sh.m.b bVar3 = new sh.m.b(eVarE, mVar);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar3);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar3, jLongValue);
                }
                return cc.r.f5602a;
            case 14:
                ng.c cVar3 = ((ng.e) obj).f29048f;
                th.h.g(cVar3 != null ? cVar3.f29019c : null);
                return cc.r.f5602a;
            case 15:
                ((vh.r0) obj).e();
                return cc.r.f5602a;
            case 16:
                cc.n nVar3 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                wh.k0.f fVar = ((wh.k0) obj).new f();
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(fVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(fVar, jLongValue2);
                }
                return cc.r.f5602a;
            case 17:
                return new MemoryCache.a(((y2.d.a) obj).f37006a).a();
            default:
                return z2.b.b((z2.b) obj);
        }
    }
}
