package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioManager;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.unity3d.services.core.device.MimeTypes;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class qh {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final float f17372a = -1.0f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17373b = "VolumeChangeObserver";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17374c = "android.media.VOLUME_CHANGED_ACTION";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f17375d = "android.media.EXTRA_VOLUME_STREAM_TYPE";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private b f17376e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private a f17377f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Context f17378g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private AudioManager f17379h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f17380i = false;

    public static class a extends BroadcastReceiver {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<qh> f17381a;

        public a(qh qhVar) {
            this.f17381a = new WeakReference<>(qhVar);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            qh qhVar;
            b bVarC;
            SafeIntent safeIntent = new SafeIntent(intent);
            if (!(("android.media.VOLUME_CHANGED_ACTION".equals(safeIntent.getAction()) && safeIntent.getIntExtra(qh.f17375d, 0) == 3) || safeIntent.getIntExtra(qh.f17375d, 0) == 1) || (qhVar = this.f17381a.get()) == null || (bVarC = qhVar.c()) == null) {
                return;
            }
            bVarC.a();
        }
    }

    public interface b {
        void a();
    }

    public qh(Context context) {
        this.f17378g = context;
        this.f17379h = (AudioManager) context.getApplicationContext().getSystemService(MimeTypes.BASE_TYPE_AUDIO);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public b c() {
        return this.f17376e;
    }

    public float a(boolean z10) {
        AudioManager audioManager = this.f17379h;
        if (audioManager != null) {
            return qi.a(audioManager, z10);
        }
        return 0.0f;
    }

    public void a() {
        if (this.f17377f == null) {
            this.f17377f = new a(this);
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.media.VOLUME_CHANGED_ACTION");
            try {
                this.f17378g.registerReceiver(this.f17377f, intentFilter);
            } catch (Exception e10) {
                lw.b(f17373b, "registerReceiver, ".concat(e10.getClass().getSimpleName()));
            }
            this.f17380i = true;
        }
    }

    public void a(b bVar) {
        this.f17376e = bVar;
    }

    public void b() {
        if (this.f17380i) {
            try {
                this.f17378g.unregisterReceiver(this.f17377f);
            } catch (Exception e10) {
                lw.b(f17373b, "unregisterReceiver, ".concat(e10.getClass().getSimpleName()));
            }
            this.f17376e = null;
            this.f17380i = false;
        }
    }
}
