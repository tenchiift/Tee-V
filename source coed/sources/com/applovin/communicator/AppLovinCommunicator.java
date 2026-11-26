package com.applovin.communicator;

import android.content.Context;
import com.applovin.impl.communicator.MessagingServiceImpl;
import com.applovin.impl.h5;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class AppLovinCommunicator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static AppLovinCommunicator f6019e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Object f6020f = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private l f6021a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private p f6022b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final h5 f6023c = new h5();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final MessagingServiceImpl f6024d = new MessagingServiceImpl();

    private void a(String str) {
        if (this.f6022b == null || !p.a()) {
            return;
        }
        this.f6022b.a("AppLovinCommunicator", str);
    }

    public static AppLovinCommunicator getInstance() {
        return getInstance(l.p());
    }

    @Deprecated
    public static AppLovinCommunicator getInstance(Context context) {
        synchronized (f6020f) {
            try {
                if (f6019e == null) {
                    f6019e = new AppLovinCommunicator();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return f6019e;
    }

    public void a(l lVar) {
        this.f6021a = lVar;
        this.f6022b = lVar.Q();
        a("Attached SDK instance: " + lVar + "...");
    }

    public AppLovinCommunicatorMessagingService getMessagingService() {
        return this.f6024d;
    }

    public boolean hasSubscriber(String str) {
        return this.f6023c.a(str);
    }

    public boolean respondsToTopic(String str) {
        return this.f6021a.u().a(str);
    }

    public void subscribe(AppLovinCommunicatorSubscriber appLovinCommunicatorSubscriber, String str) {
        subscribe(appLovinCommunicatorSubscriber, Collections.singletonList(str));
    }

    public void subscribe(AppLovinCommunicatorSubscriber appLovinCommunicatorSubscriber, List<String> list) {
        for (String str : list) {
            if (this.f6023c.a(appLovinCommunicatorSubscriber, str)) {
                this.f6024d.maybeSendStickyMessages(str);
            } else {
                a("Unable to subscribe " + appLovinCommunicatorSubscriber + " to topic: " + str);
            }
        }
    }

    public String toString() {
        return "AppLovinCommunicator{sdk=" + this.f6021a + '}';
    }

    public void unsubscribe(AppLovinCommunicatorSubscriber appLovinCommunicatorSubscriber, String str) {
        unsubscribe(appLovinCommunicatorSubscriber, Collections.singletonList(str));
    }

    public void unsubscribe(AppLovinCommunicatorSubscriber appLovinCommunicatorSubscriber, List<String> list) {
        for (String str : list) {
            a("Unsubscribing " + appLovinCommunicatorSubscriber + " from topic: " + str);
            this.f6023c.b(appLovinCommunicatorSubscriber, str);
        }
    }
}
