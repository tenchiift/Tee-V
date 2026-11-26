package com.google.android.exoplayer2.ui;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.support.v4.media.session.MediaSessionCompat;
import c5.d1;
import c5.f1;
import c5.g1;
import c5.n1;
import c5.q1;
import c5.t0;
import c5.u0;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.j0;
import h0.m;
import h0.q;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import pg.n;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class d {
    public static int F;
    public final boolean A;
    public int B;
    public final int C;
    public final int D;
    public final boolean E;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10198a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10199b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10200c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f10201d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Handler f10202e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final q f10203f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final IntentFilter f10204g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f10205h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f10206i;
    public final HashMap j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Map<String, h0.k> f10207k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final PendingIntent f10208l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f10209m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public m f10210n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ArrayList f10211o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public g1 f10212p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public c5.h f10213q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f10214r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f10215s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public MediaSessionCompat.Token f10216t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f10217v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final boolean f10218w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final boolean f10219x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final boolean f10220y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f10221z;

    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            d dVar = d.this;
            int i10 = dVar.f10209m;
            g1 g1Var = dVar.f10212p;
            if (g1Var != null && dVar.f10214r && intent.getIntExtra("INSTANCE_ID", i10) == i10) {
                String action = intent.getAction();
                if ("com.google.android.exoplayer.play".equals(action)) {
                    if (g1Var.k() == 1) {
                        dVar.f10213q.getClass();
                        g1Var.j();
                    } else if (g1Var.k() == 4) {
                        c5.h hVar = dVar.f10213q;
                        int iH = g1Var.h();
                        hVar.getClass();
                        g1Var.z(iH, -9223372036854775807L);
                    }
                    dVar.f10213q.getClass();
                    g1Var.m(true);
                    return;
                }
                if ("com.google.android.exoplayer.pause".equals(action)) {
                    dVar.f10213q.getClass();
                    g1Var.m(false);
                    return;
                }
                if ("com.google.android.exoplayer.prev".equals(action)) {
                    dVar.f10213q.getClass();
                    g1Var.i();
                    return;
                }
                if ("com.google.android.exoplayer.rewind".equals(action)) {
                    dVar.f10213q.i(g1Var);
                    return;
                }
                if ("com.google.android.exoplayer.ffwd".equals(action)) {
                    dVar.f10213q.d(g1Var);
                    return;
                }
                if ("com.google.android.exoplayer.next".equals(action)) {
                    dVar.f10213q.getClass();
                    g1Var.x();
                } else if ("com.google.android.exoplayer.stop".equals(action)) {
                    dVar.f10213q.getClass();
                    g1Var.D(true);
                } else if ("com.google.android.exoplayer.dismiss".equals(action)) {
                    dVar.e();
                }
            }
        }
    }

    public class b implements g1.d {
        public b() {
        }

        @Override // e7.j
        public final /* synthetic */ void A(int i10, int i11) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void C(TrackGroupArray trackGroupArray, b7.g gVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void E(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void F(g5.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void H(d1 d1Var) {
        }

        @Override // e7.j
        public final /* synthetic */ void I(e7.q qVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void J(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void L(int i10, boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void M(float f10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void P(int i10, g1.e eVar, g1.e eVar2) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void R(t0 t0Var, int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void S(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void V(d1 d1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void Z(boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void a(boolean z10) {
        }

        @Override // e7.j
        public final /* synthetic */ void b(int i10, float f10, int i11, int i12) {
        }

        @Override // e7.j
        public final /* synthetic */ void c() {
        }

        @Override // r6.j
        public final /* synthetic */ void e(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void f() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void g(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void h(boolean z10) {
        }

        @Override // c5.g1.b
        public final void i(g1 g1Var, g1.c cVar) {
            if (cVar.a(5, 6, 8, 0, 13, 12, 9, 10, 15)) {
                Handler handler = d.this.f10202e;
                if (handler.hasMessages(0)) {
                    return;
                }
                handler.sendEmptyMessage(0);
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void j(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void k(u0 u0Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void m(f1 f1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void n(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void p(boolean z10) {
        }

        @Override // y5.c
        public final /* synthetic */ void r(Metadata metadata) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void t(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void u(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void w(g1.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void x(q1 q1Var, int i10) {
        }
    }

    public d(Context context, String str, n nVar) {
        Context applicationContext = context.getApplicationContext();
        this.f10198a = applicationContext;
        this.f10199b = str;
        this.f10200c = 1337;
        this.f10201d = nVar;
        this.B = R.drawable.exo_notification_small_icon;
        this.f10213q = new c5.h();
        int i10 = F;
        F = i10 + 1;
        this.f10209m = i10;
        Looper mainLooper = Looper.getMainLooper();
        Handler.Callback callback = new Handler.Callback() { // from class: com.google.android.exoplayer2.ui.c
            @Override // android.os.Handler.Callback
            public final boolean handleMessage(Message message) {
                int i11 = message.what;
                d dVar = this.f10197a;
                if (i11 == 0) {
                    g1 g1Var = dVar.f10212p;
                    if (g1Var != null) {
                        dVar.d(g1Var, null);
                    }
                } else {
                    if (i11 != 1) {
                        return false;
                    }
                    g1 g1Var2 = dVar.f10212p;
                    if (g1Var2 != null && dVar.f10214r && dVar.f10215s == message.arg1) {
                        dVar.d(g1Var2, (Bitmap) message.obj);
                        return true;
                    }
                }
                return true;
            }
        };
        int i11 = j0.f21513a;
        this.f10202e = new Handler(mainLooper, callback);
        this.f10203f = new q(applicationContext);
        this.f10205h = new b();
        this.f10206i = new a();
        this.f10204g = new IntentFilter();
        this.u = true;
        this.f10217v = true;
        this.f10220y = true;
        this.f10218w = true;
        this.f10219x = true;
        this.A = true;
        this.E = true;
        this.D = -1;
        this.f10221z = 1;
        this.C = 1;
        HashMap map = new HashMap();
        map.put("com.google.android.exoplayer.play", new h0.k(R.drawable.exo_notification_play, applicationContext.getString(R.string.exo_controls_play_description), a(applicationContext, i10, "com.google.android.exoplayer.play")));
        map.put("com.google.android.exoplayer.pause", new h0.k(R.drawable.exo_notification_pause, applicationContext.getString(R.string.exo_controls_pause_description), a(applicationContext, i10, "com.google.android.exoplayer.pause")));
        map.put("com.google.android.exoplayer.stop", new h0.k(R.drawable.exo_notification_stop, applicationContext.getString(R.string.exo_controls_stop_description), a(applicationContext, i10, "com.google.android.exoplayer.stop")));
        map.put("com.google.android.exoplayer.rewind", new h0.k(R.drawable.exo_notification_rewind, applicationContext.getString(R.string.exo_controls_rewind_description), a(applicationContext, i10, "com.google.android.exoplayer.rewind")));
        map.put("com.google.android.exoplayer.ffwd", new h0.k(R.drawable.exo_notification_fastforward, applicationContext.getString(R.string.exo_controls_fastforward_description), a(applicationContext, i10, "com.google.android.exoplayer.ffwd")));
        map.put("com.google.android.exoplayer.prev", new h0.k(R.drawable.exo_notification_previous, applicationContext.getString(R.string.exo_controls_previous_description), a(applicationContext, i10, "com.google.android.exoplayer.prev")));
        map.put("com.google.android.exoplayer.next", new h0.k(R.drawable.exo_notification_next, applicationContext.getString(R.string.exo_controls_next_description), a(applicationContext, i10, "com.google.android.exoplayer.next")));
        this.j = map;
        Iterator it = map.keySet().iterator();
        while (it.hasNext()) {
            this.f10204g.addAction((String) it.next());
        }
        Map<String, h0.k> map2 = Collections.EMPTY_MAP;
        this.f10207k = map2;
        Iterator<String> it2 = map2.keySet().iterator();
        while (it2.hasNext()) {
            this.f10204g.addAction(it2.next());
        }
        this.f10208l = a(applicationContext, this.f10209m, "com.google.android.exoplayer.dismiss");
        this.f10204g.addAction("com.google.android.exoplayer.dismiss");
    }

    public static PendingIntent a(Context context, int i10, String str) {
        Intent intent = new Intent(str).setPackage(context.getPackageName());
        intent.putExtra("INSTANCE_ID", i10);
        return PendingIntent.getBroadcast(context, i10, intent, j0.f21513a >= 23 ? 201326592 : 134217728);
    }

    public final void b() {
        if (this.f10214r) {
            Handler handler = this.f10202e;
            if (handler.hasMessages(0)) {
                return;
            }
            handler.sendEmptyMessage(0);
        }
    }

    public final void c(n1 n1Var) {
        boolean z10 = true;
        d7.a.d(Looper.myLooper() == Looper.getMainLooper());
        if (n1Var != null && n1Var.f5150d.f5050p != Looper.getMainLooper()) {
            z10 = false;
        }
        d7.a.b(z10);
        g1 g1Var = this.f10212p;
        if (g1Var == n1Var) {
            return;
        }
        b bVar = this.f10205h;
        if (g1Var != null) {
            g1Var.n(bVar);
            if (n1Var == null) {
                e();
            }
        }
        this.f10212p = n1Var;
        if (n1Var != null) {
            n1Var.d(bVar);
            Handler handler = this.f10202e;
            if (handler.hasMessages(0)) {
                return;
            }
            handler.sendEmptyMessage(0);
        }
    }

    /* JADX WARN: Code duplicated, block: B:108:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:111:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:112:0x01fc  */
    public final void d(g1 g1Var, Bitmap bitmap) {
        int i10;
        boolean z10;
        Bitmap bitmap2;
        IntentFilter intentFilter = this.f10204g;
        a aVar = this.f10206i;
        Context context = this.f10198a;
        int iK = g1Var.k();
        boolean z11 = (iK == 2 || iK == 3) && g1Var.B();
        m mVar = this.f10210n;
        PendingIntent pendingIntent = this.f10208l;
        HashMap map = this.j;
        n nVar = this.f10201d;
        m mVar2 = null;
        if (g1Var.k() == 1 && g1Var.t().p()) {
            this.f10211o = null;
        } else {
            boolean zP = g1Var.p(6);
            boolean z12 = g1Var.p(10) && this.f10213q.h();
            boolean z13 = g1Var.p(11) && this.f10213q.k();
            boolean zP2 = g1Var.p(8);
            ArrayList arrayList = new ArrayList();
            if (this.u && zP) {
                arrayList.add("com.google.android.exoplayer.prev");
            }
            if (this.f10218w && z12) {
                arrayList.add("com.google.android.exoplayer.rewind");
            }
            if (this.f10220y) {
                if (g1Var.k() == 4 || g1Var.k() == 1 || !g1Var.B()) {
                    arrayList.add("com.google.android.exoplayer.play");
                } else {
                    arrayList.add("com.google.android.exoplayer.pause");
                }
            }
            if (this.f10219x && z13) {
                arrayList.add("com.google.android.exoplayer.ffwd");
            }
            if (this.f10217v && zP2) {
                arrayList.add("com.google.android.exoplayer.next");
            }
            ArrayList arrayList2 = new ArrayList(arrayList.size());
            for (int i11 = 0; i11 < arrayList.size(); i11++) {
                String str = (String) arrayList.get(i11);
                h0.k kVar = map.containsKey(str) ? (h0.k) map.get(str) : this.f10207k.get(str);
                if (kVar != null) {
                    arrayList2.add(kVar);
                }
            }
            if (mVar == null || !arrayList2.equals(this.f10211o)) {
                mVar2 = new m(context, this.f10199b);
                this.f10211o = arrayList2;
                for (int i12 = 0; i12 < arrayList2.size(); i12++) {
                    h0.k kVar2 = (h0.k) arrayList2.get(i12);
                    if (kVar2 != null) {
                        mVar2.f23630b.add(kVar2);
                    }
                }
            } else {
                mVar2 = mVar;
            }
            Notification notification = mVar2.f23648v;
            o1.a aVar2 = new o1.a();
            MediaSessionCompat.Token token = this.f10216t;
            if (token != null) {
                aVar2.f29256c = token;
            }
            int iIndexOf = arrayList.indexOf("com.google.android.exoplayer.pause");
            int iIndexOf2 = arrayList.indexOf("com.google.android.exoplayer.play");
            int[] iArr = new int[3];
            boolean z14 = (g1Var.k() == 4 || g1Var.k() == 1 || !g1Var.B()) ? false : true;
            if (iIndexOf == -1 || !z14) {
                if (iIndexOf2 == -1 || z14) {
                    i10 = 0;
                } else {
                    iArr[0] = iIndexOf2;
                }
                aVar2.f29255b = Arrays.copyOf(iArr, i10);
                mVar2.e(aVar2);
                notification.deleteIntent = pendingIntent;
                mVar2.f23647t = this.f10221z;
                mVar2.c(2, z11);
                mVar2.f23642o = this.A;
                mVar2.f23643p = true;
                notification.icon = this.B;
                mVar2.f23645r = this.C;
                mVar2.f23637i = this.D;
                notification.defaults = 0;
                if (j0.f21513a >= 21 || !this.E || !g1Var.isPlaying() || g1Var.a() || g1Var.g() || g1Var.getPlaybackParameters().f4993a != 1.0f) {
                    mVar2.j = false;
                    mVar2.f23638k = false;
                } else {
                    notification.when = System.currentTimeMillis() - g1Var.J();
                    mVar2.j = true;
                    mVar2.f23638k = true;
                }
                mVar2.f23633e = m.b(nVar.f31063a.f29996a.f29190b.displayName());
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                mVar2.f23634f = m.b(studio.scillarium.ottnavigator.b.a.a().f());
                mVar2.f23640m = null;
                if (bitmap == null) {
                    z10 = true;
                    this.f10215s++;
                    bitmap2 = null;
                } else {
                    z10 = true;
                    bitmap2 = bitmap;
                }
                mVar2.d(bitmap2);
                mVar2.f23635g = null;
                mVar2.c(8, z10);
            } else {
                iArr[0] = iIndexOf;
            }
            i10 = 1;
            aVar2.f29255b = Arrays.copyOf(iArr, i10);
            mVar2.e(aVar2);
            notification.deleteIntent = pendingIntent;
            mVar2.f23647t = this.f10221z;
            mVar2.c(2, z11);
            mVar2.f23642o = this.A;
            mVar2.f23643p = true;
            notification.icon = this.B;
            mVar2.f23645r = this.C;
            mVar2.f23637i = this.D;
            notification.defaults = 0;
            if (j0.f21513a >= 21) {
                mVar2.j = false;
                mVar2.f23638k = false;
            } else {
                mVar2.j = false;
                mVar2.f23638k = false;
            }
            mVar2.f23633e = m.b(nVar.f31063a.f29996a.f29190b.displayName());
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            mVar2.f23634f = m.b(studio.scillarium.ottnavigator.b.a.a().f());
            mVar2.f23640m = null;
            if (bitmap == null) {
                z10 = true;
                this.f10215s++;
                bitmap2 = null;
            } else {
                z10 = true;
                bitmap2 = bitmap;
            }
            mVar2.d(bitmap2);
            mVar2.f23635g = null;
            mVar2.c(8, z10);
        }
        this.f10210n = mVar2;
        if (mVar2 == null) {
            e();
            return;
        }
        Notification notificationA = mVar2.a();
        q qVar = this.f10203f;
        int i13 = this.f10200c;
        NotificationManager notificationManager = qVar.f23660b;
        Bundle bundle = notificationA.extras;
        if (bundle == null || !bundle.getBoolean("android.support.useSideChannel")) {
            notificationManager.notify(null, i13, notificationA);
        } else {
            q.b bVar3 = new q.b(qVar.f23659a.getPackageName(), i13, notificationA);
            synchronized (q.f23657f) {
                try {
                    if (q.f23658g == null) {
                        q.f23658g = new q.d(qVar.f23659a.getApplicationContext());
                    }
                    q.f23658g.f23667b.obtainMessage(0, bVar3).sendToTarget();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            notificationManager.cancel(null, i13);
        }
        if (!this.f10214r) {
            if (Build.VERSION.SDK_INT >= 33) {
                context.registerReceiver(aVar, intentFilter, 4);
            } else {
                context.registerReceiver(aVar, intentFilter);
            }
        }
        this.f10214r = true;
    }

    public final void e() {
        if (this.f10214r) {
            this.f10214r = false;
            this.f10202e.removeMessages(0);
            this.f10203f.f23660b.cancel(null, this.f10200c);
            this.f10198a.unregisterReceiver(this.f10206i);
        }
    }
}
