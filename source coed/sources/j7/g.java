package j7;

import android.content.Context;
import android.os.RemoteException;
import android.util.Log;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final o7.b f25598c = new o7.b("SessionManager");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final u f25599a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f25600b;

    public g(u uVar, Context context) {
        this.f25599a = uVar;
        this.f25600b = context;
    }

    public final void a(@RecentlyNonNull h hVar) throws NullPointerException {
        if (hVar == null) {
            throw new NullPointerException("SessionManagerListener can't be null");
        }
        t7.g.b("Must be called from the main thread.");
        try {
            this.f25599a.b1(new z(hVar));
        } catch (RemoteException unused) {
            f25598c.b("Unable to call %s on %s.", "addSessionManagerListener", u.class.getSimpleName());
        }
    }

    public final void b(boolean z10) {
        o7.b bVar = f25598c;
        t7.g.b("Must be called from the main thread.");
        try {
            Log.i(bVar.f29671a, bVar.d("End session for %s", this.f25600b.getPackageName()));
            this.f25599a.z0(z10);
        } catch (RemoteException unused) {
            bVar.b("Unable to call %s on %s.", "endCurrentSession", u.class.getSimpleName());
        }
    }

    @RecentlyNullable
    public final c c() {
        t7.g.b("Must be called from the main thread.");
        f fVarD = d();
        if (fVarD == null || !(fVarD instanceof c)) {
            return null;
        }
        return (c) fVarD;
    }

    @RecentlyNullable
    public final f d() {
        t7.g.b("Must be called from the main thread.");
        try {
            return (f) z7.b.t1(this.f25599a.i());
        } catch (RemoteException unused) {
            f25598c.b("Unable to call %s on %s.", "getWrappedCurrentSession", u.class.getSimpleName());
            return null;
        }
    }

    public final void e(@RecentlyNonNull h hVar) {
        t7.g.b("Must be called from the main thread.");
        if (hVar == null) {
            return;
        }
        try {
            this.f25599a.I(new z(hVar));
        } catch (RemoteException unused) {
            f25598c.b("Unable to call %s on %s.", "removeSessionManagerListener", u.class.getSimpleName());
        }
    }
}
