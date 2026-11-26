package j7;

import android.os.RemoteException;
import com.google.android.gms.common.ConnectionResult;
import i7.w0;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends w0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f25597a;

    public /* synthetic */ f0(c cVar) {
        this.f25597a = cVar;
    }

    @Override // i7.w0
    public final void a() {
        c cVar = this.f25597a;
        o0 o0Var = cVar.f25585e;
        if (o0Var == null) {
            return;
        }
        try {
            k7.d dVar = cVar.f25589i;
            if (dVar != null) {
                dVar.v();
            }
            o0Var.l1();
        } catch (RemoteException unused) {
            c.f25582m.b("Unable to call %s on %s.", "onConnected", o0.class.getSimpleName());
        }
    }

    @Override // i7.w0
    public final void b(int i10) {
        o0 o0Var = this.f25597a.f25585e;
        if (o0Var == null) {
            return;
        }
        try {
            o0Var.Q0(new ConnectionResult(i10));
        } catch (RemoteException unused) {
            c.f25582m.b("Unable to call %s on %s.", "onConnectionFailed", o0.class.getSimpleName());
        }
    }

    @Override // i7.w0
    public final void c(int i10) {
        o0 o0Var = this.f25597a.f25585e;
        if (o0Var == null) {
            return;
        }
        try {
            o0Var.l(i10);
        } catch (RemoteException unused) {
            c.f25582m.b("Unable to call %s on %s.", "onConnectionSuspended", o0.class.getSimpleName());
        }
    }

    @Override // i7.w0
    public final void d(int i10) {
        o0 o0Var = this.f25597a.f25585e;
        if (o0Var == null) {
            return;
        }
        try {
            o0Var.Q0(new ConnectionResult(i10));
        } catch (RemoteException unused) {
            c.f25582m.b("Unable to call %s on %s.", "onDisconnected", o0.class.getSimpleName());
        }
    }
}
