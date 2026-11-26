package oh;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30474a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30475b;

    public /* synthetic */ o2(Object obj, int i10) {
        this.f30474a = i10;
        this.f30475b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f30474a) {
            case 0:
                ((s2) this.f30475b).Z();
                break;
            case 1:
                ((sh.n) this.f30475b).d();
                break;
            default:
                ((uh.g) this.f30475b).j();
                break;
        }
    }
}
