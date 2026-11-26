package com.applovin.impl.privacy.cmp;

import android.app.Activity;
import android.os.Bundle;
import com.applovin.impl.m0;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import com.applovin.sdk.AppLovinCmpError;
import com.applovin.sdk.AppLovinCmpService;
import com.applovin.sdk.AppLovinSdkUtils;

/* JADX INFO: loaded from: classes.dex */
public class CmpServiceImpl implements AppLovinCmpService, com.applovin.impl.privacy.cmp.a.InterfaceC0074a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f7833a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AppLovinCmpError f7837e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private e f7838f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private f f7839g;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Object f7835c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private d f7836d = d.NONE;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.privacy.cmp.a f7834b = c();

    public class a implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ AppLovinCmpService.OnCompletedListener f7840a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Activity f7841b;

        /* JADX INFO: renamed from: com.applovin.impl.privacy.cmp.CmpServiceImpl$a$a, reason: collision with other inner class name */
        public class C0073a implements f {
            public C0073a() {
            }

            @Override // com.applovin.impl.privacy.cmp.CmpServiceImpl.f
            public void a(AppLovinCmpError appLovinCmpError) {
                a.this.f7840a.onCompleted(appLovinCmpError);
            }
        }

        public a(AppLovinCmpService.OnCompletedListener onCompletedListener, Activity activity) {
            this.f7840a = onCompletedListener;
            this.f7841b = activity;
        }

        @Override // com.applovin.impl.privacy.cmp.CmpServiceImpl.e
        public void a(AppLovinCmpError appLovinCmpError) {
            if (appLovinCmpError != null) {
                this.f7840a.onCompleted(appLovinCmpError);
                return;
            }
            CmpServiceImpl cmpServiceImpl = CmpServiceImpl.this;
            Activity activity = this.f7841b;
            new C0073a();
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Activity f7844a;

        public b(Activity activity) {
            this.f7844a = activity;
        }

        @Override // java.lang.Runnable
        public void run() {
            CmpServiceImpl.this.f7834b.b(this.f7844a, CmpServiceImpl.this.a(), CmpServiceImpl.this);
        }
    }

    public class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Activity f7846a;

        public c(Activity activity) {
            this.f7846a = activity;
        }

        @Override // java.lang.Runnable
        public void run() {
            CmpServiceImpl.this.f7834b.a(this.f7846a, CmpServiceImpl.this.a(), CmpServiceImpl.this);
        }
    }

    public enum d {
        NONE,
        LOADING,
        COMPLETED
    }

    public interface e {
        void a(AppLovinCmpError appLovinCmpError);
    }

    public interface f {
        void a(AppLovinCmpError appLovinCmpError);
    }

    public CmpServiceImpl(l lVar) {
        this.f7833a = lVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public m0 a() {
        return new m0(this.f7833a.y().d());
    }

    private void a(Activity activity, e eVar) {
        boolean z10;
        if (!hasSupportedCmp()) {
            if (eVar != null) {
                eVar.a(new CmpErrorImpl(AppLovinCmpError.Code.INTEGRATION_ERROR, "A supported CMP is not integrated"));
                return;
            }
            return;
        }
        synchronized (this.f7835c) {
            if (eVar != null) {
                try {
                    this.f7838f = eVar;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            d dVar = this.f7836d;
            d dVar2 = d.NONE;
            if (dVar == dVar2) {
                this.f7836d = d.LOADING;
                z10 = false;
            } else {
                if (dVar == d.LOADING) {
                    return;
                }
                this.f7836d = dVar2;
                z10 = true;
            }
            if (z10) {
                a(this.f7837e);
                return;
            }
            c cVar = new c(activity);
            if (this.f7834b.d()) {
                AppLovinSdkUtils.runOnUiThread(cVar);
            } else {
                cVar.run();
            }
        }
    }

    private void a(AppLovinCmpError appLovinCmpError) {
        e eVar = this.f7838f;
        if (eVar == null) {
            return;
        }
        eVar.a(appLovinCmpError);
        this.f7838f = null;
        this.f7837e = null;
    }

    private void b() {
        com.applovin.impl.privacy.cmp.a aVar = this.f7834b;
        if (aVar == null) {
            return;
        }
        aVar.a();
    }

    private void b(AppLovinCmpError appLovinCmpError) {
        f fVar = this.f7839g;
        if (fVar == null) {
            return;
        }
        fVar.a(appLovinCmpError);
        this.f7839g = null;
    }

    private com.applovin.impl.privacy.cmp.a c() {
        if (q7.a("com.google.android.ump.ConsentForm")) {
            return new com.applovin.impl.privacy.cmp.a(this.f7833a);
        }
        if (!this.f7833a.y().j()) {
            return null;
        }
        p.h("AppLovinSdk", "Could not load Google UMP. Please add the Google User Messaging Platform SDK into your application. Instructions can be found here: https://support.axon.ai/en/max/android/overview/terms-and-privacy-policy-flow#enabling-google-ump");
        return null;
    }

    private void d() {
        if (hasSupportedCmp()) {
            this.f7834b.c();
        }
    }

    @Override // com.applovin.sdk.AppLovinCmpService
    public boolean hasSupportedCmp() {
        return this.f7834b != null;
    }

    public void loadCmp(Activity activity, e eVar) {
        a(activity, eVar);
    }

    @Override // com.applovin.impl.privacy.cmp.a.InterfaceC0074a
    public void onFlowHidden(Bundle bundle) {
        b((AppLovinCmpError) null);
        b();
    }

    @Override // com.applovin.impl.privacy.cmp.a.InterfaceC0074a
    public void onFlowLoadFailed(CmpErrorImpl cmpErrorImpl) {
        b();
        synchronized (this.f7835c) {
            try {
                if (this.f7838f == null) {
                    this.f7836d = d.COMPLETED;
                    this.f7837e = cmpErrorImpl;
                } else {
                    this.f7836d = d.NONE;
                    a(cmpErrorImpl);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.applovin.impl.privacy.cmp.a.InterfaceC0074a
    public void onFlowLoaded(Bundle bundle) {
        synchronized (this.f7835c) {
            try {
                if (this.f7838f == null) {
                    this.f7836d = d.COMPLETED;
                } else {
                    this.f7836d = d.NONE;
                    a((AppLovinCmpError) null);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.applovin.impl.privacy.cmp.a.InterfaceC0074a
    public void onFlowShowFailed(CmpErrorImpl cmpErrorImpl) {
        b(cmpErrorImpl);
        b();
    }

    public void preloadCmp(Activity activity) {
        a(activity, null);
    }

    public void showCmp(Activity activity, f fVar) {
        b bVar = new b(activity);
        this.f7839g = fVar;
        if (this.f7834b.e()) {
            AppLovinSdkUtils.runOnUiThread(bVar);
        } else {
            bVar.run();
        }
    }

    @Override // com.applovin.sdk.AppLovinCmpService
    public void showCmpForExistingUser(Activity activity, AppLovinCmpService.OnCompletedListener onCompletedListener) {
        this.f7833a.Q();
        if (p.a()) {
            this.f7833a.Q().a("AppLovinCmpService", "showCmpForExistingUser(activity=" + activity + ", completedListener=" + onCompletedListener + ")");
        }
        if (!this.f7833a.y().j()) {
            p.h("AppLovinCmpService", "Unable to show CMP for existing user. Please enable the consent flow.");
            onCompletedListener.onCompleted(new CmpErrorImpl(AppLovinCmpError.Code.INTEGRATION_ERROR, "Consent flow is not enabled"));
        } else if (!hasSupportedCmp()) {
            onCompletedListener.onCompleted(new CmpErrorImpl(AppLovinCmpError.Code.INTEGRATION_ERROR, "A supported CMP is not integrated"));
        } else {
            d();
            new a(onCompletedListener, activity);
        }
    }

    public String toString() {
        return "[CmpService]";
    }
}
