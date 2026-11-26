package androidx.browser.customtabs;

import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import androidx.browser.customtabs.CustomTabsService;
import b.c;
import b.d;
import java.util.ArrayList;
import java.util.NoSuchElementException;
import s.j;
import v.g;

/* JADX INFO: loaded from: classes.dex */
public abstract class CustomTabsService extends Service {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g<IBinder, IBinder.DeathRecipient> f2193a = new g();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f2194b = new a();

    public class a extends d.a {
        public a() {
            attachInterface(this, d.f4330v);
        }

        public static PendingIntent U0(Bundle bundle) {
            if (bundle == null) {
                return null;
            }
            PendingIntent pendingIntent = (PendingIntent) bundle.getParcelable("android.support.customtabs.extra.SESSION_ID");
            bundle.remove("android.support.customtabs.extra.SESSION_ID");
            return pendingIntent;
        }

        @Override // b.d
        public final boolean V0(c cVar, int i10, Uri uri, Bundle bundle) {
            new j(cVar, U0(bundle));
            return CustomTabsService.this.h();
        }

        @Override // b.d
        public final boolean b(s.c cVar) {
            return e1(cVar, null);
        }

        public final boolean e1(c cVar, PendingIntent pendingIntent) {
            final j jVar = new j(cVar, pendingIntent);
            try {
                IBinder.DeathRecipient deathRecipient = new IBinder.DeathRecipient() { // from class: s.f
                    @Override // android.os.IBinder.DeathRecipient
                    public final void binderDied() {
                        CustomTabsService.a aVar = this.f32319a;
                        j jVar2 = jVar;
                        CustomTabsService customTabsService = CustomTabsService.this;
                        customTabsService.getClass();
                        try {
                            synchronized (customTabsService.f2193a) {
                                try {
                                    b.c cVar2 = jVar2.f32326a;
                                    IBinder iBinderAsBinder = cVar2 == null ? null : cVar2.asBinder();
                                    if (iBinderAsBinder == null) {
                                        return;
                                    }
                                    iBinderAsBinder.unlinkToDeath((IBinder.DeathRecipient) customTabsService.f2193a.get(iBinderAsBinder), 0);
                                    customTabsService.f2193a.remove(iBinderAsBinder);
                                } catch (Throwable th2) {
                                    throw th2;
                                }
                            }
                        } catch (NoSuchElementException unused) {
                        }
                    }
                };
                synchronized (CustomTabsService.this.f2193a) {
                    cVar.asBinder().linkToDeath(deathRecipient, 0);
                    CustomTabsService.this.f2193a.put(cVar.asBinder(), deathRecipient);
                }
                return CustomTabsService.this.c();
            } catch (RemoteException unused) {
                return false;
            }
        }

        @Override // b.d
        public final boolean k0(c cVar, Uri uri, Bundle bundle, ArrayList arrayList) {
            new j(cVar, U0(bundle));
            return CustomTabsService.this.b();
        }

        @Override // b.d
        public final boolean p1() {
            return CustomTabsService.this.i();
        }
    }

    public abstract Bundle a();

    public abstract boolean b();

    public abstract boolean c();

    public abstract int d();

    public abstract boolean e();

    public abstract boolean f();

    public abstract boolean g();

    public abstract boolean h();

    public abstract boolean i();

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return this.f2194b;
    }
}
