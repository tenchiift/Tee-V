package th;

import ah.w0;
import android.app.Activity;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b extends c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f34472i;

    public b(Activity activity, w0 w0Var) {
        super(activity, w0Var);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        this.f34472i = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_tv_series);
    }

    @Override // th.c
    public final String i() {
        return this.f34472i;
    }

    @Override // th.c
    public final void r(ArrayList<Object> arrayList) {
        c.n(arrayList);
    }
}
