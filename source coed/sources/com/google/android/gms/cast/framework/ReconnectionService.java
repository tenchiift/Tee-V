package com.google.android.gms.cast.framework;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import android.os.RemoteException;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.internal.cast.a4;
import com.google.android.gms.internal.cast.e7;
import j7.g;
import j7.h0;
import j7.m;
import j7.p;
import j7.u;
import j7.x;
import o7.b;
import z7.a;

/* JADX INFO: loaded from: classes.dex */
public class ReconnectionService extends Service {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f10532b = new b("ReconnectionService");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public p f10533a;

    @Override // android.app.Service
    @RecentlyNullable
    public final IBinder onBind(@RecentlyNonNull Intent intent) {
        p pVar = this.f10533a;
        if (pVar != null) {
            try {
                return pVar.J(intent);
            } catch (RemoteException unused) {
                f10532b.b("Unable to call %s on %s.", "onBind", p.class.getSimpleName());
            }
        }
        return null;
    }

    @Override // android.app.Service
    public final void onCreate() {
        a aVarG;
        a aVarH;
        j7.b bVarC = j7.b.c(this);
        g gVarB = bVarC.b();
        gVarB.getClass();
        p pVarG0 = null;
        try {
            aVarG = gVarB.f25599a.g();
        } catch (RemoteException unused) {
            g.f25598c.b("Unable to call %s on %s.", "getWrappedThis", u.class.getSimpleName());
            aVarG = null;
        }
        t7.g.b("Must be called from the main thread.");
        h0 h0Var = bVarC.f25575d;
        h0Var.getClass();
        try {
            aVarH = h0Var.f25603a.h();
        } catch (RemoteException unused2) {
            h0.f25602b.b("Unable to call %s on %s.", "getWrappedThis", m.class.getSimpleName());
            aVarH = null;
        }
        b bVar = a4.f10897a;
        if (aVarG != null && aVarH != null) {
            try {
                pVarG0 = a4.a(getApplicationContext()).g0(new z7.b(this), aVarG, aVarH);
            } catch (RemoteException | x unused3) {
                a4.f10897a.b("Unable to call %s on %s.", "newReconnectionServiceImpl", e7.class.getSimpleName());
            }
        }
        this.f10533a = pVarG0;
        if (pVarG0 != null) {
            try {
                pVarG0.g();
            } catch (RemoteException unused4) {
                f10532b.b("Unable to call %s on %s.", "onCreate", p.class.getSimpleName());
            }
            super.onCreate();
        }
    }

    @Override // android.app.Service
    public final void onDestroy() {
        p pVar = this.f10533a;
        if (pVar != null) {
            try {
                pVar.q();
            } catch (RemoteException unused) {
                f10532b.b("Unable to call %s on %s.", "onDestroy", p.class.getSimpleName());
            }
            super.onDestroy();
        }
    }

    @Override // android.app.Service
    public final int onStartCommand(@RecentlyNonNull Intent intent, int i10, int i11) {
        p pVar = this.f10533a;
        if (pVar != null) {
            try {
                return pVar.t0(i10, i11, intent);
            } catch (RemoteException unused) {
                f10532b.b("Unable to call %s on %s.", "onStartCommand", p.class.getSimpleName());
            }
        }
        return 2;
    }
}
