package com.applovin.impl;

import android.os.Bundle;
import android.text.TextUtils;
import com.applovin.communicator.AppLovinCommunicator;
import com.applovin.communicator.AppLovinCommunicatorMessage;
import com.applovin.communicator.AppLovinCommunicatorSubscriber;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.mediation.MaxAdFormat;
import com.unity3d.services.ads.gmascar.bridges.mobileads.MobileAdsBridge;
import j$.util.DesugarCollections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class j implements AppLovinCommunicatorSubscriber {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6913a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f6914b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final LinkedHashMap f6915c = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Set f6916d = DesugarCollections.synchronizedSet(new HashSet());

    public class a extends LinkedHashMap {
        public a() {
        }

        @Override // java.util.LinkedHashMap
        public boolean removeEldestEntry(Map.Entry entry) {
            return size() > 16;
        }
    }

    public interface b {
        void onCreativeIdGenerated(String str, String str2);
    }

    public j(com.applovin.impl.sdk.l lVar) {
        this.f6913a = lVar;
        if (c()) {
            AppLovinCommunicator.getInstance(com.applovin.impl.sdk.l.p()).subscribe(this, "safedk_ad_info");
        }
    }

    public static String a() {
        return b("getSdkKey");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(b bVar, String str, String str2) {
        this.f6913a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6913a.Q().a("AdReviewManager", "Notifying Ad Review creative id generated for listener: " + bVar);
        }
        bVar.onCreativeIdGenerated(str, str2);
    }

    public static String b() {
        return b(MobileAdsBridge.versionMethodName);
    }

    private static String b(String str) {
        Class<?> cls;
        try {
            try {
                cls = Class.forName("com.applovin.quality.AppLovinQualityService");
            } catch (Throwable unused) {
                cls = Class.forName("com.safedk.android.SafeDK");
            }
            return (String) cls.getMethod(str, null).invoke(null, null);
        } catch (Throwable unused2) {
            return "";
        }
    }

    public static boolean c() {
        return StringUtils.isValidString(b());
    }

    public Bundle a(String str) {
        Bundle bundle;
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        synchronized (this.f6914b) {
            bundle = (Bundle) this.f6915c.get(str);
        }
        this.f6913a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6913a.Q().a("AdReviewManager", "Retrieved ad info (" + bundle + ") for serve id: " + str);
        }
        return bundle;
    }

    public void a(b bVar) {
        this.f6916d.add(bVar);
    }

    public void b(b bVar) {
        this.f6916d.remove(bVar);
    }

    public void c(String str) {
        this.f6913a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            a0.g.g("Removing ad info for serve id: ", str, this.f6913a.Q(), "AdReviewManager");
        }
        if (TextUtils.isEmpty(str)) {
            return;
        }
        synchronized (this.f6914b) {
            this.f6915c.remove(str);
        }
    }

    @Override // com.applovin.communicator.AppLovinCommunicatorEntity
    public String getCommunicatorId() {
        return "j";
    }

    @Override // com.applovin.communicator.AppLovinCommunicatorSubscriber
    public void onMessageReceived(AppLovinCommunicatorMessage appLovinCommunicatorMessage) {
        if ("safedk_ad_info".equals(appLovinCommunicatorMessage.getTopic())) {
            Bundle bundle = appLovinCommunicatorMessage.getMessageData().getBundle("public");
            if (bundle == null) {
                this.f6913a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6913a.Q().k("AdReviewManager", "Received SafeDK ad info without public data");
                    return;
                }
                return;
            }
            Bundle bundle2 = appLovinCommunicatorMessage.getMessageData().getBundle("private");
            if (bundle2 == null) {
                this.f6913a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6913a.Q().k("AdReviewManager", "Received SafeDK ad info without private data");
                    return;
                }
                return;
            }
            if (MaxAdFormat.formatFromString(bundle2.getString("ad_format")) == null) {
                this.f6913a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6913a.Q().k("AdReviewManager", "Received SafeDK ad info without ad format");
                    return;
                }
                return;
            }
            String string = bundle2.getString("id");
            if (TextUtils.isEmpty(string)) {
                this.f6913a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6913a.Q().k("AdReviewManager", "Received SafeDK ad info without serve id");
                    return;
                }
                return;
            }
            synchronized (this.f6914b) {
                try {
                    this.f6913a.Q();
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6913a.Q().a("AdReviewManager", "Storing current SafeDK ad info for serve id: " + string + ", public data: " + bundle);
                    }
                    this.f6915c.put(string, bundle);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            String string2 = bundle.getString("ad_review_creative_id");
            this.f6913a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                a0.g.g("Received SafeDK ad info with Ad Review creative id: ", string2, this.f6913a.Q(), "AdReviewManager");
            }
            if (!StringUtils.isValidString(string2) || this.f6916d.isEmpty()) {
                return;
            }
            HashSet hashSet = new HashSet(this.f6916d);
            this.f6913a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6913a.Q().a("AdReviewManager", "Notifying listeners: " + this.f6916d);
            }
            Iterator it = hashSet.iterator();
            while (it.hasNext()) {
                this.f6913a.s0().a((k5) new u6(this.f6913a, "creativeIdGenerated", new z9(this, (b) it.next(), string, string2, 0)), f6.b.OTHER);
            }
        }
    }
}
