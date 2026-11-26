package ig;

import ag.g0;
import android.widget.Toast;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h f24584a;

    public g(h hVar) {
        this.f24584a = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            Toast.makeText(this.f24584a.f24585a, ah.a.f(481036337152L, xa.i.f36807a), 1).show();
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
