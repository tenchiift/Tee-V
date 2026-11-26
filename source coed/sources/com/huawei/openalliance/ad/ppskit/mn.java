package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.views.RewardVideoView;
import j$.util.concurrent.ConcurrentHashMap;
import java.lang.ref.WeakReference;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class mn {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16948a = "CreativeHttpServer";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final ml f16949b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final nd f16950c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f16952e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ServerSocket f16953f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private b f16954g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f16955h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private RewardVideoView.b f16956i;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Map<String, Long> f16951d = new ConcurrentHashMap();
    private boolean j = false;

    public static class a implements ms {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        WeakReference<mn> f16960a;

        public a(mn mnVar) {
            this.f16960a = new WeakReference<>(mnVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.ms
        public void a() {
            mn mnVar = this.f16960a.get();
            if (mnVar != null) {
                mnVar.a(true);
            }
        }
    }

    public static class b implements Thread.UncaughtExceptionHandler {
        @Override // java.lang.Thread.UncaughtExceptionHandler
        public void uncaughtException(Thread thread, Throwable th2) {
            lw.c(mn.f16948a, "register socket listener error: %s", th2.getClass().getSimpleName());
        }
    }

    public mn(ml mlVar, nd ndVar, RewardVideoView.b bVar) {
        this.f16949b = mlVar;
        this.f16950c = ndVar;
        this.f16956i = bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        if (this.f16953f == null) {
            return;
        }
        while (!Thread.currentThread().isInterrupted()) {
            try {
                lw.b(f16948a, "register listener running...");
                final Socket socketAccept = this.f16953f.accept();
                lw.a(f16948a, "accept a new socket: %s, data consume exceed max limit or stream error: %s ", socketAccept, Boolean.valueOf(this.j));
                if (this.j) {
                    return;
                } else {
                    com.huawei.openalliance.ad.ppskit.utils.r.l(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.mn.2
                        @Override // java.lang.Runnable
                        public void run() {
                            mn.this.a(socketAccept);
                        }
                    });
                }
            } catch (Throwable th2) {
                a9.b.f("register socket listener error! exception: ", f16948a, th2);
                return;
            }
        }
    }

    public int a() {
        return this.f16952e;
    }

    public void a(Context context) {
        if (this.f16955h) {
            return;
        }
        String string = context.getString(R.string.player_local_host);
        this.f16953f = new ServerSocket(0, 8, InetAddress.getByName(string));
        this.f16954g = new b();
        int localPort = this.f16953f.getLocalPort();
        this.f16952e = localPort;
        mt.a(string, localPort);
        Thread thread = new Thread("mediaCache") { // from class: com.huawei.openalliance.ad.ppskit.mn.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                mn.this.c();
            }
        };
        thread.setUncaughtExceptionHandler(this.f16954g);
        thread.start();
        this.f16955h = true;
    }

    public void a(Socket socket) {
        try {
            my myVar = new my(mr.a(socket.getInputStream()), this.f16950c, this.f16949b, this.f16951d);
            myVar.a(this.f16956i);
            myVar.a(new a(this));
            myVar.a(socket);
        } catch (Throwable th2) {
            if (lw.a()) {
                lw.a(3, th2);
            }
            lw.d(f16948a, "process socket failed, %s", th2.getClass().getSimpleName());
        }
    }

    public void a(boolean z10) {
        this.j = z10;
    }

    public boolean b() {
        return this.f16955h;
    }
}
