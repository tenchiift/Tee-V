package th;

import ah.e2;
import ah.i0;
import ah.k5;
import android.app.Activity;
import cc.r;
import cg.v;
import java.util.ArrayList;
import kg.g3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class p extends c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f34534i;

    public p(Activity activity, pc.a<r> aVar) {
        super(activity, aVar);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        this.f34534i = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels);
    }

    @Override // th.c
    public final String i() {
        return this.f34534i;
    }

    @Override // th.c
    public final void r(ArrayList<Object> arrayList) {
        g3.f26686i.getClass();
        boolean zK = g3.a.k();
        for (v.a aVar : k5.b(null)) {
            byte b10 = aVar.f5912b;
            fg.c cVar = aVar.f5916f;
            if (b10 == 1 || b10 == 2) {
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, cVar.f22876i);
                if (eVarH != null && (zK || !eVarH.r())) {
                    arrayList.add(new ng.h(cVar));
                }
            }
        }
    }
}
