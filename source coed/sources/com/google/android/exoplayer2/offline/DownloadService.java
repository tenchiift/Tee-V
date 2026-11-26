package com.google.android.exoplayer2.offline;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class DownloadService extends Service {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final HashMap<Class<? extends DownloadService>, a> f9680c = new HashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f9681a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f9682b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public DownloadService f9683a;

        public a() {
            throw null;
        }
    }

    public abstract e6.a a();

    public abstract f6.a b();

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        throw new UnsupportedOperationException();
    }

    @Override // android.app.Service
    public final void onCreate() {
        a aVar = f9680c.get(getClass());
        if (aVar == null) {
            a().getClass();
            throw null;
        }
        d7.a.d(aVar.f9683a == null);
        aVar.f9683a = this;
        throw null;
    }

    @Override // android.app.Service
    public final void onDestroy() {
        a aVar = f9680c.get(getClass());
        aVar.getClass();
        d7.a.d(aVar.f9683a == this);
        aVar.f9683a = null;
    }

    @Override // android.app.Service
    public final int onStartCommand(Intent intent, int i10, int i11) {
        this.f9681a = i11;
        this.f9682b = false;
        if (intent != null) {
            String action = intent.getAction();
            intent.getStringExtra("content_id");
            if (!intent.getBooleanExtra("foreground", false)) {
                "com.google.android.exoplayer.downloadService.action.RESTART".equals(action);
            }
        }
        throw null;
    }

    @Override // android.app.Service
    public final void onTaskRemoved(Intent intent) {
        this.f9682b = true;
    }
}
