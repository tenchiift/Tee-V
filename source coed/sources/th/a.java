package th;

import ah.l4;
import ah.y2;
import android.app.Activity;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class a extends c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f34471i = 0;
    public final String j;

    public a(Activity activity, l4 l4Var) {
        super(activity, l4Var);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        this.j = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_movies);
    }

    public a(Activity activity, y2 y2Var) {
        super(activity, y2Var);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        this.j = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue);
    }

    @Override // th.c
    public final String i() {
        switch (this.f34471i) {
            case 0:
                break;
        }
        return this.j;
    }

    @Override // th.c
    public final void r(ArrayList arrayList) {
        switch (this.f34471i) {
            case 0:
                c.m(arrayList);
                break;
            default:
                arrayList.addAll(ah.k.f868a.c());
                break;
        }
    }
}
