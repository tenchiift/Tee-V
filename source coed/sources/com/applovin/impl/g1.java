package com.applovin.impl;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.SparseArray;
import com.applovin.impl.sdk.AppLovinBroadcastManager;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.sdk.R;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class g1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6693a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private s.d f6694b;

    public class a extends s.h {
        public a() {
        }

        @Override // s.h
        public void onCustomTabsServiceConnected(ComponentName componentName, s.d dVar) {
            g1.this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                g1.this.f6693a.Q().a("CustomTabsManager", "Connection successful: " + componentName);
            }
            g1.this.f6694b = dVar;
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            g1.this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                g1.this.f6693a.Q().a("CustomTabsManager", "Service disconnected: " + componentName);
            }
            g1.this.f6694b = null;
        }
    }

    public class b extends s.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference f6696a;

        public b(com.applovin.impl.adview.a aVar) {
            this.f6696a = new WeakReference(aVar);
        }

        @Override // s.b
        public void onNavigationEvent(int i10, Bundle bundle) {
            com.applovin.impl.adview.a aVar = (com.applovin.impl.adview.a) this.f6696a.get();
            if (aVar == null) {
                g1.this.f6693a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    g1.this.f6693a.Q().b("CustomTabsManager", "Unable to track navigation event (" + i10 + "). Controller is null.");
                }
                return;
            }
            com.applovin.impl.sdk.ad.b bVarG = aVar.g();
            if (bVarG == null) {
                g1.this.f6693a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    g1.this.f6693a.Q().b("CustomTabsManager", "Unable to track navigation event (" + i10 + "). No ad specified.");
                    return;
                }
                return;
            }
            switch (i10) {
                case 1:
                    if (bVarG.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    break;
                case 2:
                    if (bVarG.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    break;
                case 3:
                    if (bVarG.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l().trackCustomTabsNavigationFailed(bVarG);
                    }
                    break;
                case 4:
                    if (bVarG.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    break;
                case 5:
                    if (bVarG.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    AppLovinBroadcastManager.sendBroadcast(new Intent("com.applovin.custom_tabs_shown"), null);
                    v2.c(aVar.e(), bVarG, aVar.i());
                    break;
                case 6:
                    if (bVarG.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    AppLovinBroadcastManager.sendBroadcast(new Intent("com.applovin.custom_tabs_hidden"), null);
                    v2.a(aVar.e(), bVarG, aVar.i());
                    break;
                default:
                    g1.this.f6693a.Q();
                    if (com.applovin.impl.sdk.p.a()) {
                        g1.this.f6693a.Q().a("CustomTabsManager", "Unknown navigation event: " + i10);
                    }
                    break;
            }
        }

        @Override // s.b
        public void onRelationshipValidationResult(int i10, Uri uri, boolean z10, Bundle bundle) {
            g1.this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVarQ = g1.this.f6693a.Q();
                StringBuilder sb2 = new StringBuilder("Validation ");
                sb2.append(z10 ? "succeeded" : "failed");
                sb2.append(" for session-URL relation(");
                sb2.append(i10);
                sb2.append("), requestedOrigin(");
                sb2.append(uri);
                sb2.append(")");
                pVarQ.a("CustomTabsManager", sb2.toString());
            }
        }
    }

    public class c extends s.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference f6698a;

        public c(AppLovinNativeAdImpl appLovinNativeAdImpl) {
            this.f6698a = new WeakReference(appLovinNativeAdImpl);
        }

        @Override // s.b
        public void onNavigationEvent(int i10, Bundle bundle) {
            AppLovinNativeAdImpl appLovinNativeAdImpl = (AppLovinNativeAdImpl) this.f6698a.get();
            if (appLovinNativeAdImpl == null) {
                g1.this.f6693a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    g1.this.f6693a.Q().b("CustomTabsManager", "Unable to track navigation event (" + i10 + "). Native ad is null.");
                }
                return;
            }
            switch (i10) {
                case 1:
                    if (appLovinNativeAdImpl.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    break;
                case 2:
                    if (appLovinNativeAdImpl.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    break;
                case 3:
                    if (appLovinNativeAdImpl.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l().trackNativeAdCustomTabsNavigationFailed(appLovinNativeAdImpl);
                    }
                    break;
                case 4:
                    if (appLovinNativeAdImpl.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    break;
                case 5:
                    if (appLovinNativeAdImpl.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    AppLovinBroadcastManager.sendBroadcast(new Intent("com.applovin.custom_tabs_shown"), null);
                    break;
                case 6:
                    if (appLovinNativeAdImpl.shouldCustomTabsTrackEvents()) {
                        g1.this.f6693a.l();
                    }
                    AppLovinBroadcastManager.sendBroadcast(new Intent("com.applovin.custom_tabs_hidden"), null);
                    break;
                default:
                    g1.this.f6693a.Q();
                    if (com.applovin.impl.sdk.p.a()) {
                        g1.this.f6693a.Q().a("CustomTabsManager", "Unknown navigation event: " + i10);
                    }
                    break;
            }
        }

        @Override // s.b
        public void onRelationshipValidationResult(int i10, Uri uri, boolean z10, Bundle bundle) {
            g1.this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVarQ = g1.this.f6693a.Q();
                StringBuilder sb2 = new StringBuilder("Validation ");
                sb2.append(z10 ? "succeeded" : "failed");
                sb2.append(" for session-URL relation(");
                sb2.append(i10);
                sb2.append("), requestedOrigin(");
                sb2.append(uri);
                sb2.append(")");
                pVarQ.a("CustomTabsManager", sb2.toString());
            }
        }
    }

    public g1(com.applovin.impl.sdk.l lVar) {
        this.f6693a = lVar;
    }

    private s.e a(com.applovin.impl.adview.a aVar, Activity activity) {
        com.applovin.impl.sdk.ad.b bVarG = aVar.g();
        return a(bVarG != null ? bVarG.getCustomTabsSettings() : null, bVarG != null ? bVarG.getCustomTabsHeaders() : Bundle.EMPTY, aVar.h(), activity);
    }

    private s.e a(h1 h1Var, Bundle bundle, s.i iVar, Activity activity) {
        this.f6693a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6693a.Q().a("CustomTabsManager", "Creating Custom Tabs intent");
        }
        s.e.C0334e c0334e = new s.e.C0334e(iVar);
        boolean zBooleanValue = ((Boolean) this.f6693a.a(z4.f9142r7)).booleanValue();
        Intent intent = c0334e.f32312a;
        if (zBooleanValue) {
            int i10 = R.anim.applovin_slide_up_animation;
            int i11 = R.anim.applovin_slide_down_animation;
            c0334e.f32314c = ActivityOptions.makeCustomAnimation(activity, i10, i11);
            intent.putExtra("android.support.customtabs.extra.EXIT_ANIMATION_BUNDLE", ActivityOptions.makeCustomAnimation(activity, i10, i11).toBundle());
        }
        if (h1Var != null) {
            Integer numH = h1Var.h();
            if (numH != null) {
                int iIntValue = numH.intValue() | (-16777216);
                Bundle bundle2 = new Bundle();
                bundle2.putInt("android.support.customtabs.extra.TOOLBAR_COLOR", iIntValue);
                c0334e.f32316e = bundle2;
            }
            Integer numA = h1Var.a();
            if (numA != null) {
                int iIntValue2 = numA.intValue() | (-16777216);
                if (c0334e.f32315d == null) {
                    c0334e.f32315d = new SparseArray<>();
                }
                SparseArray<Bundle> sparseArray = c0334e.f32315d;
                Bundle bundle3 = new Bundle();
                bundle3.putInt("android.support.customtabs.extra.TOOLBAR_COLOR", iIntValue2);
                sparseArray.put(2, bundle3);
            }
            Boolean boolI = h1Var.i();
            if (boolI != null) {
                intent.putExtra("android.support.customtabs.extra.ENABLE_URLBAR_HIDING", boolI.booleanValue());
            }
            Boolean boolG = h1Var.g();
            if (boolG != null) {
                intent.putExtra("android.support.customtabs.extra.TITLE_VISIBILITY", boolG.booleanValue() ? 1 : 0);
            }
            Boolean boolC = h1Var.c();
            if (boolC != null) {
                c0334e.f32318g = boolC.booleanValue();
            }
            Integer numF = h1Var.f();
            if (numF != null) {
                c0334e.b(numF.intValue());
            }
        }
        s.e eVarA = c0334e.a();
        Intent intent2 = eVarA.f32310a;
        if (h1Var != null) {
            String strD = h1Var.d();
            if (strD != null) {
                intent2.putExtra("android.intent.extra.REFERRER", Uri.parse(strD));
            }
            if (!bundle.isEmpty()) {
                intent2.putExtra("com.android.browser.headers", bundle);
            }
        }
        return eVarA;
    }

    private s.e a(AppLovinNativeAdImpl appLovinNativeAdImpl, Activity activity) {
        return a(appLovinNativeAdImpl.getCustomTabsSettings(), appLovinNativeAdImpl.getCustomTabsHeaders(), appLovinNativeAdImpl.getCustomTabsSession(), activity);
    }

    private void a(Uri uri, Activity activity) {
        if (((Boolean) this.f6693a.a(z4.f9151s7)).booleanValue()) {
            n7.a(uri, activity, this.f6693a);
        }
        AppLovinBroadcastManager.sendBroadcast(new Intent("com.applovin.custom_tabs_failure"), CollectionUtils.map("url", uri));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(com.applovin.impl.adview.a aVar, Activity activity, Uri uri) {
        s.e eVarA = a(aVar, activity);
        Intent intent = eVarA.f32310a;
        intent.setData(uri);
        activity.startActivity(intent, eVarA.f32311b);
    }

    private void a(h1 h1Var, s.i iVar) {
        a("client warmup", new j9(this, h1Var, iVar, 0));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(AppLovinNativeAdImpl appLovinNativeAdImpl, Activity activity, Uri uri) {
        s.e eVarA = a(appLovinNativeAdImpl, activity);
        Intent intent = eVarA.f32310a;
        intent.setData(uri);
        activity.startActivity(intent, eVarA.f32311b);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0094 A[DONT_GENERATE] */
    private void a(LinkedList linkedList) {
        try {
            Context contextP = com.applovin.impl.sdk.l.p();
            String str = (String) linkedList.poll();
            a aVar = new a();
            aVar.setApplicationContext(contextP.getApplicationContext());
            Intent intent = new Intent("android.support.customtabs.action.CustomTabsService");
            if (str.isEmpty()) {
                throw new IllegalArgumentException("Service Intents must be explicit");
            }
            intent.setPackage(str);
            boolean zBindService = contextP.bindService(intent, aVar, 33);
            if (!zBindService) {
                this.f6693a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6693a.Q().b("CustomTabsManager", "Custom Tabs service not available");
                }
            }
            if (zBindService || linkedList.isEmpty()) {
                return;
            }
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
            }
        } catch (Throwable th2) {
            try {
                this.f6693a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6693a.Q().a("CustomTabsManager", "Failed to bind to service", th2);
                }
            } finally {
                if (0 == 0 && !linkedList.isEmpty()) {
                    this.f6693a.Q();
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6693a.Q().a("CustomTabsManager", "Retrying with next package name...");
                    }
                    a(linkedList);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(List list, s.i iVar) {
        this.f6693a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6693a.Q().a("CustomTabsManager", "Warming up URLs: " + list);
        }
        boolean zK0 = false;
        String str = (String) list.remove(0);
        ArrayList arrayList = new ArrayList(list.size());
        Iterator it = list.iterator();
        while (it.hasNext()) {
            String str2 = (String) it.next();
            Bundle bundle = new Bundle();
            bundle.putParcelable("android.support.customtabs.otherurls.URL", Uri.parse(str2));
            arrayList.add(bundle);
        }
        Uri uri = Uri.parse(str);
        iVar.getClass();
        try {
            zK0 = iVar.f32323a.k0(iVar.f32324b, uri, new Bundle(), arrayList);
        } catch (RemoteException unused) {
        }
        this.f6693a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6693a.Q().a("CustomTabsManager", "Warmup for URLs ".concat(zK0 ? "succeeded" : "failed"));
        }
    }

    private void a(s.i iVar, com.applovin.impl.sdk.ad.b bVar) {
        if (bVar == null || !bVar.isCustomTabsClientWarmupEnabled()) {
            return;
        }
        a(bVar.getCustomTabsSettings(), iVar);
    }

    private void a(s.i iVar, AppLovinNativeAdImpl appLovinNativeAdImpl) {
        if (appLovinNativeAdImpl == null || !appLovinNativeAdImpl.isCustomTabsClientWarmupEnabled()) {
            return;
        }
        a(appLovinNativeAdImpl.getCustomTabsSettings(), iVar);
    }

    private boolean a(String str, Runnable runnable) {
        try {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().a("CustomTabsManager", "Running operation: " + str);
            }
            runnable.run();
            this.f6693a.Q();
            if (!com.applovin.impl.sdk.p.a()) {
                return true;
            }
            this.f6693a.Q().a("CustomTabsManager", "Finished operation: " + str);
            return true;
        } catch (Throwable th2) {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().a("CustomTabsManager", "Failed to run operation: " + str, th2);
            }
            this.f6693a.E().a("CustomTabsManager", str, th2);
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(h1 h1Var, s.i iVar) {
        s.d dVar = this.f6694b;
        dVar.getClass();
        try {
            dVar.f32308a.p1();
        } catch (RemoteException unused) {
        }
        if (h1Var == null) {
            return;
        }
        Integer numE = h1Var.e();
        String strB = h1Var.b();
        if (numE == null || TextUtils.isEmpty(strB)) {
            return;
        }
        if (iVar == null) {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().b("CustomTabsManager", "Cannot validate session-URL relation because the session is null");
                return;
            }
            return;
        }
        this.f6693a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6693a.Q().a("CustomTabsManager", "Validating session-URL relation: " + numE + " with digital asset link: " + strB);
        }
        int iIntValue = numE.intValue();
        Uri uri = Uri.parse(strB);
        if (iIntValue < 1 || iIntValue > 2) {
            return;
        }
        try {
            iVar.f32323a.V0(iVar.f32324b, iIntValue, uri, new Bundle());
        } catch (RemoteException unused2) {
        }
    }

    public s.i a(com.applovin.impl.adview.a aVar) {
        s.i iVar = null;
        if (this.f6694b == null) {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().a("CustomTabsManager", "Custom Tabs service is not connected, cannot start session");
                return null;
            }
        } else {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().a("CustomTabsManager", "Starting Custom Tabs session");
            }
            try {
                s.d dVar = this.f6694b;
                b bVar = new b(aVar);
                b.d dVar2 = dVar.f32308a;
                s.c cVar = new s.c(bVar);
                try {
                    if (dVar2.b(cVar)) {
                        iVar = new s.i(dVar2, cVar, dVar.f32309b);
                    }
                } catch (RemoteException unused) {
                }
                a(iVar, aVar.g());
                return iVar;
            } catch (Exception e10) {
                this.f6693a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6693a.Q().a("CustomTabsManager", "Failed to create Custom Tabs session", e10);
                }
            }
        }
        return null;
    }

    public s.i a(AppLovinNativeAdImpl appLovinNativeAdImpl) {
        s.i iVar = null;
        if (this.f6694b == null) {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().a("CustomTabsManager", "Custom Tabs service is not connected, cannot start session");
                return null;
            }
        } else {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().a("CustomTabsManager", "Starting Custom Tabs session");
            }
            try {
                s.d dVar = this.f6694b;
                c cVar = new c(appLovinNativeAdImpl);
                b.d dVar2 = dVar.f32308a;
                s.c cVar2 = new s.c(cVar);
                try {
                    if (dVar2.b(cVar2)) {
                        iVar = new s.i(dVar2, cVar2, dVar.f32309b);
                    }
                } catch (RemoteException unused) {
                }
                a(iVar, appLovinNativeAdImpl);
                return iVar;
            } catch (Exception e10) {
                this.f6693a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6693a.Q().a("CustomTabsManager", "Failed to create Custom Tabs session", e10);
                }
            }
        }
        return null;
    }

    public void a() {
        if (((Boolean) this.f6693a.a(z4.f9116o7)).booleanValue() && this.f6694b == null) {
            String strA = s.d.a(com.applovin.impl.sdk.l.p(), this.f6693a.c(z4.f9124p7), true);
            String strA2 = s.d.a(com.applovin.impl.sdk.l.p(), null, false);
            LinkedList linkedList = new LinkedList();
            if (((Boolean) this.f6693a.a(z4.f9133q7)).booleanValue()) {
                CollectionUtils.addUniqueObjectIfExists(strA2, linkedList);
                CollectionUtils.addUniqueObjectIfExists(strA, linkedList);
            } else {
                CollectionUtils.addUniqueObjectIfExists(strA, linkedList);
                CollectionUtils.addUniqueObjectIfExists(strA2, linkedList);
            }
            if (!linkedList.isEmpty()) {
                a(linkedList);
                return;
            }
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().b("CustomTabsManager", "Unable to find a supported Custom Tabs package name");
            }
        }
    }

    public void a(final Uri uri, final com.applovin.impl.adview.a aVar, final Activity activity) {
        if (aVar.h() == null) {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().b("CustomTabsManager", "Unable to launch URL in Custom Tabs. No Custom Tabs session found.");
            }
            a(uri, activity);
            return;
        }
        if (a("launch uri", new Runnable() { // from class: com.applovin.impl.k9
            @Override // java.lang.Runnable
            public final void run() {
                this.f7044a.a(aVar, activity, uri);
            }
        })) {
            this.f6693a.o0().pauseForClick();
            return;
        }
        this.f6693a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6693a.Q().b("CustomTabsManager", "Opening in Custom Tabs failed: " + uri);
        }
        a(uri, activity);
    }

    public boolean a(Uri uri, AppLovinNativeAdImpl appLovinNativeAdImpl, Activity activity) {
        if (appLovinNativeAdImpl.getCustomTabsSession() == null) {
            this.f6693a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6693a.Q().b("CustomTabsManager", "Unable to launch URL in Custom Tabs. No Custom Tabs session found.");
            }
            a(uri, activity);
            return false;
        }
        boolean zA = a("launch uri", new i9(this, appLovinNativeAdImpl, activity, uri, 0));
        if (zA) {
            this.f6693a.o0().pauseForClick();
            return zA;
        }
        this.f6693a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6693a.Q().b("CustomTabsManager", "Opening in Custom Tabs failed: " + uri);
        }
        a(uri, activity);
        return zA;
    }

    public void b(List list, s.i iVar) {
        if (list.isEmpty()) {
            return;
        }
        if (iVar != null) {
            a("warmup urls", new ah.d2(this, list, iVar, 1));
            return;
        }
        this.f6693a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6693a.Q().a("CustomTabsManager", "Custom Tabs session is null, cannot warmup urls");
        }
    }
}
