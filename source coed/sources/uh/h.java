package uh;

import ag.g0;
import ag.h0;
import ah.e2;
import cc.n;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class h {
    public static List a(ng.e eVar, long j, long j10) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        if (!studio.scillarium.ottnavigator.b.a.a().l()) {
            n nVar = g0.f588c;
            long jCurrentTimeMillis = (System.currentTimeMillis() + g0.f586a) - h0.s(4);
            if (j > h0.s(10) + System.currentTimeMillis() + g0.f586a || jCurrentTimeMillis > j) {
                long j11 = 1000;
                ng.h hVar = new ng.h((int) (j / j11), studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), (int) ((h0.s(2) + j) / j11), eVar.f29043a);
                hVar.f29070g = 6;
                return Collections.singletonList(hVar);
            }
        }
        ArrayList arrayList = new ArrayList();
        e2.f761a.getClass();
        e2.f766f.k(arrayList, eVar, j, j10, false);
        if (arrayList.isEmpty()) {
            long j12 = 1000;
            ng.h hVar2 = new ng.h((int) (j / j12), studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_teleguide), (int) ((h0.s(2) + j) / j12), eVar.f29043a);
            hVar2.f29070g = 6;
            arrayList.add(hVar2);
        }
        return arrayList;
    }
}
