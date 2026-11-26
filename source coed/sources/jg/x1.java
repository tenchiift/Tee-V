package jg;

import ah.e2;
import ah.p2;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class x1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25807a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25808b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Comparable f25809c;

    public /* synthetic */ x1(Object obj, Comparable comparable, int i10) {
        this.f25807a = i10;
        this.f25808b = obj;
        this.f25809c = comparable;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f25807a) {
            case 0:
                ((studio.scillarium.ottnavigator.i) this.f25808b).f33616b.k((jh.j) this.f25809c, false, false);
                break;
            default:
                ArrayList arrayList = (ArrayList) this.f25808b;
                String str = (String) this.f25809c;
                if (arrayList.contains(str)) {
                    arrayList.remove(str);
                } else {
                    arrayList.add(str);
                }
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                String strH0 = dc.s.h0(arrayList, ",", null, null, null, 62);
                p2Var.getClass();
                cg.k.l(am.bo, strH0);
                studio.scillarium.ottnavigator.a.f33451d.j(arrayList);
                break;
        }
        return cc.r.f5602a;
    }
}
