package jh;

import ah.d5;
import ah.e2;
import ah.g4;
import ah.k0;
import ah.p0;
import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import android.util.JsonReader;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import j$.util.concurrent.ThreadLocalRandom;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import kg.g3;
import oh.d4;
import oh.d4.i;
import oh.i2;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vg.e1;
import vg.m0;
import vh.r0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25954a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25955b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25956c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f25957d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f25958e;

    public /* synthetic */ h(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f25954a = i10;
        this.f25955b = obj;
        this.f25956c = obj2;
        this.f25957d = obj3;
        this.f25958e = obj4;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:125:0x02f0  */
    /* JADX WARN: Code duplicated, block: B:128:0x0303  */
    /* JADX WARN: Code duplicated, block: B:133:0x031d  */
    /* JADX WARN: Code duplicated, block: B:139:0x0331  */
    /* JADX WARN: Code duplicated, block: B:193:0x01a7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:195:0x018d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:204:0x0317 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:206:0x0341 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:207:0x0324 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:208:0x0341 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:210:0x02fd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:211:0x02fd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:212:0x02fd A[EDGE_INSN: B:212:0x02fd->B:209:0x02fd BREAK  A[LOOP:5: B:137:0x0328->B:214:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:214:? A[LOOP:5: B:137:0x0328->B:214:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:0x016b A[LOOP:1: B:56:0x0165->B:58:0x016b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:61:0x0178  */
    /* JADX WARN: Code duplicated, block: B:62:0x0180  */
    /* JADX WARN: Code duplicated, block: B:65:0x0193  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v17, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r11v18 */
    /* JADX WARN: Type inference failed for: r11v19 */
    /* JADX WARN: Type inference failed for: r11v20 */
    /* JADX WARN: Type inference failed for: r11v21 */
    /* JADX WARN: Type inference failed for: r11v22 */
    /* JADX WARN: Type inference failed for: r11v23 */
    /* JADX WARN: Type inference failed for: r11v24 */
    /* JADX WARN: Type inference failed for: r11v25 */
    /* JADX WARN: Type inference failed for: r11v5, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r11v6, types: [java.util.Collection] */
    /* JADX WARN: Type inference failed for: r2v25, types: [T, java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r2v53 */
    /* JADX WARN: Type inference failed for: r3v12, types: [T, java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r3v6, types: [T, java.util.ArrayList] */
    @Override // pc.a
    public final Object invoke() throws Throwable {
        ArrayList arrayList;
        Boolean bool;
        ag.y<j> yVar;
        Iterator it;
        ag.y.a aVar;
        boolean zL;
        Iterable iterable;
        Iterator it2;
        ArrayList arrayList2;
        int i10 = this.f25954a;
        Throwable th2 = null;
        Object obj = this.f25958e;
        Object obj2 = this.f25957d;
        Object obj3 = this.f25956c;
        Object obj4 = this.f25955b;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj4;
                com.google.android.gms.internal.cast.h hVar = (com.google.android.gms.internal.cast.h) obj;
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                j jVar = new j(null, ng.j.f29082g);
                cc.n nVar = ag.k.f605a;
                ag.k.d(jsonReader, new i(jVar, jsonReader, (ArrayList) obj2, hVar, a0Var, 0));
                ((ArrayList) obj3).add(new cc.j(jVar, a0Var.f27018a));
                return cc.r.f5602a;
            case 1:
                oh.u.d((ng.c) obj4, (Activity) obj3, (pc.a) obj2, (pc.l) obj);
                return cc.r.f5602a;
            case 2:
                Uri uri = (Uri) obj4;
                i2 i2Var = (i2) obj3;
                String str = (String) obj;
                InputStream inputStreamOpenInputStream = uri != null ? i2Var.f30361a.getContentResolver().openInputStream(uri) : new FileInputStream((File) obj2);
                if (inputStreamOpenInputStream != null) {
                    try {
                        i2Var.c(inputStreamOpenInputStream);
                        cc.r rVar = cc.r.f5602a;
                        inputStreamOpenInputStream.close();
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            jd.a.c(inputStreamOpenInputStream, th3);
                            throw th4;
                        }
                    }
                }
                i2Var.d(str);
                return cc.r.f5602a;
            case 3:
                j jVar2 = (j) obj4;
                d4 d4Var = (d4) obj3;
                sh.x xVar = (sh.x) obj2;
                j jVar3 = (j) obj;
                Integer num = -1;
                kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                a0Var2.f27018a = new ArrayList();
                ag.y<j> yVar2 = jVar2.f25968d;
                int i11 = 1;
                if (yVar2.isEmpty()) {
                    ng.j jVar4 = jVar2.f25966b;
                    if (jVar4 != ng.j.f29079d) {
                        int iOrdinal = jVar4.ordinal();
                        int i12 = 0;
                        ?? arrayList3 = dc.u.f21755a;
                        ?? T = arrayList3;
                        switch (iOrdinal) {
                            case 4:
                                e2.f761a.getClass();
                                T = e2.f768h.t();
                                iterable = (Iterable) T;
                                it2 = iterable.iterator();
                                while (it2.hasNext()) {
                                    ((j) it2.next()).f25965a = jVar2;
                                }
                                if (d4Var.f30241r0) {
                                    ((List) a0Var2.f27018a).addAll(T);
                                } else {
                                    List list = (List) a0Var2.f27018a;
                                    arrayList2 = new ArrayList();
                                    for (Object obj5 : iterable) {
                                        e2.f761a.getClass();
                                        if (!e2.f768h.z((j) obj5)) {
                                            arrayList2.add(obj5);
                                        }
                                    }
                                    list.addAll(arrayList2);
                                }
                                break;
                            case 5:
                                e2.f761a.getClass();
                                T = d5.r(e2.f768h, null, 3);
                                iterable = (Iterable) T;
                                it2 = iterable.iterator();
                                while (it2.hasNext()) {
                                    ((j) it2.next()).f25965a = jVar2;
                                }
                                if (d4Var.f30241r0) {
                                    ((List) a0Var2.f27018a).addAll(T);
                                } else {
                                    List list2 = (List) a0Var2.f27018a;
                                    arrayList2 = new ArrayList();
                                    while (r2.hasNext()) {
                                        e2.f761a.getClass();
                                        if (!e2.f768h.z((j) obj5)) {
                                            arrayList2.add(obj5);
                                        }
                                    }
                                    list2.addAll(arrayList2);
                                }
                                break;
                            case 6:
                                e2.f761a.getClass();
                                T = e2.f768h.s();
                                iterable = (Iterable) T;
                                it2 = iterable.iterator();
                                while (it2.hasNext()) {
                                    ((j) it2.next()).f25965a = jVar2;
                                }
                                if (d4Var.f30241r0) {
                                    ((List) a0Var2.f27018a).addAll(T);
                                } else {
                                    List list3 = (List) a0Var2.f27018a;
                                    arrayList2 = new ArrayList();
                                    while (r2.hasNext()) {
                                        e2.f761a.getClass();
                                        if (!e2.f768h.z((j) obj5)) {
                                            arrayList2.add(obj5);
                                        }
                                    }
                                    list3.addAll(arrayList2);
                                }
                                break;
                            case 7:
                                e2.f761a.getClass();
                                d5 d5Var = e2.f768h;
                                d5Var.getClass();
                                ArrayList arrayList4 = new ArrayList();
                                arrayList4.addAll(d5.r(d5Var, new g4(i12), 1));
                                T = arrayList4;
                                iterable = (Iterable) T;
                                it2 = iterable.iterator();
                                while (it2.hasNext()) {
                                    ((j) it2.next()).f25965a = jVar2;
                                }
                                if (d4Var.f30241r0) {
                                    ((List) a0Var2.f27018a).addAll(T);
                                } else {
                                    List list4 = (List) a0Var2.f27018a;
                                    arrayList2 = new ArrayList();
                                    while (r2.hasNext()) {
                                        e2.f761a.getClass();
                                        if (!e2.f768h.z((j) obj5)) {
                                            arrayList2.add(obj5);
                                        }
                                    }
                                    list4.addAll(arrayList2);
                                }
                                break;
                            case 8:
                            default:
                                iterable = (Iterable) T;
                                it2 = iterable.iterator();
                                while (it2.hasNext()) {
                                    ((j) it2.next()).f25965a = jVar2;
                                }
                                if (d4Var.f30241r0) {
                                    ((List) a0Var2.f27018a).addAll(T);
                                } else {
                                    List list5 = (List) a0Var2.f27018a;
                                    arrayList2 = new ArrayList();
                                    while (r2.hasNext()) {
                                        e2.f761a.getClass();
                                        if (!e2.f768h.z((j) obj5)) {
                                            arrayList2.add(obj5);
                                        }
                                    }
                                    list5.addAll(arrayList2);
                                }
                                break;
                            case 9:
                            case 10:
                                e2.f761a.getClass();
                                d5 d5Var2 = e2.f768h;
                                ng.j jVar5 = jVar2.f25966b;
                                d5Var2.getClass();
                                HashSet hashSetR = d5.r(d5Var2, null, 3);
                                int iOrdinal2 = jVar5.ordinal();
                                if (iOrdinal2 != 9) {
                                    if (iOrdinal2 == 10) {
                                        arrayList3 = new ArrayList(Math.min(500, hashSetR.size()));
                                        ThreadLocalRandom threadLocalRandomCurrent = ThreadLocalRandom.current();
                                        Iterator it3 = hashSetR.iterator();
                                        while (true) {
                                            if (!it3.hasNext()) {
                                                break;
                                            }
                                            Object next = it3.next();
                                            Throwable th5 = th2;
                                            int i13 = i12 + 1;
                                            if (i12 < 0) {
                                                dc.l.N();
                                                throw th5;
                                            }
                                            j jVar6 = (j) next;
                                            if (i12 < 500) {
                                                arrayList3.add(jVar6);
                                            } else {
                                                int iNextInt = threadLocalRandomCurrent.nextInt(i13);
                                                if (iNextInt < 500) {
                                                    arrayList3.set(iNextInt, jVar6);
                                                }
                                            }
                                            i12 = i13;
                                            th2 = th5;
                                        }
                                    }
                                    T = arrayList3;
                                } else {
                                    T = dc.s.s0(dc.s.r0(hashSetR, new k0(i11)), 250);
                                }
                                iterable = (Iterable) T;
                                it2 = iterable.iterator();
                                while (it2.hasNext()) {
                                    ((j) it2.next()).f25965a = jVar2;
                                }
                                if (d4Var.f30241r0) {
                                    ((List) a0Var2.f27018a).addAll(T);
                                } else {
                                    List list6 = (List) a0Var2.f27018a;
                                    arrayList2 = new ArrayList();
                                    while (r2.hasNext()) {
                                        e2.f761a.getClass();
                                        if (!e2.f768h.z((j) obj5)) {
                                            arrayList2.add(obj5);
                                        }
                                    }
                                    list6.addAll(arrayList2);
                                }
                                break;
                        }
                    } else {
                        e2.f761a.getClass();
                        e2.f768h.getClass();
                        d5.n(null, jVar2);
                    }
                }
                if (d4Var.f30241r0) {
                    ((List) a0Var2.f27018a).addAll(yVar2);
                } else {
                    List list7 = (List) a0Var2.f27018a;
                    ArrayList arrayList5 = new ArrayList();
                    Iterator it4 = yVar2.iterator();
                    while (true) {
                        ag.y.a aVar2 = (ag.y.a) it4;
                        if (!aVar2.hasNext()) {
                            break;
                        }
                        Object next2 = aVar2.next();
                        e2.f761a.getClass();
                        if (!e2.f768h.z((j) next2)) {
                            arrayList5.add(next2);
                        }
                    }
                    list7.addAll(arrayList5);
                }
                if (((Collection) a0Var2.f27018a).isEmpty()) {
                    cc.n nVar2 = ag.g0.f588c;
                    TextView textView = d4Var.Z;
                    if (textView == null) {
                        textView = null;
                    }
                    long jLongValue = num.longValue();
                    d4.k kVar = new d4.k(new WeakReference(textView), xVar, d4Var);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(kVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(kVar, jLongValue);
                    }
                } else {
                    LinkedHashSet linkedHashSet = new LinkedHashSet();
                    ShowDescriptionView showDescriptionView = d4Var.f30226b0;
                    if (showDescriptionView == null) {
                        showDescriptionView = null;
                    }
                    if (showDescriptionView.getVisibility() == 0) {
                        cc.n nVar3 = ag.g0.f588c;
                        long jLongValue2 = num.longValue();
                        d4.i iVar = d4Var.new i();
                        if (jLongValue2 <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(iVar);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(iVar, jLongValue2);
                        }
                    }
                    e2.f761a.getClass();
                    d5 d5Var3 = e2.f768h;
                    if (jVar2.equals(d5Var3.f741b)) {
                        if (((int) g3.P0.t(true)) >= 0) {
                            ((List) a0Var2.f27018a).add(d5.k());
                        }
                        if (((int) g3.C3.t(true)) == 0) {
                            ((List) a0Var2.f27018a).add(d5.m());
                        }
                        if (d5Var3.f745f) {
                            ((List) a0Var2.f27018a).add(d5.l());
                        }
                        if (!yVar2.isEmpty()) {
                            Iterator it5 = yVar2.iterator();
                            while (true) {
                                ag.y.a aVar3 = (ag.y.a) it5;
                                if (!aVar3.hasNext()) {
                                    break;
                                }
                                j jVar7 = (j) aVar3.next();
                                if (!jVar7.f25966b.f29091a && (jVar7.f25969e == 0 || !(og.a0.b(jVar7) instanceof m0))) {
                                    List list8 = (List) a0Var2.f27018a;
                                    e2.f761a.getClass();
                                    e2.f768h.getClass();
                                    list8.add(d5.g());
                                    ((List) a0Var2.f27018a).add(d5.j());
                                    ((List) a0Var2.f27018a).add(d5.i());
                                    break;
                                }
                            }
                        }
                    }
                    g3.f26686i.getClass();
                    if (g3.a.j()) {
                        Boolean bool2 = p0.f956a;
                        if (bool2 != null) {
                            zL = bool2.booleanValue();
                        } else {
                            zL = g3.f26666e0.l(true);
                            p0.f956a = Boolean.valueOf(zL);
                        }
                        if (zL) {
                            Iterable iterable2 = (Iterable) a0Var2.f27018a;
                            arrayList = new ArrayList();
                            for (Object obj6 : iterable2) {
                                j jVar8 = (j) obj6;
                                bool = jVar8.f25978o;
                                yVar = jVar8.f25968d;
                                if (!kotlin.jvm.internal.l.a(bool, Boolean.TRUE)) {
                                    if (yVar.isEmpty()) {
                                        if (yVar.isEmpty()) {
                                            it = yVar.iterator();
                                            while (true) {
                                                aVar = (ag.y.a) it;
                                                if (!aVar.hasNext()) {
                                                    break;
                                                    break;
                                                }
                                                if (!kotlin.jvm.internal.l.a(((j) aVar.next()).f25978o, Boolean.TRUE)) {
                                                }
                                            }
                                        }
                                    }
                                    arrayList.add(obj6);
                                    break;
                                    break;
                                }
                            }
                            a0Var2.f27018a = new ArrayList(arrayList);
                        }
                    } else {
                        Iterable iterable3 = (Iterable) a0Var2.f27018a;
                        arrayList = new ArrayList();
                        while (r2.hasNext()) {
                            j jVar9 = (j) obj6;
                            bool = jVar9.f25978o;
                            yVar = jVar9.f25968d;
                            if (!kotlin.jvm.internal.l.a(bool, Boolean.TRUE)) {
                                if (yVar.isEmpty()) {
                                    if (yVar.isEmpty()) {
                                        it = yVar.iterator();
                                        while (true) {
                                            aVar = (ag.y.a) it;
                                            if (!aVar.hasNext()) {
                                                break;
                                            }
                                            if (!kotlin.jvm.internal.l.a(((j) aVar.next()).f25978o, Boolean.TRUE)) {
                                            }
                                        }
                                    }
                                }
                                arrayList.add(obj6);
                                break;
                            }
                        }
                        a0Var2.f27018a = new ArrayList(arrayList);
                    }
                    c0 c0Var = d4Var.o0;
                    j jVar10 = d4Var.f30236l0;
                    if (jVar10 == null) {
                        jVar10 = null;
                    }
                    a0Var2.f27018a = new ArrayList(c0Var.a(jVar10, (List) a0Var2.f27018a));
                    cc.n nVar4 = ag.g0.f588c;
                    RecyclerView recyclerView = d4Var.f30229e0;
                    if (recyclerView == null) {
                        recyclerView = null;
                    }
                    long jLongValue3 = num.longValue();
                    d4.j jVar11 = new d4.j(new WeakReference(recyclerView), xVar, d4Var, linkedHashSet, a0Var2, jVar3);
                    if (jLongValue3 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(jVar11);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(jVar11, jLongValue3);
                    }
                }
                return cc.r.f5602a;
            case 4:
                String str2 = (String) obj4;
                e1 e1Var = (e1) obj2;
                r0 r0Var = (r0) obj;
                if (!kotlin.jvm.internal.l.a(str2, (String) obj3)) {
                    if (kotlin.jvm.internal.l.a(str2, "auto")) {
                        og.a0.a aVar4 = e1Var.f30064a;
                        if (aVar4 == null) {
                            aVar4 = null;
                        }
                        aVar4.f29897m.i("stt", null);
                    } else {
                        og.a0.a aVar5 = e1Var.f30064a;
                        if (aVar5 == null) {
                            aVar5 = null;
                        }
                        aVar5.f29897m.i("stt", str2);
                    }
                    r0.d(null);
                }
                r0Var.e();
                return cc.r.f5602a;
            default:
                ((zf.e) obj4).a((zf.a) obj3, (pc.p) obj2, (pc.l) obj);
                return cc.r.f5602a;
        }
    }
}
