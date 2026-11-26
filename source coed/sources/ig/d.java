package ig;

import ag.g0;
import android.widget.Toast;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h f24580a;

    public d(h hVar) {
        this.f24580a = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            Toast.makeText(this.f24580a.f24585a, ah.a.f(390842023936L, xa.i.f36807a), 0).show();
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
