package sh;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32764a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f32765b;

    public /* synthetic */ e(Object obj, int i10) {
        this.f32764a = i10;
        this.f32765b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f32764a) {
            case 0:
                ((h) this.f32765b).c();
                break;
            default:
                nh.l lVar = ((i0) this.f32765b).f32898a.f29189a.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(kg.e3.D, null);
                break;
        }
    }
}
