package hh;

import ah.e2;
import ah.i0;
import ah.p2;
import ah.q2;
import ah.s0;
import ah.w2;
import android.util.LruCache;
import cc.j;
import com.huawei.openalliance.ad.ppskit.am;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kg.g3;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.l;
import kotlin.jvm.internal.y;
import sh.p3;

/* JADX INFO: loaded from: classes4.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final pc.a<cc.r> f24043a;

    public e(kg.r rVar) {
        this.f24043a = rVar;
    }

    public final void a(final boolean z10) {
        e2 e2Var = e2.f761a;
        Long lValueOf = Long.valueOf(ag.h0.m(ag.h0.t(8), ag.h0.t(12)));
        ag.d0 d0Var = new ag.d0(3);
        e2Var.getClass();
        e2.e(lValueOf, d0Var);
        cc.n nVar = ag.g0.f588c;
        if (p2.h(e2.f764d, am.br) + ((long) (3600000 * ((double) 24))) >= System.currentTimeMillis() + ag.g0.f586a && !z10) {
            return;
        }
        cg.k.l(am.br, Long.valueOf(System.currentTimeMillis() + ag.g0.f586a).toString());
        ag.g0.d(new pc.a() { // from class: hh.c
            /* JADX WARN: Code duplicated, block: B:43:0x0156 A[LOOP:0: B:24:0x00c9->B:43:0x0156, LOOP_END] */
            /* JADX WARN: Code duplicated, block: B:67:0x015f A[EDGE_INSN: B:67:0x015f->B:45:0x015f BREAK  A[LOOP:0: B:24:0x00c9->B:43:0x0156], SYNTHETIC] */
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r1v18, types: [T, java.lang.Object] */
            @Override // pc.a
            public final Object invoke() {
                Iterable iterable;
                kotlin.jvm.internal.y yVar;
                Set set;
                boolean z11;
                boolean z12;
                int i10 = 0;
                og.b0.a("epg_cleanup_start", new Object[0]);
                kotlin.jvm.internal.y yVar2 = new kotlin.jvm.internal.y();
                int i11 = 1;
                int iT = (int) g3.K0.t(true);
                Long lValueOf2 = iT == -1 ? null : Long.valueOf(ag.h0.r(Integer.valueOf(iT)));
                fg.b bVar = s0.f1009a;
                final fg.b bVar2 = bVar != null ? bVar : null;
                if (z10) {
                    iterable = dc.u.f21755a;
                } else {
                    e2.f761a.getClass();
                    List listL = i0.l(e2.f765e, null, false, 51);
                    ArrayList arrayList = new ArrayList(dc.m.O(listL));
                    Iterator it = listL.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((ng.e) it.next()).f29043a);
                    }
                    iterable = arrayList;
                }
                d dVar = new d(0, yVar2, lValueOf2);
                final q2 q2Var = new q2(5);
                bVar2.getClass();
                Set setA0 = dc.s.A0(iterable);
                final ArrayList arrayList2 = new ArrayList(1000);
                final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                final kotlin.jvm.internal.y yVar3 = new kotlin.jvm.internal.y();
                d7.j jVar = bVar2.f22865c;
                pc.p pVar = new pc.p() { // from class: fg.a
                    /* JADX WARN: Code duplicated, block: B:16:0x0066  */
                    /* JADX WARN: Multi-variable type inference failed */
                    /* JADX WARN: Type inference failed for: r0v10, types: [T, java.lang.Object] */
                    @Override // pc.p
                    public final Object invoke(Object obj, Object obj2) {
                        j jVar2 = new j((String) obj, (String) obj2);
                        ArrayList arrayList3 = arrayList2;
                        arrayList3.add(jVar2);
                        int size = arrayList3.size();
                        y yVar4 = yVar3;
                        boolean z13 = false;
                        if (size >= 1000) {
                            a0 a0Var2 = a0Var;
                            if (a0Var2.f27018a == 0) {
                                a0Var2.f27018a = q2Var.invoke();
                            }
                            if (!l.a(a0Var2.f27018a, Boolean.TRUE)) {
                                int size2 = arrayList3.size();
                                int i12 = 0;
                                while (i12 < size2) {
                                    Object obj3 = arrayList3.get(i12);
                                    i12++;
                                    j jVar3 = (j) obj3;
                                    String str = (String) jVar3.f5588a;
                                    String str2 = (String) jVar3.f5589b;
                                    bVar2.f22865c.getClass();
                                    d7.j.f(str, str2);
                                }
                                yVar4.f27029a = arrayList3.size() + yVar4.f27029a;
                                arrayList3.clear();
                                if (yVar4.f27029a < 10000) {
                                    z13 = true;
                                }
                            }
                        } else if (yVar4.f27029a < 10000) {
                            z13 = true;
                        }
                        return Boolean.valueOf(z13);
                    }
                };
                jVar.getClass();
                ag.w wVar = d7.j.f21510b;
                ag.w wVar2 = wVar != null ? wVar : null;
                final w2 w2Var = new w2(i11);
                wVar2.getClass();
                eg.d dVarA = cg.k.a();
                if (dVarA == null) {
                    yVar = yVar2;
                    break;
                }
                final int iCurrentTimeMillis = (int) (System.currentTimeMillis() / ((long) 1000));
                wc.f.a aVar = new wc.f.a(wc.q.B(new dc.r(dVarA.f22605e.entrySet()), new pc.l() { // from class: eg.c
                    @Override // pc.l
                    public final Object invoke(Object obj) {
                        Map.Entry entry = (Map.Entry) obj;
                        String str = (String) entry.getKey();
                        int i12 = ((d.a) entry.getValue()).f22619d;
                        return Boolean.valueOf((i12 == 0 || iCurrentTimeMillis <= i12) && ((Boolean) w2Var.invoke(str)).booleanValue());
                    }
                }));
                while (true) {
                    if (!aVar.hasNext()) {
                        yVar = yVar2;
                        break;
                    }
                    String strR = xc.n.R((String) ((Map.Entry) aVar.next()).getKey(), "epgb/");
                    int iL = xc.n.L(strR, '/', i10, 6);
                    if (iL > 0) {
                        String strSubstring = strR.substring(i10, iL);
                        String strSubstring2 = strR.substring(iL + 1);
                        if (setA0.contains(strSubstring)) {
                            long jLongValue = ((Long) dVar.invoke(strSubstring)).longValue();
                            SimpleDateFormat simpleDateFormat = (SimpleDateFormat) ((ag.x) bVar2.f22864b.getValue()).f621b.get();
                            cc.n nVar2 = ag.g0.f588c;
                            yVar = yVar2;
                            set = setA0;
                            if (simpleDateFormat.format(Long.valueOf(jLongValue - ((long) (((double) 1) * 86400000)))).compareTo(strSubstring2) < 0) {
                                z12 = false;
                            }
                            if (!z12 && !((Boolean) pVar.invoke(strSubstring, strSubstring2)).booleanValue()) {
                                z11 = false;
                            }
                            if (!z11) {
                                break;
                            }
                            setA0 = set;
                            yVar2 = yVar;
                            i10 = 0;
                        } else {
                            yVar = yVar2;
                            set = setA0;
                        }
                        z12 = true;
                        if (!z12) {
                        }
                        if (!z11) {
                            break;
                            break;
                        }
                        setA0 = set;
                        yVar2 = yVar;
                        i10 = 0;
                    } else {
                        yVar = yVar2;
                        set = setA0;
                    }
                    z11 = true;
                    if (!z11) {
                        break;
                        break;
                    }
                    setA0 = set;
                    yVar2 = yVar;
                    i10 = 0;
                }
                if (!arrayList2.isEmpty()) {
                    if (a0Var.f27018a == 0) {
                        a0Var.f27018a = q2Var.invoke();
                    }
                    if (!kotlin.jvm.internal.l.a(a0Var.f27018a, Boolean.TRUE)) {
                        int size = arrayList2.size();
                        int i12 = 0;
                        while (i12 < size) {
                            Object obj = arrayList2.get(i12);
                            i12++;
                            cc.j jVar2 = (cc.j) obj;
                            d7.j.f((String) jVar2.f5588a, (String) jVar2.f5589b);
                        }
                        yVar3.f27029a = arrayList2.size() + yVar3.f27029a;
                    }
                }
                if (yVar3.f27029a > 0) {
                    cc.n nVar3 = ag.g0.f588c;
                    bVar2.f22863a.evictAll();
                }
                if (yVar.f27029a > 0) {
                    cc.n nVar4 = ag.g0.f588c;
                }
                og.b0.a("epg_cleanup_end", new Object[0]);
                LruCache<String, cc.j<Long, ng.h>> lruCache = p3.f33085v;
                p3.a.a();
                pc.a<cc.r> aVar2 = this.f24043a;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            }
        });
        if (z10) {
            cg.l lVar = cg.l.f5869e;
            lVar.getClass();
            cg.k.h(lVar, null);
            LruCache<String, cc.j<Long, ng.h>> lruCache = p3.f33085v;
            p3.a.a();
            try {
                File[] fileArrListFiles = a.a().listFiles();
                if (fileArrListFiles != null) {
                    for (File file : fileArrListFiles) {
                        file.delete();
                    }
                }
                cc.n nVar2 = ag.g0.f588c;
            } catch (Exception unused) {
            }
        }
    }
}
