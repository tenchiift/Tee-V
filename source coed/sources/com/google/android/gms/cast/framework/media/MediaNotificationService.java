package com.google.android.gms.cast.framework.media;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ComponentName;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.IBinder;
import android.os.RemoteException;
import android.support.v4.media.session.MediaSessionCompat;
import android.text.TextUtils;
import android.util.Log;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.cast.CastDevice;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.common.images.WebImage;
import com.google.android.gms.internal.cast.h0;
import g4.k;
import h0.m;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import k7.a;
import k7.p0;
import k7.s0;
import k7.t0;
import k7.u0;
import k7.v0;
import o7.b;
import t7.g;
import x7.c;

/* JADX INFO: loaded from: classes.dex */
public class MediaNotificationService extends Service {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final b f10549q = new b("MediaNotificationService");

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static s0 f10550r;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public NotificationOptions f10551a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a f10552b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ComponentName f10553c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ComponentName f10554d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int[] f10556f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f10557g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public l7.b f10558h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ImageHints f10559i;
    public Resources j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public v0 f10560k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public k f10561l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public NotificationManager f10562m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Notification f10563n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public j7.b f10564o;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f10555e = new ArrayList();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final t0 f10565p = new t0(this);

    public static List<NotificationAction> b(p0 p0Var) {
        try {
            return p0Var.i();
        } catch (RemoteException e10) {
            Object[] objArr = {"getNotificationActions", p0.class.getSimpleName()};
            b bVar = f10549q;
            Log.e(bVar.f29671a, bVar.d("Unable to call %s on %s.", objArr), e10);
            return null;
        }
    }

    public static int[] d(p0 p0Var) {
        try {
            return p0Var.g();
        } catch (RemoteException e10) {
            Object[] objArr = {"getCompactViewActionIndices", p0.class.getSimpleName()};
            b bVar = f10549q;
            Log.e(bVar.f29671a, bVar.d("Unable to call %s on %s.", objArr), e10);
            return null;
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final h0.k a(String str) {
        int i10;
        int i11;
        PendingIntent broadcast = null;
        switch (str.hashCode()) {
            case -1699820260:
                if (str.equals(MediaIntentReceiver.ACTION_REWIND)) {
                    long j = this.f10557g;
                    Intent intent = new Intent(MediaIntentReceiver.ACTION_REWIND);
                    intent.setComponent(this.f10553c);
                    intent.putExtra(MediaIntentReceiver.EXTRA_SKIP_STEP_MS, j);
                    PendingIntent broadcast2 = PendingIntent.getBroadcast(this, 0, intent, h0.f11012a | 134217728);
                    NotificationOptions notificationOptions = this.f10551a;
                    int i12 = notificationOptions.f10581n;
                    int i13 = notificationOptions.B;
                    if (j == 10000) {
                        i12 = notificationOptions.f10582o;
                        i13 = notificationOptions.C;
                    } else if (j == 30000) {
                        i12 = notificationOptions.f10583p;
                        i13 = notificationOptions.D;
                    }
                    return new h0.k.a(i12, this.j.getString(i13), broadcast2).a();
                }
                break;
            case -945151566:
                if (str.equals(MediaIntentReceiver.ACTION_SKIP_NEXT)) {
                    if (this.f10560k.f26400f) {
                        Intent intent2 = new Intent(MediaIntentReceiver.ACTION_SKIP_NEXT);
                        intent2.setComponent(this.f10553c);
                        broadcast = PendingIntent.getBroadcast(this, 0, intent2, h0.f11012a);
                    }
                    NotificationOptions notificationOptions2 = this.f10551a;
                    return new h0.k.a(notificationOptions2.f10577i, this.j.getString(notificationOptions2.f10589w), broadcast).a();
                }
                break;
            case -945080078:
                if (str.equals(MediaIntentReceiver.ACTION_SKIP_PREV)) {
                    if (this.f10560k.f26401g) {
                        Intent intent3 = new Intent(MediaIntentReceiver.ACTION_SKIP_PREV);
                        intent3.setComponent(this.f10553c);
                        broadcast = PendingIntent.getBroadcast(this, 0, intent3, h0.f11012a);
                    }
                    NotificationOptions notificationOptions3 = this.f10551a;
                    return new h0.k.a(notificationOptions3.j, this.j.getString(notificationOptions3.f10590x), broadcast).a();
                }
                break;
            case -668151673:
                if (str.equals(MediaIntentReceiver.ACTION_STOP_CASTING)) {
                    Intent intent4 = new Intent(MediaIntentReceiver.ACTION_STOP_CASTING);
                    intent4.setComponent(this.f10553c);
                    PendingIntent broadcast3 = PendingIntent.getBroadcast(this, 0, intent4, h0.f11012a);
                    NotificationOptions notificationOptions4 = this.f10551a;
                    return new h0.k.a(notificationOptions4.f10584q, this.j.getString(notificationOptions4.E), broadcast3).a();
                }
                break;
            case -124479363:
                if (str.equals(MediaIntentReceiver.ACTION_DISCONNECT)) {
                    Intent intent5 = new Intent(MediaIntentReceiver.ACTION_DISCONNECT);
                    intent5.setComponent(this.f10553c);
                    PendingIntent broadcast4 = PendingIntent.getBroadcast(this, 0, intent5, h0.f11012a);
                    NotificationOptions notificationOptions5 = this.f10551a;
                    return new h0.k.a(notificationOptions5.f10584q, this.j.getString(notificationOptions5.E, ""), broadcast4).a();
                }
                break;
            case 235550565:
                if (str.equals(MediaIntentReceiver.ACTION_TOGGLE_PLAYBACK)) {
                    v0 v0Var = this.f10560k;
                    int i14 = v0Var.f26397c;
                    boolean z10 = v0Var.f26396b;
                    if (i14 == 2) {
                        NotificationOptions notificationOptions6 = this.f10551a;
                        i10 = notificationOptions6.f10574f;
                        i11 = notificationOptions6.f10587t;
                    } else {
                        NotificationOptions notificationOptions7 = this.f10551a;
                        i10 = notificationOptions7.f10575g;
                        i11 = notificationOptions7.u;
                    }
                    if (!z10) {
                        i10 = this.f10551a.f10576h;
                    }
                    if (!z10) {
                        i11 = this.f10551a.f10588v;
                    }
                    Intent intent6 = new Intent(MediaIntentReceiver.ACTION_TOGGLE_PLAYBACK);
                    intent6.setComponent(this.f10553c);
                    return new h0.k.a(i10, this.j.getString(i11), PendingIntent.getBroadcast(this, 0, intent6, h0.f11012a)).a();
                }
                break;
            case 1362116196:
                if (str.equals(MediaIntentReceiver.ACTION_FORWARD)) {
                    long j10 = this.f10557g;
                    Intent intent7 = new Intent(MediaIntentReceiver.ACTION_FORWARD);
                    intent7.setComponent(this.f10553c);
                    intent7.putExtra(MediaIntentReceiver.EXTRA_SKIP_STEP_MS, j10);
                    PendingIntent broadcast5 = PendingIntent.getBroadcast(this, 0, intent7, h0.f11012a | 134217728);
                    NotificationOptions notificationOptions8 = this.f10551a;
                    int i15 = notificationOptions8.f10578k;
                    int i16 = notificationOptions8.f10591y;
                    if (j10 == 10000) {
                        i15 = notificationOptions8.f10579l;
                        i16 = notificationOptions8.f10592z;
                    } else if (j10 == 30000) {
                        i15 = notificationOptions8.f10580m;
                        i16 = notificationOptions8.A;
                    }
                    return new h0.k.a(i15, this.j.getString(i16), broadcast5).a();
                }
                break;
        }
        Object[] objArr = {str};
        b bVar = f10549q;
        Log.e(bVar.f29671a, bVar.d("Action: %s is not a pre-defined action.", objArr));
        return null;
    }

    public final void c() {
        PendingIntent broadcast;
        h0.k kVarA;
        if (this.f10560k == null) {
            return;
        }
        k kVar = this.f10561l;
        Bitmap bitmap = kVar == null ? null : (Bitmap) kVar.f23162c;
        m mVar = new m(this, "cast_media_notification");
        mVar.d(bitmap);
        mVar.f23648v.icon = this.f10551a.f10573e;
        mVar.f23633e = m.b(this.f10560k.f26398d);
        int i10 = 0;
        mVar.f23634f = m.b(this.j.getString(this.f10551a.f10586s, this.f10560k.f26399e));
        mVar.c(2, true);
        mVar.j = false;
        mVar.f23645r = 1;
        ComponentName componentName = this.f10554d;
        if (componentName == null) {
            broadcast = null;
        } else {
            Intent intent = new Intent();
            intent.putExtra("targetActivity", componentName);
            intent.setAction(componentName.flattenToString());
            broadcast = PendingIntent.getBroadcast(this, 1, intent, h0.f11012a | 134217728);
        }
        if (broadcast != null) {
            mVar.f23635g = broadcast;
        }
        p0 p0Var = this.f10551a.F;
        b bVar = f10549q;
        if (p0Var != null) {
            Log.i(bVar.f29671a, bVar.d("actionsProvider != null", new Object[0]));
            int[] iArrD = d(p0Var);
            this.f10556f = iArrD != null ? (int[]) iArrD.clone() : null;
            List<NotificationAction> listB = b(p0Var);
            this.f10555e = new ArrayList();
            if (listB != null) {
                for (NotificationAction notificationAction : listB) {
                    String str = notificationAction.f10566a;
                    if (str.equals(MediaIntentReceiver.ACTION_TOGGLE_PLAYBACK) || str.equals(MediaIntentReceiver.ACTION_SKIP_NEXT) || str.equals(MediaIntentReceiver.ACTION_SKIP_PREV) || str.equals(MediaIntentReceiver.ACTION_FORWARD) || str.equals(MediaIntentReceiver.ACTION_REWIND) || str.equals(MediaIntentReceiver.ACTION_STOP_CASTING) || str.equals(MediaIntentReceiver.ACTION_DISCONNECT)) {
                        kVarA = a(str);
                    } else {
                        Intent intent2 = new Intent(str);
                        intent2.setComponent(this.f10553c);
                        kVarA = new h0.k.a(notificationAction.f10567b, notificationAction.f10568c, PendingIntent.getBroadcast(this, 0, intent2, h0.f11012a)).a();
                    }
                    if (kVarA != null) {
                        this.f10555e.add(kVarA);
                    }
                }
            }
        } else {
            Log.i(bVar.f29671a, bVar.d("actionsProvider == null", new Object[0]));
            this.f10555e = new ArrayList();
            ArrayList arrayList = this.f10551a.f10569a;
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                h0.k kVarA2 = a((String) obj);
                if (kVarA2 != null) {
                    this.f10555e.add(kVarA2);
                }
            }
            int[] iArr = this.f10551a.f10570b;
            this.f10556f = (int[]) Arrays.copyOf(iArr, iArr.length).clone();
        }
        ArrayList arrayList2 = this.f10555e;
        int size2 = arrayList2.size();
        while (i10 < size2) {
            Object obj2 = arrayList2.get(i10);
            i10++;
            h0.k kVar2 = (h0.k) obj2;
            if (kVar2 != null) {
                mVar.f23630b.add(kVar2);
            }
        }
        o1.a aVar = new o1.a();
        int[] iArr2 = this.f10556f;
        if (iArr2 != null) {
            aVar.f29255b = iArr2;
        }
        MediaSessionCompat.Token token = this.f10560k.f26395a;
        if (token != null) {
            aVar.f29256c = token;
        }
        mVar.e(aVar);
        Notification notificationA = mVar.a();
        this.f10563n = notificationA;
        startForeground(1, notificationA);
    }

    @Override // android.app.Service
    @RecentlyNullable
    public final IBinder onBind(@RecentlyNonNull Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public final void onCreate() {
        this.f10562m = (NotificationManager) getSystemService("notification");
        j7.b bVarC = j7.b.c(this);
        this.f10564o = bVarC;
        bVarC.getClass();
        g.b("Must be called from the main thread.");
        CastMediaOptions castMediaOptions = bVarC.f25576e.f10519f;
        g.f(castMediaOptions);
        NotificationOptions notificationOptions = castMediaOptions.f10543d;
        g.f(notificationOptions);
        this.f10551a = notificationOptions;
        this.f10552b = castMediaOptions.f();
        this.j = getResources();
        this.f10553c = new ComponentName(getApplicationContext(), castMediaOptions.f10540a);
        if (TextUtils.isEmpty(this.f10551a.f10572d)) {
            this.f10554d = null;
        } else {
            this.f10554d = new ComponentName(getApplicationContext(), this.f10551a.f10572d);
        }
        NotificationOptions notificationOptions2 = this.f10551a;
        this.f10557g = notificationOptions2.f10571c;
        int dimensionPixelSize = this.j.getDimensionPixelSize(notificationOptions2.f10585r);
        this.f10559i = new ImageHints(1, dimensionPixelSize, dimensionPixelSize);
        this.f10558h = new l7.b(getApplicationContext(), this.f10559i);
        ComponentName componentName = this.f10554d;
        if (componentName != null) {
            registerReceiver(this.f10565p, new IntentFilter(componentName.flattenToString()));
        }
        if (c.a()) {
            NotificationChannel notificationChannel = new NotificationChannel("cast_media_notification", "Cast", 2);
            notificationChannel.setShowBadge(false);
            this.f10562m.createNotificationChannel(notificationChannel);
        }
    }

    @Override // android.app.Service
    public final void onDestroy() {
        l7.b bVar = this.f10558h;
        if (bVar != null) {
            bVar.b();
            bVar.f27504e = null;
        }
        if (this.f10554d != null) {
            try {
                unregisterReceiver(this.f10565p);
            } catch (IllegalArgumentException e10) {
                b bVar2 = f10549q;
                Log.e(bVar2.f29671a, bVar2.d("Unregistering trampoline BroadcastReceiver failed", new Object[0]), e10);
            }
        }
        f10550r = null;
        this.f10562m.cancel(1);
    }

    @Override // android.app.Service
    public final int onStartCommand(@RecentlyNonNull Intent intent, int i10, int i11) {
        WebImage webImageA;
        v0 v0Var;
        MediaInfo mediaInfo = (MediaInfo) intent.getParcelableExtra("extra_media_info");
        g.f(mediaInfo);
        MediaMetadata mediaMetadata = mediaInfo.f10400d;
        g.f(mediaMetadata);
        List<WebImage> list = mediaMetadata.f10435a;
        int intExtra = intent.getIntExtra("extra_remote_media_client_player_state", 0);
        CastDevice castDevice = (CastDevice) intent.getParcelableExtra("extra_cast_device");
        g.f(castDevice);
        boolean z10 = intExtra == 2;
        int i12 = mediaInfo.f10398b;
        String strF = mediaMetadata.f("com.google.android.gms.cast.metadata.TITLE");
        String str = castDevice.f10366d;
        MediaSessionCompat.Token token = (MediaSessionCompat.Token) intent.getParcelableExtra("extra_media_session_token");
        boolean booleanExtra = intent.getBooleanExtra("extra_can_skip_next", false);
        boolean booleanExtra2 = intent.getBooleanExtra("extra_can_skip_prev", false);
        v0 v0Var2 = new v0(z10, i12, strF, str, token, booleanExtra, booleanExtra2);
        if (intent.getBooleanExtra("extra_media_notification_force_update", false) || (v0Var = this.f10560k) == null || z10 != v0Var.f26396b || i12 != v0Var.f26397c || !o7.a.d(strF, v0Var.f26398d) || !o7.a.d(str, v0Var.f26399e) || booleanExtra != v0Var.f26400f || booleanExtra2 != v0Var.f26401g) {
            this.f10560k = v0Var2;
            c();
        }
        if (this.f10552b != null) {
            int i13 = this.f10559i.f10546a;
            webImageA = a.a(mediaMetadata);
        } else {
            webImageA = (list == null || list.isEmpty()) ? null : list.get(0);
        }
        k kVar = new k(webImageA);
        Uri uri = (Uri) kVar.f23161b;
        k kVar2 = this.f10561l;
        if (kVar2 == null || !o7.a.d(uri, (Uri) kVar2.f23161b)) {
            l7.b bVar = this.f10558h;
            bVar.f27504e = new u0(this, kVar);
            bVar.a(uri);
        }
        startForeground(1, this.f10563n);
        f10550r = new s0(this, i11);
        return 2;
    }
}
