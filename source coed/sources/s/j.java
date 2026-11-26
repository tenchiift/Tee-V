package s;

import android.app.PendingIntent;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b.c f32326a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final PendingIntent f32327b;

    public class a extends b {
        public a() {
        }

        @Override // s.b
        public final void extraCallback(String str, Bundle bundle) {
            try {
                j.this.f32326a.T(str, bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final Bundle extraCallbackWithResult(String str, Bundle bundle) {
            try {
                return j.this.f32326a.F(str, bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
                return null;
            }
        }

        @Override // s.b
        public final void onActivityLayout(int i10, int i11, int i12, int i13, int i14, Bundle bundle) {
            try {
                j.this.f32326a.e(i10, i11, i12, i13, i14, bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onActivityResized(int i10, int i11, Bundle bundle) {
            try {
                j.this.f32326a.P0(i10, i11, bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onMessageChannelReady(Bundle bundle) {
            try {
                j.this.f32326a.m1(bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onMinimized(Bundle bundle) {
            try {
                j.this.f32326a.H0(bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onNavigationEvent(int i10, Bundle bundle) {
            try {
                j.this.f32326a.Z0(i10, bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onPostMessage(String str, Bundle bundle) {
            try {
                j.this.f32326a.j1(str, bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onRelationshipValidationResult(int i10, Uri uri, boolean z10, Bundle bundle) {
            try {
                j.this.f32326a.o1(i10, uri, z10, bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onUnminimized(Bundle bundle) {
            try {
                j.this.f32326a.N0(bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }

        @Override // s.b
        public final void onWarmupCompleted(Bundle bundle) {
            try {
                j.this.f32326a.X(bundle);
            } catch (RemoteException unused) {
                Log.e("CustomTabsSessionToken", "RemoteException during ICustomTabsCallback transaction");
            }
        }
    }

    public j(b.c cVar, PendingIntent pendingIntent) {
        if (cVar == null && pendingIntent == null) {
            throw new IllegalStateException("CustomTabsSessionToken must have either a session id or a callback (or both).");
        }
        this.f32326a = cVar;
        this.f32327b = pendingIntent;
        if (cVar == null) {
            return;
        }
        new a();
    }

    public final boolean equals(Object obj) {
        if (obj instanceof j) {
            j jVar = (j) obj;
            PendingIntent pendingIntent = jVar.f32327b;
            PendingIntent pendingIntent2 = this.f32327b;
            if ((pendingIntent2 == null) == (pendingIntent == null)) {
                if (pendingIntent2 != null) {
                    return pendingIntent2.equals(pendingIntent);
                }
                b.c cVar = this.f32326a;
                if (cVar == null) {
                    throw new IllegalStateException("CustomTabSessionToken must have valid binder or pending session");
                }
                IBinder iBinderAsBinder = cVar.asBinder();
                b.c cVar2 = jVar.f32326a;
                if (cVar2 != null) {
                    return iBinderAsBinder.equals(cVar2.asBinder());
                }
                throw new IllegalStateException("CustomTabSessionToken must have valid binder or pending session");
            }
        }
        return false;
    }

    public final int hashCode() {
        PendingIntent pendingIntent = this.f32327b;
        if (pendingIntent != null) {
            return pendingIntent.hashCode();
        }
        b.c cVar = this.f32326a;
        if (cVar != null) {
            return cVar.asBinder().hashCode();
        }
        throw new IllegalStateException("CustomTabSessionToken must have valid binder or pending session");
    }
}
