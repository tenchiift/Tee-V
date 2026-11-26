package t7;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;

/* JADX INFO: loaded from: classes.dex */
public final class g0 implements ServiceConnection {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34344a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a f34345b;

    public g0(a aVar, int i10) {
        this.f34345b = aVar;
        this.f34344a = i10;
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        a aVar = this.f34345b;
        if (iBinder == null) {
            a.C(aVar);
            return;
        }
        synchronized (aVar.f34301h) {
            try {
                a aVar2 = this.f34345b;
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.common.internal.IGmsServiceBroker");
                aVar2.f34302i = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof e)) ? new a0(iBinder) : (e) iInterfaceQueryLocalInterface;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        a aVar3 = this.f34345b;
        int i10 = this.f34344a;
        d0 d0Var = aVar3.f34299f;
        d0Var.sendMessage(d0Var.obtainMessage(7, i10, -1, new i0(aVar3, 0)));
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        a aVar;
        synchronized (this.f34345b.f34301h) {
            aVar = this.f34345b;
            aVar.f34302i = null;
        }
        d0 d0Var = aVar.f34299f;
        d0Var.sendMessage(d0Var.obtainMessage(6, this.f34344a, 1));
    }
}
