package j7;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.internal.cast.a4;
import com.google.android.gms.internal.cast.e7;

/* JADX INFO: loaded from: classes.dex */
public abstract class f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final o7.b f25595b = new o7.b("Session");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s f25596a;

    public f(@RecentlyNonNull Context context, @RecentlyNonNull String str, @RecentlyNonNull String str2) {
        s sVarP0;
        try {
            sVarP0 = a4.a(context).p0(str, str2, new y(this));
        } catch (RemoteException | x unused) {
            a4.f10897a.b("Unable to call %s on %s.", "newSessionImpl", e7.class.getSimpleName());
            sVarP0 = null;
        }
        this.f25596a = sVarP0;
    }

    public abstract void a(boolean z10);

    public long b() {
        t7.g.b("Must be called from the main thread.");
        return 0L;
    }

    public final boolean c() {
        t7.g.b("Must be called from the main thread.");
        s sVar = this.f25596a;
        if (sVar != null) {
            try {
                return sVar.n0();
            } catch (RemoteException unused) {
                f25595b.b("Unable to call %s on %s.", "isConnected", s.class.getSimpleName());
            }
        }
        return false;
    }

    public void d(@RecentlyNonNull Bundle bundle) {
    }

    public void e(@RecentlyNonNull Bundle bundle) {
    }

    public abstract void f(@RecentlyNonNull Bundle bundle);

    public abstract void g(@RecentlyNonNull Bundle bundle);

    public void h(@RecentlyNonNull Bundle bundle) {
    }
}
