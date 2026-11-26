package com.google.android.gms.common.api.internal;

import android.util.Log;
import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ConnectionResult f10700a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ d0 f10701b;

    public c0(d0 d0Var, ConnectionResult connectionResult) {
        this.f10701b = d0Var;
        this.f10700a = connectionResult;
    }

    @Override // java.lang.Runnable
    public final void run() {
        com.google.android.gms.common.internal.b bVar;
        d0 d0Var = this.f10701b;
        r7.a.e eVar = d0Var.f10702a;
        a0 a0Var = (a0) d0Var.f10707f.j.get(d0Var.f10703b);
        if (a0Var == null) {
            return;
        }
        ConnectionResult connectionResult = this.f10700a;
        if (connectionResult.f10645b != 0) {
            a0Var.n(connectionResult, null);
            return;
        }
        d0Var.f10706e = true;
        if (eVar.f()) {
            if (!d0Var.f10706e || (bVar = d0Var.f10704c) == null) {
                return;
            }
            eVar.j(bVar, d0Var.f10705d);
            return;
        }
        try {
            eVar.j(null, eVar.i());
        } catch (SecurityException e10) {
            Log.e("GoogleApiManager", "Failed to get service from broker. ", e10);
            eVar.a("Failed to get service from broker.");
            a0Var.n(new ConnectionResult(10), null);
        }
    }
}
