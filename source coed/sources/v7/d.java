package v7;

import android.content.Context;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.internal.a0;
import t7.i;

/* JADX INFO: loaded from: classes.dex */
public final class d extends t7.c {
    public final i A;

    public d(Context context, Looper looper, t7.b bVar, i iVar, a0 a0Var, a0 a0Var2) {
        super(context, looper, 270, bVar, a0Var, a0Var2);
        this.A = iVar;
    }

    @Override // t7.a, r7.a.e
    public final int n() {
        return 203400000;
    }

    @Override // t7.a
    public final IInterface q(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.common.internal.service.IClientTelemetryService");
        return iInterfaceQueryLocalInterface instanceof a ? (a) iInterfaceQueryLocalInterface : new a(iBinder, "com.google.android.gms.common.internal.service.IClientTelemetryService");
    }

    @Override // t7.a
    public final Feature[] s() {
        return f8.d.f22780b;
    }

    @Override // t7.a
    public final Bundle u() {
        this.A.getClass();
        return new Bundle();
    }

    @Override // t7.a
    public final String w() {
        return "com.google.android.gms.common.internal.service.IClientTelemetryService";
    }

    @Override // t7.a
    public final String x() {
        return "com.google.android.gms.common.telemetry.service.START";
    }

    @Override // t7.a
    public final boolean y() {
        return true;
    }
}
