package sh;

import android.util.JsonReader;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o3 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33068a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f33069b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f33070c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f33071d;

    public /* synthetic */ o3(JsonReader jsonReader, String str, ArrayList arrayList) {
        this.f33070c = jsonReader;
        this.f33071d = str;
        this.f33069b = arrayList;
    }

    public /* synthetic */ o3(ArrayList arrayList, Object obj, p3 p3Var) {
        this.f33069b = arrayList;
        this.f33070c = obj;
        this.f33071d = p3Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f33068a;
        Object obj2 = this.f33071d;
        switch (i10) {
            case 0:
                p3 p3Var = (p3) obj2;
                int iIntValue = ((Integer) obj).intValue();
                cc.n nVar = ag.g0.f588c;
                ArrayList arrayList = this.f33069b;
                int size = arrayList.size();
                Object obj3 = this.f33070c;
                if (iIntValue >= size) {
                    arrayList.add(obj3);
                } else {
                    arrayList.add(iIntValue, obj3);
                }
                int i11 = 0;
                if (obj3 instanceof ng.e) {
                    ah.e2.f761a.getClass();
                    ng.e eVar = (ng.e) obj3;
                    ah.e2.f769i.getClass();
                    int size2 = arrayList.size();
                    boolean z10 = false;
                    while (true) {
                        if (i11 >= size2) {
                            break;
                        }
                        ng.e eVar2 = (ng.e) arrayList.get(i11);
                        ah.r0.b bVar = ah.r0.f995a;
                        List listC = ah.r0.c(eVar2);
                        if (listC == null) {
                            listC = Collections.singletonList(eVar2);
                        }
                        if (z10) {
                            List list = listC;
                            Iterator it = list.iterator();
                            if (!it.hasNext()) {
                                throw new NoSuchElementException();
                            }
                            Integer num = ((ng.e) it.next()).q().f900h;
                            int iIntValue2 = num != null ? num.intValue() : NetworkUtil.UNAVAILABLE;
                            while (it.hasNext()) {
                                Integer num2 = ((ng.e) it.next()).q().f900h;
                                int iIntValue3 = num2 != null ? num2.intValue() : NetworkUtil.UNAVAILABLE;
                                if (iIntValue2 > iIntValue3) {
                                    iIntValue2 = iIntValue3;
                                }
                            }
                            if (iIntValue2 < i11 + 1) {
                                Iterator it2 = list.iterator();
                                while (it2.hasNext()) {
                                    ah.m1 m1VarQ = ((ng.e) it2.next()).q();
                                    m1VarQ.getClass();
                                    m1VarQ.f900h = Integer.valueOf(iIntValue2 + 1);
                                    cc.r rVar = cc.r.f5602a;
                                    ah.e2.f761a.getClass();
                                    ah.v1 v1Var = ah.e2.f769i;
                                    v1Var.getClass();
                                    cc.n nVar2 = ag.g0.f588c;
                                    v1Var.f1057f.a();
                                }
                            }
                        } else {
                            List list2 = listC;
                            Iterator it3 = list2.iterator();
                            if (!it3.hasNext()) {
                                throw new NoSuchElementException();
                            }
                            Integer num3 = ((ng.e) it3.next()).q().f900h;
                            int iIntValue4 = num3 != null ? num3.intValue() : NetworkUtil.UNAVAILABLE;
                            while (it3.hasNext()) {
                                Integer num4 = ((ng.e) it3.next()).q().f900h;
                                int iIntValue5 = num4 != null ? num4.intValue() : NetworkUtil.UNAVAILABLE;
                                if (iIntValue4 > iIntValue5) {
                                    iIntValue4 = iIntValue5;
                                }
                            }
                            int i12 = i11 + 1;
                            if (iIntValue4 != i12) {
                                Iterator it4 = list2.iterator();
                                while (it4.hasNext()) {
                                    ah.m1 m1VarQ2 = ((ng.e) it4.next()).q();
                                    m1VarQ2.getClass();
                                    m1VarQ2.f900h = Integer.valueOf(i12);
                                    cc.r rVar2 = cc.r.f5602a;
                                    ah.e2.f761a.getClass();
                                    ah.v1 v1Var2 = ah.e2.f769i;
                                    v1Var2.getClass();
                                    cc.n nVar3 = ag.g0.f588c;
                                    v1Var2.f1057f.a();
                                }
                            }
                            if (kotlin.jvm.internal.l.a(eVar2, eVar)) {
                                z10 = true;
                            }
                        }
                        i11++;
                    }
                } else if (obj3 instanceof ng.c) {
                    ah.e2.f761a.getClass();
                    ng.c cVar = (ng.c) obj3;
                    ah.e2.f769i.getClass();
                    int size3 = arrayList.size();
                    boolean z11 = false;
                    while (i11 < size3) {
                        ng.c cVar2 = (ng.c) arrayList.get(i11);
                        if (z11) {
                            ah.r rVarP = cVar2.p();
                            Integer num5 = rVarP.f991e;
                            if (num5 != null && num5.intValue() < i11 + 1) {
                                rVarP.f991e = Integer.valueOf(num5.intValue() + 1);
                                cc.r rVar3 = cc.r.f5602a;
                                ah.e2.f761a.getClass();
                                ah.e2.f769i.m();
                            }
                        } else {
                            ah.r rVarP2 = cVar2.p();
                            rVarP2.getClass();
                            rVarP2.f991e = Integer.valueOf(i11 + 1);
                            cc.r rVar4 = cc.r.f5602a;
                            ah.e2.f761a.getClass();
                            ah.e2.f769i.m();
                            if (cVar2.equals(cVar)) {
                                z11 = true;
                            }
                        }
                        i11++;
                    }
                }
                cc.j<? extends ng.c, ng.e> jVar = p3Var.f33098n;
                p3.h(p3Var, (ng.c) jVar.f5588a, (ng.e) jVar.f5589b, obj3, null, 24);
                return cc.r.f5602a;
            default:
                JsonReader jsonReader = (JsonReader) this.f33070c;
                String str = (String) obj2;
                String str2 = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(81222126534656L, strArr);
                if (kotlin.jvm.internal.l.a(str2, ah.a.f(81243601371136L, strArr))) {
                    cc.n nVar4 = ag.k.f605a;
                    ag.k.a(jsonReader, new oh.h(jsonReader, this.f33069b, str, str2, 1));
                } else {
                    jsonReader.skipValue();
                }
                return cc.r.f5602a;
        }
    }
}
