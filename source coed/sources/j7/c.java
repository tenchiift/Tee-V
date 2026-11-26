package j7;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.RemoteException;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.session.MediaSessionCompat;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.cast.framework.CastOptions;
import com.google.android.gms.cast.framework.media.CastMediaOptions;
import com.google.android.gms.cast.framework.media.NotificationOptions;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.internal.u0;
import com.google.android.gms.internal.cast.a4;
import com.google.android.gms.internal.cast.e7;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.io.IOException;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class c extends f {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final o7.b f25582m = new o7.b("CastSession");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f25583c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashSet f25584d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final o0 f25585e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final CastOptions f25586f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final l7.i f25587g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i7.c0 f25588h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k7.d f25589i;
    public CastDevice j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public i7.a.InterfaceC0246a f25590k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public com.google.android.gms.internal.cast.i f25591l;

    public c(Context context, String str, String str2, CastOptions castOptions, l7.i iVar) {
        z7.a aVarG;
        super(context, str, str2);
        this.f25584d = new HashSet();
        this.f25583c = context.getApplicationContext();
        this.f25586f = castOptions;
        this.f25587g = iVar;
        s sVar = this.f25596a;
        o0 o0VarA0 = null;
        if (sVar != null) {
            try {
                aVarG = sVar.g();
            } catch (RemoteException unused) {
                f.f25595b.b("Unable to call %s on %s.", "getWrappedObject", s.class.getSimpleName());
                aVarG = null;
            }
        } else {
            aVarG = null;
        }
        d0 d0Var = new d0(this);
        o7.b bVar = a4.f10897a;
        if (aVarG != null) {
            try {
                o0VarA0 = a4.a(context).A0(castOptions, aVarG, d0Var);
            } catch (RemoteException | x unused2) {
                a4.f10897a.b("Unable to call %s on %s.", "newCastSessionImpl", e7.class.getSimpleName());
            }
        }
        this.f25585e = o0VarA0;
    }

    public static void k(c cVar, int i10) {
        l7.i iVar = cVar.f25587g;
        if (iVar.f27522l) {
            iVar.f27522l = false;
            k7.d dVar = iVar.f27520i;
            if (dVar != null) {
                t7.g.b("Must be called from the main thread.");
                dVar.f26338g.remove(iVar);
            }
            iVar.f27514c.e1(null);
            l7.b bVar = iVar.f27516e;
            bVar.b();
            bVar.f27504e = null;
            l7.b bVar2 = iVar.f27517f;
            if (bVar2 != null) {
                bVar2.b();
                bVar2.f27504e = null;
            }
            MediaSessionCompat mediaSessionCompat = iVar.f27521k;
            if (mediaSessionCompat != null) {
                mediaSessionCompat.f1180a.f1197a.setSessionActivity(null);
                iVar.f27521k.e(null, null);
                iVar.f27521k.f(new MediaMetadataCompat(new Bundle()));
                iVar.o(0, null);
                iVar.f27521k.d(false);
                iVar.f27521k.c();
                iVar.f27521k = null;
            }
            iVar.f27520i = null;
            iVar.j = null;
            iVar.k();
            if (i10 == 0) {
                iVar.m();
            }
        }
        i7.c0 c0Var = cVar.f25588h;
        if (c0Var != null) {
            com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
            aVarA.f10763a = i7.o.f24457a;
            aVarA.f10766d = 8403;
            c0Var.c(1, aVarA.a());
            c0Var.h();
            c0Var.f(c0Var.j);
            cVar.f25588h = null;
        }
        cVar.j = null;
        k7.d dVar2 = cVar.f25589i;
        if (dVar2 != null) {
            dVar2.w(null);
            cVar.f25589i = null;
        }
    }

    public static void l(c cVar, String str, Task task) {
        o7.b bVar = f25582m;
        o0 o0Var = cVar.f25585e;
        if (o0Var == null) {
            return;
        }
        try {
            if (task.isSuccessful()) {
                i7.a.InterfaceC0246a interfaceC0246a = (i7.a.InterfaceC0246a) task.getResult();
                cVar.f25590k = interfaceC0246a;
                if (interfaceC0246a.getStatus() != null) {
                    if (interfaceC0246a.getStatus().f10663b <= 0) {
                        bVar.a("%s() -> success result", str);
                        k7.d dVar = new k7.d(new o7.n());
                        cVar.f25589i = dVar;
                        dVar.w(cVar.f25588h);
                        cVar.f25589i.v();
                        l7.i iVar = cVar.f25587g;
                        k7.d dVar2 = cVar.f25589i;
                        t7.g.b("Must be called from the main thread.");
                        iVar.c(dVar2, cVar.j);
                        ApplicationMetadata applicationMetadataE = interfaceC0246a.e();
                        t7.g.f(applicationMetadataE);
                        String strC = interfaceC0246a.c();
                        String sessionId = interfaceC0246a.getSessionId();
                        t7.g.f(sessionId);
                        o0Var.i1(applicationMetadataE, strC, sessionId, interfaceC0246a.a());
                        return;
                    }
                }
                if (interfaceC0246a.getStatus() != null) {
                    bVar.a("%s() -> failure result", str);
                    o0Var.c(interfaceC0246a.getStatus().f10663b);
                    return;
                }
            } else {
                Exception exception = task.getException();
                if (exception instanceof r7.b) {
                    o0Var.c(((r7.b) exception).f32102a.f10663b);
                    return;
                }
            }
            o0Var.c(2476);
        } catch (RemoteException unused) {
            bVar.b("Unable to call %s on %s.", "methods", o0.class.getSimpleName());
        }
    }

    @Override // j7.f
    public final void a(boolean z10) {
        int i10;
        c cVarC;
        o0 o0Var = this.f25585e;
        if (o0Var != null) {
            try {
                o0Var.B(z10);
            } catch (RemoteException unused) {
                f25582m.b("Unable to call %s on %s.", "disconnectFromDevice", o0.class.getSimpleName());
            }
            s sVar = this.f25596a;
            if (sVar != null) {
                try {
                    sVar.J0(0);
                } catch (RemoteException unused2) {
                    f.f25595b.b("Unable to call %s on %s.", "notifySessionEnded", s.class.getSimpleName());
                }
            }
            com.google.android.gms.internal.cast.i iVar = this.f25591l;
            if (iVar == null || (i10 = iVar.f11018b) == 0 || iVar.f11021e == null) {
                return;
            }
            com.google.android.gms.internal.cast.i.f11016f.a("notify transferred with type = %d, sessionState = %s", Integer.valueOf(i10), iVar.f11021e);
            Iterator it = new HashSet(iVar.f11017a).iterator();
            while (it.hasNext()) {
                ((j) it.next()).getClass();
            }
            iVar.f11018b = 0;
            iVar.f11021e = null;
            g gVar = iVar.f11019c;
            if (gVar == null || (cVarC = gVar.c()) == null) {
                return;
            }
            cVarC.f25591l = null;
        }
    }

    @Override // j7.f
    public final long b() {
        t7.g.b("Must be called from the main thread.");
        k7.d dVar = this.f25589i;
        if (dVar == null) {
            return 0L;
        }
        return dVar.i() - this.f25589i.d();
    }

    @Override // j7.f
    public final void d(@RecentlyNonNull Bundle bundle) {
        this.j = CastDevice.f(bundle);
    }

    @Override // j7.f
    public final void e(@RecentlyNonNull Bundle bundle) {
        this.j = CastDevice.f(bundle);
    }

    @Override // j7.f
    public final void f(@RecentlyNonNull Bundle bundle) {
        m(bundle);
    }

    @Override // j7.f
    public final void g(@RecentlyNonNull Bundle bundle) {
        m(bundle);
    }

    @Override // j7.f
    public final void h(@RecentlyNonNull Bundle bundle) {
        this.j = CastDevice.f(bundle);
    }

    @RecentlyNullable
    public final k7.d i() {
        t7.g.b("Must be called from the main thread.");
        return this.f25589i;
    }

    public final void j(boolean z10) throws IllegalStateException, IOException {
        t7.g.b("Must be called from the main thread.");
        i7.c0 c0Var = this.f25588h;
        if (c0Var != null) {
            com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
            aVarA.f10763a = new androidx.mediarouter.media.r(c0Var, z10);
            aVarA.f10766d = 8412;
            c0Var.c(1, aVarA.a());
        }
    }

    public final void m(Bundle bundle) {
        boolean zS1;
        CastDevice castDeviceF = CastDevice.f(bundle);
        this.j = castDeviceF;
        if (castDeviceF == null) {
            t7.g.b("Must be called from the main thread.");
            s sVar = this.f25596a;
            if (sVar != null) {
                try {
                    zS1 = sVar.s1();
                } catch (RemoteException unused) {
                    f.f25595b.b("Unable to call %s on %s.", "isResuming", s.class.getSimpleName());
                    zS1 = false;
                }
            } else {
                zS1 = false;
            }
            if (zS1) {
                s sVar2 = this.f25596a;
                if (sVar2 != null) {
                    try {
                        sVar2.l(2153);
                        return;
                    } catch (RemoteException unused2) {
                        f.f25595b.b("Unable to call %s on %s.", "notifyFailedToResumeSession", s.class.getSimpleName());
                        return;
                    }
                }
                return;
            }
            s sVar3 = this.f25596a;
            if (sVar3 != null) {
                try {
                    sVar3.o(2151);
                    return;
                } catch (RemoteException unused3) {
                    f.f25595b.b("Unable to call %s on %s.", "notifyFailedToStartSession", s.class.getSimpleName());
                    return;
                }
            }
            return;
        }
        i7.c0 c0Var = this.f25588h;
        if (c0Var != null) {
            com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
            aVarA.f10763a = i7.o.f24457a;
            aVarA.f10766d = 8403;
            c0Var.c(1, aVarA.a());
            c0Var.h();
            c0Var.f(c0Var.j);
            this.f25588h = null;
        }
        f25582m.a("Acquiring a connection to Google Play Services for %s", this.j);
        CastDevice castDevice = this.j;
        t7.g.f(castDevice);
        Bundle bundle2 = new Bundle();
        CastOptions castOptions = this.f25586f;
        CastMediaOptions castMediaOptions = castOptions == null ? null : castOptions.f10519f;
        NotificationOptions notificationOptions = castMediaOptions != null ? castMediaOptions.f10543d : null;
        boolean z10 = castMediaOptions != null && castMediaOptions.f10544e;
        Intent intent = new Intent(this.f25583c, (Class<?>) androidx.mediarouter.media.o0.class);
        intent.setPackage(this.f25583c.getPackageName());
        boolean z11 = !this.f25583c.getPackageManager().queryBroadcastReceivers(intent, 0).isEmpty();
        bundle2.putBoolean("com.google.android.gms.cast.EXTRA_CAST_FRAMEWORK_NOTIFICATION_ENABLED", notificationOptions != null);
        bundle2.putBoolean("com.google.android.gms.cast.EXTRA_CAST_REMOTE_CONTROL_NOTIFICATION_ENABLED", z10);
        bundle2.putBoolean("com.google.android.gms.cast.EXTRA_CAST_ALWAYS_FOLLOW_SESSION_ENABLED", z11);
        e0 e0Var = new e0(this);
        i7.a.b.C0247a c0247a = new i7.a.b.C0247a();
        c0247a.f24421a = castDevice;
        c0247a.f24422b = e0Var;
        c0247a.f24423c = bundle2;
        i7.a.b bVar = new i7.a.b(c0247a);
        Context context = this.f25583c;
        int i10 = i7.a.f24416a;
        i7.c0 c0Var2 = new i7.c0(context, bVar);
        c0Var2.D.add(new f0(this));
        this.f25588h = c0Var2;
        com.google.android.gms.common.api.internal.h hVarB = c0Var2.b(c0Var2.j);
        com.google.android.gms.common.api.internal.k kVar = new com.google.android.gms.common.api.internal.k();
        cd.a0 a0Var = new cd.a0(c0Var2);
        i7.n nVar = i7.n.f24456a;
        kVar.f10754c = hVarB;
        kVar.f10752a = a0Var;
        kVar.f10753b = nVar;
        kVar.f10755d = new Feature[]{i7.m.f24451a};
        kVar.f10756e = 8428;
        com.google.android.gms.common.api.internal.h.a<L> aVar = hVarB.f10736a;
        t7.g.g(aVar, "Key must not be null");
        com.google.android.gms.common.api.internal.h<L> hVar = kVar.f10754c;
        Feature[] featureArr = kVar.f10755d;
        int i11 = kVar.f10756e;
        com.google.android.gms.common.api.internal.m0 m0Var = new com.google.android.gms.common.api.internal.m0(kVar, hVar, featureArr, i11);
        com.google.android.gms.common.api.internal.n0 n0Var = new com.google.android.gms.common.api.internal.n0(kVar, aVar);
        t7.g.g(hVar.f10736a, "Listener has already been released.");
        com.google.android.gms.common.api.internal.e eVar = c0Var2.f32111i;
        eVar.getClass();
        TaskCompletionSource taskCompletionSource = new TaskCompletionSource();
        eVar.e(taskCompletionSource, i11, c0Var2);
        u0 u0Var = new u0(new com.google.android.gms.common.api.internal.k0(m0Var, n0Var), taskCompletionSource);
        f8.f fVar = eVar.f10724m;
        fVar.sendMessage(fVar.obtainMessage(8, new com.google.android.gms.common.api.internal.j0(u0Var, eVar.f10721i.get(), c0Var2)));
        taskCompletionSource.getTask();
    }
}
