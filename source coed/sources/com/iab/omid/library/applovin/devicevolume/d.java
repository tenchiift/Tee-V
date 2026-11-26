package com.iab.omid.library.applovin.devicevolume;

import android.content.Context;
import android.database.ContentObserver;
import android.media.AudioManager;
import android.os.Handler;
import android.provider.Settings;
import com.unity3d.services.core.device.MimeTypes;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Handler f20954a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f20955b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AudioManager f20956c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final com.iab.omid.library.applovin.devicevolume.a f20957d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final c f20958e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final AtomicReference<Float> f20959f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final AtomicBoolean f20960g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final ExecutorService f20961h;

    public class a implements Runnable {

        /* JADX INFO: renamed from: com.iab.omid.library.applovin.devicevolume.d$a$a, reason: collision with other inner class name */
        public class RunnableC0187a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ float f20963a;

            public RunnableC0187a(float f10) {
                this.f20963a = f10;
            }

            @Override // java.lang.Runnable
            public void run() {
                d.this.f20958e.a(this.f20963a);
            }
        }

        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            float fA = d.this.a();
            d.this.f20960g.set(false);
            if (((Float) d.this.f20959f.getAndSet(Float.valueOf(fA))).floatValue() != fA) {
                d.this.f20954a.post(new RunnableC0187a(fA));
            }
        }
    }

    public d(Handler handler, Context context, com.iab.omid.library.applovin.devicevolume.a aVar, c cVar) {
        super(handler);
        this.f20959f = new AtomicReference<>(Float.valueOf(-1.0f));
        this.f20960g = new AtomicBoolean(false);
        this.f20961h = Executors.newSingleThreadExecutor();
        this.f20954a = handler;
        this.f20955b = context;
        this.f20956c = (AudioManager) context.getSystemService(MimeTypes.BASE_TYPE_AUDIO);
        this.f20957d = aVar;
        this.f20958e = cVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float a() {
        return this.f20957d.a(this.f20956c.getStreamVolume(3), this.f20956c.getStreamMaxVolume(3));
    }

    private void d() {
        this.f20961h.submit(new a());
    }

    public void b() {
        d();
        this.f20955b.getContentResolver().registerContentObserver(Settings.System.CONTENT_URI, true, this);
    }

    public void c() {
        this.f20955b.getContentResolver().unregisterContentObserver(this);
    }

    @Override // android.database.ContentObserver
    public void onChange(boolean z10) {
        if (this.f20960g.getAndSet(true)) {
            return;
        }
        d();
    }
}
