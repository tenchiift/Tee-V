package com.applovin.impl.sdk;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioManager;
import com.applovin.sdk.AppLovinSdkUtils;
import com.unity3d.services.core.device.MimeTypes;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class j extends BroadcastReceiver implements AppLovinBroadcastManager.Receiver {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static int f8327h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final Float f8328i = Float.valueOf(15.0f);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final AudioManager f8329a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f8330b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final l f8331c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Set f8332d = new HashSet();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f8333e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f8334f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f8335g;

    public interface a {
        void a(int i10);
    }

    public j(l lVar) {
        this.f8331c = lVar;
        Context contextP = l.p();
        this.f8330b = contextP;
        this.f8329a = (AudioManager) contextP.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
    }

    private Float a() {
        AudioManager audioManager = this.f8329a;
        if (audioManager == null) {
            return f8328i;
        }
        try {
            return Float.valueOf(audioManager.getStreamMaxVolume(3));
        } catch (Throwable th2) {
            this.f8331c.Q();
            if (p.a()) {
                this.f8331c.Q().a("AudioSessionManager", "Unable to collect the maximum device volume", th2);
            }
            return f8328i;
        }
    }

    public static boolean a(int i10) {
        return i10 == 0 || i10 == 1;
    }

    private void b(int i10) {
        if (this.f8334f) {
            return;
        }
        this.f8331c.Q();
        if (p.a()) {
            this.f8331c.Q().a("AudioSessionManager", "Ringer mode is " + i10);
        }
        synchronized (this.f8333e) {
            try {
                Iterator it = this.f8332d.iterator();
                while (it.hasNext()) {
                    AppLovinSdkUtils.runOnUiThread(new x(i10, 0, (a) it.next()));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void d() {
        this.f8331c.Q();
        if (p.a()) {
            this.f8331c.Q().a("AudioSessionManager", "Observing ringer mode...");
        }
        this.f8335g = f8327h;
        this.f8330b.registerReceiver(this, new IntentFilter("android.media.RINGER_MODE_CHANGED"));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_PAUSED));
        AppLovinBroadcastManager.registerReceiver(this, new IntentFilter(SessionTracker.ACTION_APPLICATION_RESUMED));
    }

    private void e() {
        this.f8331c.Q();
        if (p.a()) {
            this.f8331c.Q().a("AudioSessionManager", "Stopping observation of mute switch state...");
        }
        this.f8330b.unregisterReceiver(this);
        AppLovinBroadcastManager.unregisterReceiver(this);
    }

    public void a(a aVar) {
        synchronized (this.f8333e) {
            try {
                if (this.f8332d.contains(aVar)) {
                    return;
                }
                this.f8332d.add(aVar);
                if (this.f8332d.size() == 1) {
                    d();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Float b() {
        AudioManager audioManager = this.f8329a;
        if (audioManager == null) {
            return null;
        }
        try {
            return Float.valueOf(audioManager.getStreamVolume(3) / a().floatValue());
        } catch (Throwable th2) {
            this.f8331c.Q();
            if (p.a()) {
                this.f8331c.Q().a("AudioSessionManager", "Unable to collect device volume", th2);
            }
            return null;
        }
    }

    public void b(a aVar) {
        synchronized (this.f8333e) {
            try {
                if (this.f8332d.contains(aVar)) {
                    this.f8332d.remove(aVar);
                    if (this.f8332d.isEmpty()) {
                        e();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public int c() {
        return this.f8329a.getRingerMode();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if ("android.media.RINGER_MODE_CHANGED".equals(intent.getAction())) {
            b(this.f8329a.getRingerMode());
        }
    }

    @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
    public void onReceive(Intent intent, Map map) {
        String action = intent.getAction();
        if (SessionTracker.ACTION_APPLICATION_PAUSED.equals(action)) {
            this.f8334f = true;
            this.f8335g = this.f8329a.getRingerMode();
        } else if (SessionTracker.ACTION_APPLICATION_RESUMED.equals(action)) {
            this.f8334f = false;
            if (this.f8335g != this.f8329a.getRingerMode()) {
                this.f8335g = f8327h;
                b(this.f8329a.getRingerMode());
            }
        }
    }
}
