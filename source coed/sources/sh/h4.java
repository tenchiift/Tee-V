package sh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class h4 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f32891e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final dh.i f32892f;

    public h4(boolean z10, dh.i iVar) {
        super(8);
        this.f32891e = z10;
        this.f32892f = iVar;
    }

    @Override // sh.d
    public final boolean b() {
        return false;
    }

    @Override // sh.d
    public final int h() {
        return this.f32891e ? R.layout.bottom_sheet_grid_l : R.layout.bottom_sheet_grid;
    }

    @Override // sh.d
    public final int k() {
        boolean z10 = vh.m1.f35931a;
        return vh.m1.y(null) ? R.id.click_catcher : R.id.content_wrapper;
    }

    @Override // sh.d
    public final void m(Activity activity) {
        super.m(activity);
        this.f32892f.invoke();
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        w4Var.show();
    }

    @Override // sh.d
    public final int n() {
        return R.layout.bottom_sheet_vertical;
    }
}
