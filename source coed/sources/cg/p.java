package cg;

import ah.e2;
import ah.p0;
import ah.v1;
import fh.i0;
import java.io.IOException;
import java.util.ArrayList;
import kg.g3;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5896a;

    public /* synthetic */ p(int i10) {
        this.f5896a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0100  */
    /* JADX WARN: Code duplicated, block: B:53:0x0107  */
    /* JADX WARN: Code duplicated, block: B:64:0x0113 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:? A[LOOP:2: B:52:0x0105->B:65:?, LOOP_END, SYNTHETIC] */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        boolean z10;
        int size;
        int i10;
        Object obj3;
        String strG;
        int iA;
        boolean zL;
        switch (this.f5896a) {
            case 0:
                oe.m mVar = (oe.m) obj;
                ((Byte) obj2).getClass();
                int iR = mVar.r();
                ArrayList arrayList = new ArrayList(iR);
                for (int i11 = 0; i11 < iR; i11++) {
                    int iX = mVar.x();
                    String strG2 = mVar.G();
                    boolean zU = mVar.u();
                    oe.b bVarD = mVar.d();
                    oe.b bVar = oe.b.f29812f;
                    String strG3 = null;
                    if (bVarD == bVar) {
                        mVar.D();
                        strG = null;
                    } else {
                        strG = mVar.G();
                    }
                    if (mVar.d() == bVar) {
                        mVar.D();
                    } else {
                        strG3 = mVar.G();
                    }
                    arrayList.add(new dg.a(iX, strG2, zU, strG, strG3));
                }
                if (arrayList.isEmpty()) {
                    z10 = true;
                    if (!arrayList.isEmpty()) {
                        size = arrayList.size();
                        i10 = 0;
                        while (i10 < size) {
                            obj3 = arrayList.get(i10);
                            i10++;
                            if (((dg.a) obj3).f21825c) {
                                z10 = false;
                                break;
                            }
                        }
                    }
                    arrayList.add(0, new dg.a("default", 0, 24, z10));
                } else {
                    int size2 = arrayList.size();
                    int i12 = 0;
                    while (true) {
                        if (i12 >= size2) {
                            break;
                        }
                        Object obj4 = arrayList.get(i12);
                        i12++;
                        if (((dg.a) obj4).f21823a == 0) {
                        }
                    }
                    z10 = true;
                    if (!arrayList.isEmpty()) {
                        size = arrayList.size();
                        i10 = 0;
                        while (i10 < size) {
                            obj3 = arrayList.get(i10);
                            i10++;
                            if (((dg.a) obj3).f21825c) {
                                z10 = false;
                                break;
                            }
                        }
                    }
                    arrayList.add(0, new dg.a("default", 0, 24, z10));
                }
                return new u(arrayList);
            case 1:
                i0.b bVar2 = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return String.valueOf(bVar2.f22984b + iA);
            case 2:
                String[] strArr = xa.k.f36809a;
                ah.a.f(116664196661248L, strArr);
                ah.a.f(116720031236096L, strArr);
                ((studio.scillarium.ottnavigator.c) obj2).c0();
                return cc.r.f5602a;
            default:
                ng.e eVar = (ng.e) obj;
                e2.f761a.getClass();
                ng.c cVarG = ah.i0.g(e2.f765e, (String) obj2, null, 2);
                if (cVarG != null) {
                    return cVarG;
                }
                if (!g3.L1.l(true)) {
                    Boolean bool = p0.f956a;
                    if (bool != null) {
                        zL = bool.booleanValue();
                    } else {
                        zL = g3.f26666e0.l(true);
                        p0.f956a = Boolean.valueOf(zL);
                    }
                    if (!zL) {
                        e2.f769i.getClass();
                        return v1.h(eVar) ? (ng.c) ng.b.f29012a.getValue() : eVar.f29048f;
                    }
                }
                return (ng.c) ng.b.f29013b.getValue();
        }
    }
}
