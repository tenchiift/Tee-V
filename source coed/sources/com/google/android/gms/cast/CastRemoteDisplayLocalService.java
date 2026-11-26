package com.google.android.gms.cast;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.internal.cast.i0;
import i7.c;
import i7.d;
import i7.g;
import i7.h;
import i7.i;
import java.util.concurrent.atomic.AtomicBoolean;
import o7.b;
import r7.a;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class CastRemoteDisplayLocalService extends Service {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b f10379d = new b("CastRDLocalService");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Object f10380e = null;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f10381a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public d f10382b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i f10383c;

    static {
        new AtomicBoolean(false);
    }

    public CastRemoteDisplayLocalService() {
        new g(this);
        this.f10383c = new i();
    }

    public final void a(String str) {
        f10379d.a("[Instance: %s] %s", this, str);
    }

    @Override // android.app.Service
    @RecentlyNonNull
    public final IBinder onBind(@RecentlyNonNull Intent intent) {
        a("onBind");
        return this.f10383c;
    }

    @Override // android.app.Service
    public final void onCreate() {
        a("onCreate");
        super.onCreate();
        new i0(getMainLooper()).postDelayed(new h(this), 100L);
        if (this.f10382b == null) {
            int i10 = c.f24428a;
            d dVar = new d(this, d.j, a.c.f32101a, r7.c.a.f32112c);
            new b("CastRemoteDisplay");
            this.f10382b = dVar;
        }
        if (x7.c.a()) {
            NotificationManager notificationManager = (NotificationManager) getSystemService(NotificationManager.class);
            NotificationChannel notificationChannel = new NotificationChannel("cast_remote_display_local_service", getString(R.string.cast_notification_default_channel_name), 2);
            notificationChannel.setShowBadge(false);
            notificationManager.createNotificationChannel(notificationChannel);
        }
    }

    @Override // android.app.Service
    public final int onStartCommand(@RecentlyNonNull Intent intent, int i10, int i11) {
        a("onStartCommand");
        this.f10381a = true;
        return 2;
    }
}
