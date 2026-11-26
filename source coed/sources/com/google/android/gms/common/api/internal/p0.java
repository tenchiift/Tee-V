package com.google.android.gms.common.api.internal;

import android.os.IBinder;
import android.os.IInterface;
import android.util.Log;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.zav;
import com.google.android.gms.signin.internal.zak;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class p0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ zak f10773a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ q0 f10774b;

    public p0(q0 q0Var, zak zakVar) {
        this.f10774b = q0Var;
        this.f10773a = zakVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        com.google.android.gms.common.internal.b cVar;
        zak zakVar = this.f10773a;
        ConnectionResult connectionResult = zakVar.f11267b;
        int i10 = connectionResult.f10645b;
        q0 q0Var = this.f10774b;
        if (i10 == 0) {
            zav zavVar = zakVar.f11268c;
            t7.g.f(zavVar);
            ConnectionResult connectionResult2 = zavVar.f10852c;
            if (connectionResult2.f10645b != 0) {
                Log.wtf("SignInCoordinator", "Sign-in succeeded with resolve account failure: ".concat(String.valueOf(connectionResult2)), new Exception());
                q0Var.f10784g.b(connectionResult2);
                q0Var.f10783f.l();
                return;
            }
            d0 d0Var = q0Var.f10784g;
            IBinder iBinder = zavVar.f10851b;
            if (iBinder == null) {
                cVar = null;
            } else {
                int i11 = com.google.android.gms.common.internal.b.a.f10845a;
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.common.internal.IAccountAccessor");
                cVar = iInterfaceQueryLocalInterface instanceof com.google.android.gms.common.internal.b ? (com.google.android.gms.common.internal.b) iInterfaceQueryLocalInterface : new com.google.android.gms.common.internal.c(iBinder, "com.google.android.gms.common.internal.IAccountAccessor");
            }
            Set<Scope> set = q0Var.f10781d;
            d0Var.getClass();
            if (cVar == null || set == null) {
                Log.wtf("GoogleApiManager", "Received null response from onSignInSuccess", new Exception());
                d0Var.b(new ConnectionResult(4));
            } else {
                d0Var.f10704c = cVar;
                d0Var.f10705d = set;
                if (d0Var.f10706e) {
                    d0Var.f10702a.j(cVar, set);
                }
            }
        } else {
            q0Var.f10784g.b(connectionResult);
        }
        q0Var.f10783f.l();
    }
}
