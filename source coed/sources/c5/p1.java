package c5;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioManager;
import android.os.Handler;
import com.unity3d.services.core.device.MimeTypes;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class p1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f5202a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f5203b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n1.b f5204c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final AudioManager f5205d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f5206e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f5207f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f5208g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f5209h;

    public final class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            p1 p1Var = p1.this;
            p1Var.f5203b.post(new o1(p1Var, 0));
        }
    }

    public p1(Context context, Handler handler, n1.b bVar) {
        Context applicationContext = context.getApplicationContext();
        this.f5202a = applicationContext;
        this.f5203b = handler;
        this.f5204c = bVar;
        AudioManager audioManager = (AudioManager) applicationContext.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        d7.a.e(audioManager);
        this.f5205d = audioManager;
        this.f5207f = 3;
        this.f5208g = b(audioManager, 3);
        int i10 = this.f5207f;
        this.f5209h = d7.j0.f21513a >= 23 ? audioManager.isStreamMute(i10) : b(audioManager, i10) == 0;
        a aVar = new a();
        try {
            applicationContext.registerReceiver(aVar, new IntentFilter("android.media.VOLUME_CHANGED_ACTION"));
            this.f5206e = aVar;
        } catch (RuntimeException e10) {
            d7.p.e(e10, "StreamVolumeManager", "Error registering stream volume receiver");
        }
    }

    public static int b(AudioManager audioManager, int i10) {
        try {
            return audioManager.getStreamVolume(i10);
        } catch (RuntimeException e10) {
            d7.p.e(e10, "StreamVolumeManager", "Could not retrieve stream volume for stream type " + i10);
            return audioManager.getStreamMaxVolume(i10);
        }
    }

    public final int a() {
        if (d7.j0.f21513a >= 28) {
            return this.f5205d.getStreamMinVolume(this.f5207f);
        }
        return 0;
    }

    public final void c(int i10) {
        if (this.f5207f == i10) {
            return;
        }
        this.f5207f = i10;
        d();
        n1 n1Var = n1.this;
        p1 p1Var = n1Var.f5160o;
        g5.a aVar = new g5.a(p1Var.a(), p1Var.f5205d.getStreamMaxVolume(p1Var.f5207f));
        if (aVar.equals(n1Var.I)) {
            return;
        }
        n1Var.I = aVar;
        Iterator<g5.b> it = n1Var.f5156k.iterator();
        while (it.hasNext()) {
            it.next().F(aVar);
        }
    }

    public final void d() {
        boolean zIsStreamMute;
        int i10 = this.f5207f;
        AudioManager audioManager = this.f5205d;
        int iB = b(audioManager, i10);
        int i11 = this.f5207f;
        if (d7.j0.f21513a >= 23) {
            zIsStreamMute = audioManager.isStreamMute(i11);
        } else {
            zIsStreamMute = b(audioManager, i11) == 0;
        }
        if (this.f5208g == iB && this.f5209h == zIsStreamMute) {
            return;
        }
        this.f5208g = iB;
        this.f5209h = zIsStreamMute;
        Iterator<g5.b> it = n1.this.f5156k.iterator();
        while (it.hasNext()) {
            it.next().u(iB, zIsStreamMute);
        }
    }
}
