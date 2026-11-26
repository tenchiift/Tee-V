package sh;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33276a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f33277b;

    public /* synthetic */ s2(Object obj, int i10) {
        this.f33276a = i10;
        this.f33277b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f33276a) {
            case 0:
                ((r2) this.f33277b).c("live", true);
                break;
            default:
                ((th.m) this.f33277b).f34518b.d();
                break;
        }
    }
}
