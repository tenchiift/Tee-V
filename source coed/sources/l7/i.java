package l7;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import android.os.Parcel;
import android.os.SystemClock;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.session.MediaSessionCompat;
import android.support.v4.media.session.PlaybackStateCompat;
import android.text.TextUtils;
import android.util.Log;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.MediaQueueItem;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.framework.CastOptions;
import com.google.android.gms.cast.framework.ReconnectionService;
import com.google.android.gms.cast.framework.media.CastMediaOptions;
import com.google.android.gms.cast.framework.media.MediaNotificationService;
import com.google.android.gms.cast.framework.media.NotificationAction;
import com.google.android.gms.cast.framework.media.NotificationOptions;
import com.google.android.gms.common.api.internal.w;
import com.google.android.gms.common.api.internal.z;
import com.google.android.gms.common.images.WebImage;
import com.google.android.gms.internal.cast.h0;
import com.google.android.gms.internal.cast.i0;
import java.util.ArrayList;
import java.util.List;
import k7.p0;
import k7.s0;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class i implements k7.d.b {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final o7.b f27511m = new o7.b("MediaSessionManager");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f27512a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CastOptions f27513b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final com.google.android.gms.internal.cast.g f27514c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ComponentName f27515d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f27516e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final b f27517f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final i0 f27518g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w f27519h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k7.d f27520i;
    public CastDevice j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public MediaSessionCompat f27521k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f27522l;

    public i(Context context, CastOptions castOptions, com.google.android.gms.internal.cast.g gVar) {
        this.f27512a = context;
        this.f27513b = castOptions;
        this.f27514c = gVar;
        CastMediaOptions castMediaOptions = castOptions.f10519f;
        if (castMediaOptions == null || TextUtils.isEmpty(castMediaOptions.f10541b)) {
            this.f27515d = null;
        } else {
            this.f27515d = new ComponentName(context, castOptions.f10519f.f10541b);
        }
        b bVar = new b(context);
        this.f27516e = bVar;
        bVar.f27504e = new ea.d(this);
        b bVar2 = new b(context);
        this.f27517f = bVar2;
        bVar2.f27504e = new z(this);
        this.f27518g = new i0(Looper.getMainLooper());
        this.f27519h = new w(this, 1);
    }

    @Override // k7.d.b
    public final void a() {
        f();
    }

    @Override // k7.d.b
    public final void b() {
        f();
    }

    public final void c(k7.d dVar, CastDevice castDevice) {
        CastOptions castOptions;
        CastMediaOptions castMediaOptions;
        if (this.f27522l || (castOptions = this.f27513b) == null || (castMediaOptions = castOptions.f10519f) == null || dVar == null || castDevice == null) {
            return;
        }
        this.f27520i = dVar;
        t7.g.b("Must be called from the main thread.");
        dVar.f26338g.add(this);
        this.j = castDevice;
        String str = castMediaOptions.f10540a;
        Context context = this.f27512a;
        ComponentName componentName = new ComponentName(context, str);
        Intent intent = new Intent("android.intent.action.MEDIA_BUTTON");
        intent.setComponent(componentName);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, 0, intent, h0.f11012a);
        if (castMediaOptions.f10545f) {
            this.f27521k = new MediaSessionCompat(context, "CastMediaSession", componentName, broadcast);
            o(0, null);
            CastDevice castDevice2 = this.j;
            if (castDevice2 != null && !TextUtils.isEmpty(castDevice2.f10366d)) {
                MediaSessionCompat mediaSessionCompat = this.f27521k;
                Bundle bundle = new Bundle();
                String string = context.getResources().getString(R.string.cast_casting_to_device, this.j.f10366d);
                v.a<String, Integer> aVar = MediaMetadataCompat.f1151d;
                if (aVar.containsKey("android.media.metadata.ALBUM_ARTIST") && aVar.get("android.media.metadata.ALBUM_ARTIST").intValue() != 1) {
                    throw new IllegalArgumentException("The android.media.metadata.ALBUM_ARTIST key cannot be used to put a String");
                }
                bundle.putCharSequence("android.media.metadata.ALBUM_ARTIST", string);
                mediaSessionCompat.f(new MediaMetadataCompat(bundle));
            }
            this.f27521k.e(new h(this), null);
            this.f27521k.d(true);
            this.f27514c.e1(this.f27521k);
        }
        this.f27522l = true;
        f();
    }

    @Override // k7.d.b
    public final void d() {
        f();
    }

    @Override // k7.d.b
    public final void e() {
    }

    /* JADX WARN: Code duplicated, block: B:68:0x0117  */
    /* JADX WARN: Code duplicated, block: B:84:0x0158  */
    /* JADX WARN: Code duplicated, block: B:87:0x0173  */
    /* JADX WARN: Code duplicated, block: B:88:0x0177  */
    public final void f() {
        NotificationOptions notificationOptions;
        Intent intent;
        Context context;
        MediaSessionCompat mediaSessionCompat;
        int i10;
        boolean z10;
        boolean z11;
        int length;
        MediaQueueItem mediaQueueItemE;
        MediaInfo mediaInfo;
        k7.d dVar = this.f27520i;
        if (dVar == null) {
            return;
        }
        MediaInfo mediaInfoF = dVar.f();
        int i11 = 6;
        if (!this.f27520i.k()) {
            if (this.f27520i.o()) {
                i11 = 3;
            } else if (this.f27520i.n()) {
                i11 = 2;
            } else if (!this.f27520i.m() || (mediaQueueItemE = this.f27520i.e()) == null || (mediaInfo = mediaQueueItemE.f10453a) == null) {
                i11 = 0;
            } else {
                mediaInfoF = mediaInfo;
            }
        }
        if (mediaInfoF == null || mediaInfoF.f10400d == null) {
            i11 = 0;
        }
        o(i11, mediaInfoF);
        if (!this.f27520i.j()) {
            k();
            m();
            return;
        }
        if (i11 != 0) {
            if (this.j != null) {
                o7.b bVar = MediaNotificationService.f10549q;
                CastMediaOptions castMediaOptions = this.f27513b.f10519f;
                if (castMediaOptions != null && (notificationOptions = castMediaOptions.f10543d) != null) {
                    p0 p0Var = notificationOptions.F;
                    if (p0Var == null) {
                        context = this.f27512a;
                        intent = new Intent(context, (Class<?>) MediaNotificationService.class);
                        intent.putExtra("extra_media_notification_force_update", false);
                        intent.setPackage(context.getPackageName());
                        intent.setAction("com.google.android.gms.cast.framework.action.UPDATE_NOTIFICATION");
                        intent.putExtra("extra_media_info", this.f27520i.f());
                        intent.putExtra("extra_remote_media_client_player_state", this.f27520i.h());
                        intent.putExtra("extra_cast_device", this.j);
                        mediaSessionCompat = this.f27521k;
                        if (mediaSessionCompat != null) {
                            intent.putExtra("extra_media_session_token", mediaSessionCompat.f1180a.f1198b);
                        }
                        MediaStatus mediaStatusG = this.f27520i.g();
                        i10 = mediaStatusG.f10477p;
                        if (i10 != 1 || i10 == 2 || i10 == 3) {
                            z10 = true;
                            z11 = true;
                        } else {
                            Integer num = mediaStatusG.f10483w.get(mediaStatusG.f10465c);
                            if (num != null) {
                                z11 = num.intValue() > 0;
                                z10 = num.intValue() < mediaStatusG.f10478q.size() + (-1);
                            } else {
                                z10 = false;
                                z11 = false;
                            }
                        }
                        intent.putExtra("extra_can_skip_next", z10);
                        intent.putExtra("extra_can_skip_prev", z11);
                        f27511m.a("Starting notification service.", new Object[0]);
                        if (Build.VERSION.SDK_INT >= 26) {
                            context.startForegroundService(intent);
                        } else {
                            context.startService(intent);
                        }
                    } else {
                        List<NotificationAction> listB = MediaNotificationService.b(p0Var);
                        int[] iArrD = MediaNotificationService.d(p0Var);
                        int size = listB == null ? 0 : listB.size();
                        if (listB == null || listB.isEmpty()) {
                            Log.e(bVar.f29671a, bVar.d(k7.c.class.getSimpleName().concat(" doesn't provide any action."), new Object[0]));
                        } else if (listB.size() > 5) {
                            Log.e(bVar.f29671a, bVar.d(k7.c.class.getSimpleName().concat(" provides more than 5 actions."), new Object[0]));
                        } else if (iArrD == null || (length = iArrD.length) == 0) {
                            Log.e(bVar.f29671a, bVar.d(k7.c.class.getSimpleName().concat(" doesn't provide any actions for compact view."), new Object[0]));
                        } else {
                            int i12 = 0;
                            while (true) {
                                if (i12 >= length) {
                                    context = this.f27512a;
                                    intent = new Intent(context, (Class<?>) MediaNotificationService.class);
                                    intent.putExtra("extra_media_notification_force_update", false);
                                    intent.setPackage(context.getPackageName());
                                    intent.setAction("com.google.android.gms.cast.framework.action.UPDATE_NOTIFICATION");
                                    intent.putExtra("extra_media_info", this.f27520i.f());
                                    intent.putExtra("extra_remote_media_client_player_state", this.f27520i.h());
                                    intent.putExtra("extra_cast_device", this.j);
                                    mediaSessionCompat = this.f27521k;
                                    if (mediaSessionCompat != null) {
                                        intent.putExtra("extra_media_session_token", mediaSessionCompat.f1180a.f1198b);
                                    }
                                    MediaStatus mediaStatusG2 = this.f27520i.g();
                                    i10 = mediaStatusG2.f10477p;
                                    if (i10 != 1) {
                                        z10 = true;
                                        z11 = true;
                                    } else {
                                        z10 = true;
                                        z11 = true;
                                    }
                                    intent.putExtra("extra_can_skip_next", z10);
                                    intent.putExtra("extra_can_skip_prev", z11);
                                    f27511m.a("Starting notification service.", new Object[0]);
                                    if (Build.VERSION.SDK_INT >= 26) {
                                        context.startForegroundService(intent);
                                    } else {
                                        context.startService(intent);
                                    }
                                } else {
                                    int i13 = iArrD[i12];
                                    if (i13 < 0 || i13 >= size) {
                                        Log.e(bVar.f29671a, bVar.d(k7.c.class.getSimpleName().concat("provides a compact view action whose index is out of bounds."), new Object[0]));
                                    } else {
                                        i12++;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            if (this.f27520i.m()) {
                return;
            }
            j(true);
        }
    }

    public final Uri g(MediaMetadata mediaMetadata) {
        WebImage webImageA;
        CastOptions castOptions = this.f27513b;
        if (castOptions.f10519f.f() != null) {
            castOptions.f10519f.f().getClass();
            webImageA = k7.a.a(mediaMetadata);
        } else {
            List<WebImage> list = mediaMetadata.f10435a;
            webImageA = (list == null || list.isEmpty()) ? null : mediaMetadata.f10435a.get(0);
        }
        if (webImageA == null) {
            return null;
        }
        return webImageA.f10805b;
    }

    public final MediaMetadataCompat.b h() {
        android.media.MediaMetadata metadata;
        MediaSessionCompat mediaSessionCompat = this.f27521k;
        MediaMetadataCompat mediaMetadataCompat = null;
        if (mediaSessionCompat != null && (metadata = mediaSessionCompat.f1181b.f1162a.f1164a.getMetadata()) != null) {
            v.a<String, Integer> aVar = MediaMetadataCompat.f1151d;
            Parcel parcelObtain = Parcel.obtain();
            metadata.writeToParcel(parcelObtain, 0);
            parcelObtain.setDataPosition(0);
            MediaMetadataCompat mediaMetadataCompatCreateFromParcel = MediaMetadataCompat.CREATOR.createFromParcel(parcelObtain);
            parcelObtain.recycle();
            mediaMetadataCompatCreateFromParcel.f1156b = metadata;
            mediaMetadataCompat = mediaMetadataCompatCreateFromParcel;
        }
        return mediaMetadataCompat == null ? new MediaMetadataCompat.b() : new MediaMetadataCompat.b(mediaMetadataCompat);
    }

    public final void i(Bitmap bitmap, int i10) {
        MediaSessionCompat mediaSessionCompat = this.f27521k;
        if (mediaSessionCompat == null) {
            return;
        }
        if (i10 != 0) {
            if (i10 == 3) {
                MediaMetadataCompat.b bVarH = h();
                bVarH.b("android.media.metadata.ALBUM_ART", bitmap);
                mediaSessionCompat.f(bVarH.a());
                return;
            }
            return;
        }
        if (bitmap != null) {
            MediaMetadataCompat.b bVarH2 = h();
            bVarH2.b("android.media.metadata.DISPLAY_ICON", bitmap);
            mediaSessionCompat.f(bVarH2.a());
        } else {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
            bitmapCreateBitmap.eraseColor(0);
            MediaSessionCompat mediaSessionCompat2 = this.f27521k;
            MediaMetadataCompat.b bVarH3 = h();
            bVarH3.b("android.media.metadata.DISPLAY_ICON", bitmapCreateBitmap);
            mediaSessionCompat2.f(bVarH3.a());
        }
    }

    public final void j(boolean z10) {
        if (this.f27513b.f10520g) {
            i0 i0Var = this.f27518g;
            w wVar = this.f27519h;
            i0Var.removeCallbacks(wVar);
            Context context = this.f27512a;
            Intent intent = new Intent(context, (Class<?>) ReconnectionService.class);
            intent.setPackage(context.getPackageName());
            try {
                context.startService(intent);
            } catch (IllegalStateException unused) {
                if (z10) {
                    i0Var.postDelayed(wVar, 1000L);
                }
            }
        }
    }

    public final void k() {
        if (this.f27513b.f10519f.f10543d == null) {
            return;
        }
        f27511m.a("Stopping notification service.", new Object[0]);
        if (Build.VERSION.SDK_INT >= 26) {
            s0 s0Var = MediaNotificationService.f10550r;
            if (s0Var != null) {
                s0Var.run();
                return;
            }
            return;
        }
        Context context = this.f27512a;
        Intent intent = new Intent(context, (Class<?>) MediaNotificationService.class);
        intent.setPackage(context.getPackageName());
        intent.setAction("com.google.android.gms.cast.framework.action.UPDATE_NOTIFICATION");
        context.stopService(intent);
    }

    @Override // k7.d.b
    public final void l() {
        f();
    }

    public final void m() {
        if (this.f27513b.f10520g) {
            this.f27518g.removeCallbacks(this.f27519h);
            Context context = this.f27512a;
            Intent intent = new Intent(context, (Class<?>) ReconnectionService.class);
            intent.setPackage(context.getPackageName());
            context.stopService(intent);
        }
    }

    @Override // k7.d.b
    public final void n() {
        f();
    }

    public final void o(int i10, MediaInfo mediaInfo) {
        PendingIntent activity;
        MediaSessionCompat mediaSessionCompat = this.f27521k;
        if (mediaSessionCompat == null) {
            return;
        }
        if (i10 == 0) {
            mediaSessionCompat.g(new PlaybackStateCompat(0, 0L, 0L, 1.0f, 0L, 0, null, SystemClock.elapsedRealtime(), new ArrayList(), -1L, null));
            this.f27521k.f(new MediaMetadataCompat(new Bundle()));
            return;
        }
        this.f27521k.g(new PlaybackStateCompat(i10, this.f27520i.l() ? 0L : this.f27520i.d(), 0L, 1.0f, true != this.f27520i.l() ? 768L : 512L, 0, null, SystemClock.elapsedRealtime(), new ArrayList(), -1L, null));
        MediaSessionCompat mediaSessionCompat2 = this.f27521k;
        ComponentName componentName = this.f27515d;
        if (componentName == null) {
            activity = null;
        } else {
            Intent intent = new Intent();
            intent.setComponent(componentName);
            activity = PendingIntent.getActivity(this.f27512a, 0, intent, h0.f11012a | 134217728);
        }
        mediaSessionCompat2.f1180a.f1197a.setSessionActivity(activity);
        if (this.f27521k == null) {
            return;
        }
        MediaMetadata mediaMetadata = mediaInfo.f10400d;
        long j = this.f27520i.l() ? 0L : mediaInfo.f10401e;
        MediaMetadataCompat.b bVarH = h();
        bVarH.d("android.media.metadata.TITLE", mediaMetadata.f("com.google.android.gms.cast.metadata.TITLE"));
        bVarH.d("android.media.metadata.DISPLAY_TITLE", mediaMetadata.f("com.google.android.gms.cast.metadata.TITLE"));
        bVarH.d("android.media.metadata.DISPLAY_SUBTITLE", mediaMetadata.f("com.google.android.gms.cast.metadata.SUBTITLE"));
        bVarH.c("android.media.metadata.DURATION", j);
        this.f27521k.f(bVarH.a());
        Uri uriG = g(mediaMetadata);
        if (uriG != null) {
            this.f27516e.a(uriG);
        } else {
            i(null, 0);
        }
        Uri uriG2 = g(mediaMetadata);
        if (uriG2 != null) {
            this.f27517f.a(uriG2);
        } else {
            i(null, 3);
        }
    }
}
