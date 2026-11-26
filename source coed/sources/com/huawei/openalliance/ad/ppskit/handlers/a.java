package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.metadata.CellInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Device;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Network;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.utils.cf;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static a f15767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f15768b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final byte[] f15769c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Network f15770d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private App f15771e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Device f15772f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Pair<Integer, Pair<String, String>> f15773g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Context f15774h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private kl f15775i;

    private a(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f15774h = applicationContext;
        this.f15775i = af.a(applicationContext);
    }

    public static a a(Context context) {
        return b(context);
    }

    private static a b(Context context) {
        a aVar;
        synchronized (f15768b) {
            try {
                if (f15767a == null) {
                    f15767a = new a(context);
                }
                aVar = f15767a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return aVar;
    }

    public Network a() {
        Network network;
        synchronized (this.f15769c) {
            network = this.f15770d;
        }
        return network;
    }

    public void a(Pair<Integer, Pair<String, String>> pair) {
        synchronized (this.f15769c) {
            this.f15773g = pair;
        }
    }

    public void a(App app) {
        synchronized (this.f15769c) {
            this.f15771e = app;
        }
    }

    public void a(Device device) {
        synchronized (this.f15769c) {
            this.f15772f = device;
        }
    }

    public void a(Network network) {
        synchronized (this.f15769c) {
            this.f15770d = network;
        }
    }

    public void a(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.a.1
            @Override // java.lang.Runnable
            public void run() {
                a.this.a(new App(a.this.f15774h, str));
                Pair<Integer, Pair<String, String>> pairF = cf.f(a.this.f15774h);
                a.this.a(pairF);
                Network network = new Network(a.this.f15774h, false);
                if (a.this.f15775i.c() && pairF != null) {
                    CellInfo cellInfo = new CellInfo();
                    cellInfo.a(pairF);
                    network.b().add(cellInfo);
                }
                a.this.a(network);
                a.this.a(new Device(a.this.f15774h, a.this.f15775i.c()));
            }
        });
    }

    public App b() {
        App app;
        synchronized (this.f15769c) {
            app = this.f15771e;
        }
        return app;
    }

    public Device c() {
        Device device;
        synchronized (this.f15769c) {
            device = this.f15772f;
        }
        return device;
    }

    public Pair<Integer, Pair<String, String>> d() {
        Pair<Integer, Pair<String, String>> pair;
        synchronized (this.f15769c) {
            pair = this.f15773g;
        }
        return pair;
    }
}
