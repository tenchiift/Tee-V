package ad;

import android.os.Looper;
import ed.q;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements q {
    @Override // ed.q
    public final f a() {
        Looper mainLooper = Looper.getMainLooper();
        if (mainLooper != null) {
            return new f(h.a(mainLooper), false);
        }
        throw new IllegalStateException("The main looper is not available");
    }
}
