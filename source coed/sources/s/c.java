package s;

import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class c extends b.c.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f32273a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ s.b f32274b;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Bundle f32275a;

        public a(Bundle bundle) {
            this.f32275a = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onUnminimized(this.f32275a);
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f32277a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Bundle f32278b;

        public b(int i10, Bundle bundle) {
            this.f32277a = i10;
            this.f32278b = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onNavigationEvent(this.f32277a, this.f32278b);
        }
    }

    /* JADX INFO: renamed from: s.c$c, reason: collision with other inner class name */
    public class RunnableC0333c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ String f32280a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Bundle f32281b;

        public RunnableC0333c(String str, Bundle bundle) {
            this.f32280a = str;
            this.f32281b = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.extraCallback(this.f32280a, this.f32281b);
        }
    }

    public class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Bundle f32283a;

        public d(Bundle bundle) {
            this.f32283a = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onMessageChannelReady(this.f32283a);
        }
    }

    public class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ String f32285a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Bundle f32286b;

        public e(String str, Bundle bundle) {
            this.f32285a = str;
            this.f32286b = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onPostMessage(this.f32285a, this.f32286b);
        }
    }

    public class f implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f32288a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Uri f32289b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f32290c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ Bundle f32291d;

        public f(int i10, Uri uri, boolean z10, Bundle bundle) {
            this.f32288a = i10;
            this.f32289b = uri;
            this.f32290c = z10;
            this.f32291d = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onRelationshipValidationResult(this.f32288a, this.f32289b, this.f32290c, this.f32291d);
        }
    }

    public class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f32293a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f32294b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Bundle f32295c;

        public g(int i10, int i11, Bundle bundle) {
            this.f32293a = i10;
            this.f32294b = i11;
            this.f32295c = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onActivityResized(this.f32293a, this.f32294b, this.f32295c);
        }
    }

    public class h implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Bundle f32297a;

        public h(Bundle bundle) {
            this.f32297a = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onWarmupCompleted(this.f32297a);
        }
    }

    public class i implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f32299a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f32300b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f32301c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ int f32302d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ int f32303e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ Bundle f32304f;

        public i(int i10, int i11, int i12, int i13, int i14, Bundle bundle) {
            this.f32299a = i10;
            this.f32300b = i11;
            this.f32301c = i12;
            this.f32302d = i13;
            this.f32303e = i14;
            this.f32304f = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onActivityLayout(this.f32299a, this.f32300b, this.f32301c, this.f32302d, this.f32303e, this.f32304f);
        }
    }

    public class j implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Bundle f32306a;

        public j(Bundle bundle) {
            this.f32306a = bundle;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.f32274b.onMinimized(this.f32306a);
        }
    }

    public c(s.b bVar) {
        this.f32274b = bVar;
        attachInterface(this, b.c.u);
        this.f32273a = new Handler(Looper.getMainLooper());
    }

    @Override // b.c
    public final Bundle F(String str, Bundle bundle) throws RemoteException {
        s.b bVar = this.f32274b;
        if (bVar == null) {
            return null;
        }
        return bVar.extraCallbackWithResult(str, bundle);
    }

    @Override // b.c
    public final void H0(Bundle bundle) throws RemoteException {
        this.f32273a.post(new j(bundle));
    }

    @Override // b.c
    public final void N0(Bundle bundle) throws RemoteException {
        this.f32273a.post(new a(bundle));
    }

    @Override // b.c
    public final void P0(int i10, int i11, Bundle bundle) throws RemoteException {
        this.f32273a.post(new g(i10, i11, bundle));
    }

    @Override // b.c
    public final void T(String str, Bundle bundle) throws RemoteException {
        this.f32273a.post(new RunnableC0333c(str, bundle));
    }

    @Override // b.c
    public final void X(Bundle bundle) throws RemoteException {
        this.f32273a.post(new h(bundle));
    }

    @Override // b.c
    public final void Z0(int i10, Bundle bundle) {
        this.f32273a.post(new b(i10, bundle));
    }

    @Override // b.c
    public final void e(int i10, int i11, int i12, int i13, int i14, Bundle bundle) throws RemoteException {
        this.f32273a.post(new i(i10, i11, i12, i13, i14, bundle));
    }

    @Override // b.c
    public final void j1(String str, Bundle bundle) throws RemoteException {
        this.f32273a.post(new e(str, bundle));
    }

    @Override // b.c
    public final void m1(Bundle bundle) throws RemoteException {
        this.f32273a.post(new d(bundle));
    }

    @Override // b.c
    public final void o1(int i10, Uri uri, boolean z10, Bundle bundle) throws RemoteException {
        this.f32273a.post(new f(i10, uri, z10, bundle));
    }
}
