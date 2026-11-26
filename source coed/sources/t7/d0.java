package t7;

import android.app.PendingIntent;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.util.Log;
import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends g8.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ a f34336a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(a aVar, Looper looper) {
        super(looper);
        this.f34336a = aVar;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        Boolean bool;
        if (this.f34336a.f34314w.get() != message.arg1) {
            int i10 = message.what;
            if (i10 == 2 || i10 == 1 || i10 == 7) {
                e0 e0Var = (e0) message.obj;
                e0Var.getClass();
                e0Var.c();
                return;
            }
            return;
        }
        int i11 = message.what;
        if ((i11 == 1 || i11 == 7 || i11 == 4 || i11 == 5) && !this.f34336a.c()) {
            e0 e0Var2 = (e0) message.obj;
            e0Var2.getClass();
            e0Var2.c();
            return;
        }
        int i12 = message.what;
        if (i12 == 4) {
            this.f34336a.f34312t = new ConnectionResult(message.arg2);
            a aVar = this.f34336a;
            if (!aVar.u && !TextUtils.isEmpty(aVar.w()) && !TextUtils.isEmpty(null)) {
                try {
                    Class.forName(aVar.w());
                    a aVar2 = this.f34336a;
                    if (!aVar2.u) {
                        aVar2.E(3, null);
                        return;
                    }
                } catch (ClassNotFoundException unused) {
                }
            }
            ConnectionResult connectionResult = this.f34336a.f34312t;
            if (connectionResult == null) {
                connectionResult = new ConnectionResult(8);
            }
            this.f34336a.j.a(connectionResult);
            this.f34336a.z(connectionResult);
            return;
        }
        if (i12 == 5) {
            ConnectionResult connectionResult2 = this.f34336a.f34312t;
            if (connectionResult2 == null) {
                connectionResult2 = new ConnectionResult(8);
            }
            this.f34336a.j.a(connectionResult2);
            this.f34336a.z(connectionResult2);
            return;
        }
        if (i12 == 3) {
            Object obj = message.obj;
            ConnectionResult connectionResult3 = new ConnectionResult(message.arg2, obj instanceof PendingIntent ? (PendingIntent) obj : null);
            this.f34336a.j.a(connectionResult3);
            this.f34336a.z(connectionResult3);
            return;
        }
        if (i12 == 6) {
            this.f34336a.E(5, null);
            a.InterfaceC0363a interfaceC0363a = this.f34336a.f34307o;
            if (interfaceC0363a != null) {
                ((p) interfaceC0363a).f34371a.U0(message.arg2);
            }
            System.currentTimeMillis();
            a.D(this.f34336a, 5, 1, null);
            return;
        }
        if (i12 == 2 && !this.f34336a.m()) {
            e0 e0Var3 = (e0) message.obj;
            e0Var3.getClass();
            e0Var3.c();
            return;
        }
        int i13 = message.what;
        if (i13 != 2 && i13 != 1 && i13 != 7) {
            StringBuilder sb2 = new StringBuilder(45);
            sb2.append("Don't know how to handle message: ");
            sb2.append(i13);
            Log.wtf("GmsClient", sb2.toString(), new Exception());
            return;
        }
        e0 e0Var4 = (e0) message.obj;
        synchronized (e0Var4) {
            try {
                bool = e0Var4.f34337a;
                if (e0Var4.f34338b) {
                    String string = e0Var4.toString();
                    StringBuilder sb3 = new StringBuilder(string.length() + 47);
                    sb3.append("Callback proxy ");
                    sb3.append(string);
                    sb3.append(" being reused. This is not safe.");
                    Log.w("GmsClient", sb3.toString());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (bool != null) {
            e0Var4.a();
        }
        synchronized (e0Var4) {
            e0Var4.f34338b = true;
        }
        e0Var4.c();
    }
}
