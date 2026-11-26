package fh;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import sh.q1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22916a;

    public /* synthetic */ e0(int i10) {
        this.f22916a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0053  */
    /* JADX WARN: Code duplicated, block: B:24:0x005f  */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int iA;
        int iB;
        switch (this.f22916a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return String.valueOf(bVar.f22985c + iA);
            case 1:
                ag.m mVar = (ag.m) obj;
                byte bByteValue = ((Byte) obj2).byteValue();
                Object objB = mVar.b();
                oe.m mVar2 = mVar.f608a;
                if (objB == null) {
                    objB = dc.u.f21755a;
                }
                LinkedHashMap linkedHashMap = null;
                jh.j jVar = new jh.j(null, ((ng.j[]) ng.j.f29078c.getValue())[mVar2.v()]);
                jVar.f25969e = mVar2.x();
                jVar.f25970f = mVar2.v();
                int iX = mVar2.x();
                Integer numValueOf = Integer.valueOf(iX);
                if (iX == 0) {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    jVar.f25971g = Integer.valueOf(numValueOf.intValue());
                }
                int iX2 = mVar2.x();
                Integer numValueOf2 = Integer.valueOf(iX2);
                if (iX2 == -1) {
                    numValueOf2 = null;
                }
                jVar.f25972h = numValueOf2 != null ? ((long) numValueOf2.intValue()) * 1000 : Long.MAX_VALUE;
                jVar.f25973i = mVar.c();
                jVar.j = mVar.c();
                int iX3 = mVar2.x();
                Integer numValueOf3 = Integer.valueOf(iX3);
                if (iX3 == -1) {
                    numValueOf3 = null;
                }
                if (numValueOf3 != null) {
                    jVar.f25974k = Integer.valueOf(numValueOf3.intValue());
                }
                jVar.f25976m = mVar.c();
                if (mVar2.d() == oe.b.f29812f) {
                    mVar2.D();
                } else {
                    int iA2 = mVar2.A();
                    linkedHashMap = new LinkedHashMap(iA2);
                    for (int i10 = 0; i10 < iA2; i10++) {
                        String strC = mVar.c();
                        String str2 = "";
                        if (strC == null) {
                            strC = "";
                        }
                        String strC2 = mVar.c();
                        if (strC2 != null) {
                            str2 = strC2;
                        }
                        linkedHashMap.put(strC, str2);
                    }
                }
                jVar.f25979p = linkedHashMap;
                jVar.f25978o = Boolean.valueOf(mVar2.u());
                jVar.f25980q = mVar2.v();
                jVar.f25981r = mVar2.x();
                jVar.f25975l = mVar.c();
                jVar.f25967c = fg.d.c(mVar.f609b, bByteValue);
                return new cc.j(objB, jVar);
            default:
                q1.c cVar = (q1.c) obj;
                q1.c cVar2 = (q1.c) obj2;
                int i11 = cVar.f33180c;
                int i12 = cVar2.f33180c;
                if (i11 != i12) {
                    iB = kotlin.jvm.internal.l.b(i11, i12);
                } else {
                    cc.n nVar = q1.f33158k;
                    Integer num = (Integer) ((Map) nVar.getValue()).get(cVar.f33178a);
                    int iIntValue = num != null ? num.intValue() : 0;
                    Integer num2 = (Integer) ((Map) nVar.getValue()).get(cVar2.f33178a);
                    int iIntValue2 = num2 != null ? num2.intValue() : 0;
                    if (iIntValue > iIntValue2) {
                        iB = -1;
                    } else if (iIntValue2 > iIntValue) {
                        iB = 1;
                    } else if (cVar.ordinal() < cVar2.ordinal()) {
                        iB = -1;
                    } else if (cVar.ordinal() > cVar2.ordinal()) {
                        iB = 1;
                    } else {
                        iB = 0;
                    }
                }
                return Integer.valueOf(iB);
        }
    }
}
