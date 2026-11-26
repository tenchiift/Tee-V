package oh;

import android.view.View;
import java.io.IOException;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30572a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30573b;

    public /* synthetic */ q2(Object obj, int i10) {
        this.f30572a = i10;
        this.f30573b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws IOException {
        switch (this.f30572a) {
            case 0:
                ((ah.u2) this.f30573b).invoke(view);
                break;
            case 1:
                ((sh.n2) this.f30573b).p();
                break;
            default:
                ((uh.g) this.f30573b).a();
                break;
        }
    }
}
