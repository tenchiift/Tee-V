package c5;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f4917a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f4918b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f4919c;

    public final class a extends BroadcastReceiver implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final n1.b f4920a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Handler f4921b;

        public a(Handler handler, n1.b bVar) {
            this.f4921b = handler;
            this.f4920a = bVar;
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            if ("android.media.AUDIO_BECOMING_NOISY".equals(intent.getAction())) {
                this.f4921b.post(this);
            }
        }

        @Override // java.lang.Runnable
        public final void run() {
            if (b.this.f4919c) {
                n1.this.h0(-1, 3, false);
            }
        }
    }

    public b(Context context, Handler handler, n1.b bVar) {
        this.f4917a = context.getApplicationContext();
        this.f4918b = new a(handler, bVar);
    }

    public final void a() {
        if (this.f4919c) {
            this.f4917a.unregisterReceiver(this.f4918b);
            this.f4919c = false;
        }
    }
}
