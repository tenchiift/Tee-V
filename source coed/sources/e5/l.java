package e5;

import android.os.Handler;
import com.applovin.impl.ka;
import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public interface l {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Handler f22214a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final l f22215b;

        public a(Handler handler, l lVar) {
            if (lVar != null) {
                handler.getClass();
            } else {
                handler = null;
            }
            this.f22214a = handler;
            this.f22215b = lVar;
        }

        public final void a(f5.e eVar) {
            synchronized (eVar) {
            }
            Handler handler = this.f22214a;
            if (handler != null) {
                handler.post(new ka(4, this, eVar));
            }
        }
    }

    void D(long j, long j10, String str);

    void N(Format format, f5.h hVar);

    void T(f5.e eVar);

    void U(Exception exc);

    void W(int i10, long j, long j10);

    void a(boolean z10);

    void d(Exception exc);

    void o(String str);

    void y(long j);

    void z(f5.e eVar);
}
