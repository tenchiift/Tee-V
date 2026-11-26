package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.text.TextUtils;
import android.view.Gravity;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.Queue;
import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes3.dex */
public class jk extends Drawable implements Animatable, Drawable.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16391a = "GifDrawable";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f16392b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f16393c = 640;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f16394d = 960;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f16395e = 2;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f16396f = 119;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f16397g = "render_frame";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f16398h = 5;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f16399i = 2;
    private static final int j = 4;
    private jl B;
    private boolean C;
    private com.huawei.openalliance.ad.ppskit.utils.av D;
    private jm F;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Paint f16405p;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f16408s;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private int f16410v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private int f16411w;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private jj f16413y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private Context f16414z;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final String f16400k = f16397g + hashCode();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Canvas f16401l = new Canvas();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Rect f16402m = new Rect();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private Rect f16403n = new Rect();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private Rect f16404o = new Rect();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f16406q = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f16407r = 0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private Queue<jl> f16409t = new ConcurrentLinkedQueue();
    private Queue<Bitmap> u = new ConcurrentLinkedQueue();

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private boolean f16412x = false;
    private long A = 0;
    private final WeakHashMap<Drawable.Callback, Void> E = new WeakHashMap<>();

    public jk(Context context, String str) {
        this.f16414z = context.getApplicationContext();
        this.f16408s = str;
        com.huawei.openalliance.ad.ppskit.utils.av avVar = new com.huawei.openalliance.ad.ppskit.utils.av("gif-thread");
        this.D = avVar;
        avVar.a();
        setCallback(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:17:0x0048  */
    public Bitmap a(Bitmap bitmap, boolean z10) {
        int i10;
        if (lw.a()) {
            lw.a(p(), "image pool size: %d", Integer.valueOf(this.u.size()));
        }
        Bitmap bitmapPoll = this.u.poll();
        if (bitmapPoll == null) {
            lw.b(p(), "cache bitmap null");
            if (!z10) {
                return bitmap.copy(bitmap.getConfig(), true);
            }
            int width = bitmap.getWidth();
            int height = bitmap.getHeight();
            if (width < height) {
                i10 = f16393c;
                if (width <= f16393c) {
                    i10 = width;
                }
            } else {
                i10 = f16394d;
                if (width <= f16394d) {
                    i10 = width;
                }
            }
            int i11 = (int) (((i10 * height) * 1.0f) / width);
            lw.b(p(), "reduce image size to w: %d, h: %d src w: %d, h: %d", Integer.valueOf(i10), Integer.valueOf(i11), Integer.valueOf(width), Integer.valueOf(height));
            bitmapPoll = Bitmap.createBitmap(i10, i11, Bitmap.Config.RGB_565);
        }
        a(bitmap, bitmapPoll);
        return bitmapPoll;
    }

    private void a(Bitmap bitmap, Bitmap bitmap2) {
        if (bitmap2 != null) {
            this.f16401l.setBitmap(bitmap2);
            this.f16401l.drawColor(0, PorterDuff.Mode.CLEAR);
            this.f16403n.set(0, 0, bitmap.getWidth(), bitmap.getHeight());
            this.f16404o.set(0, 0, bitmap2.getWidth(), bitmap2.getHeight());
            this.f16401l.drawBitmap(bitmap, this.f16403n, this.f16404o, (Paint) null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(jl jlVar) {
        if (jlVar == null) {
            lw.b(p(), "invalid frame.");
            return;
        }
        lw.b(p(), "onFrameDecoded index: %d isstop: %s", Integer.valueOf(jlVar.f16425a), Boolean.valueOf(i()));
        if (i()) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis() - this.A;
        if (lw.a()) {
            lw.a(p(), "onFrameDecoded decodeInterval: %d currentFrameDuration: %d", Long.valueOf(jCurrentTimeMillis), Integer.valueOf(this.f16411w));
        }
        if (jlVar.f16425a == 1) {
            m();
            b(jlVar);
            return;
        }
        int i10 = this.f16411w;
        if (jCurrentTimeMillis < i10) {
            try {
                Thread.sleep(((long) i10) - jCurrentTimeMillis);
            } catch (InterruptedException unused) {
                lw.a(p(), "sleep InterruptedException");
            }
        }
        b(jlVar);
    }

    private void a(final String str) {
        this.D.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.2
            @Override // java.lang.Runnable
            public void run() {
                jk.this.b(str);
            }
        });
    }

    private synchronized void a(boolean z10) {
        this.f16412x = z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(jl jlVar, long j10) {
        int iCeil;
        long width = ((long) jlVar.f16426b.getWidth()) * ((long) jlVar.f16426b.getHeight()) * ((long) (jlVar.f16426b.getConfig() == Bitmap.Config.RGB_565 ? 2 : 4));
        int i10 = jlVar.f16427c;
        if (j10 > i10) {
            iCeil = (int) Math.ceil((j10 * 1.0d) / ((double) i10));
            if (iCeil > 5) {
                iCeil = 5;
            }
        } else {
            iCeil = 1;
        }
        long jMax = width * ((long) Math.max(iCeil, this.f16409t.size()));
        long jB = com.huawei.openalliance.ad.ppskit.utils.ay.b();
        if (lw.a()) {
            lw.a(p(), "max frame mem: %d unused memory: %d", Long.valueOf(jMax), Long.valueOf(jB));
        }
        return jMax >= jB;
    }

    private void b(jl jlVar) {
        c(this.B);
        this.B = jlVar;
        this.f16411w = jlVar.f16427c;
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.7
            @Override // java.lang.Runnable
            public void run() {
                if (jk.this.i()) {
                    jk.this.B = null;
                } else {
                    jk.this.invalidateSelf();
                    jk.this.k();
                }
            }
        }, this.f16400k, 0L);
        this.A = System.currentTimeMillis();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
        InputStream inputStreamC;
        h();
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14875e)) {
            inputStreamC = f(str);
        } else if (str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14876f)) {
            inputStreamC = e(str);
        } else {
            inputStreamC = str.startsWith("content://") ? c(str) : d(str);
        }
        if (inputStreamC != null) {
            try {
                this.f16413y = new jj(inputStreamC, 100);
                k();
            } catch (Exception unused) {
                lw.c(p(), "exception in creating gif decoder");
                j();
            }
        }
    }

    private InputStream c(String str) {
        try {
            return this.f16414z.getContentResolver().openInputStream(Uri.parse(str));
        } catch (FileNotFoundException e10) {
            lw.c(p(), "oPIs ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    private void c(jl jlVar) {
        if (jlVar == null || this.u.size() >= 2) {
            lw.b(p(), "drop frame");
        } else {
            if (this.u.contains(jlVar.f16426b) || this.u.offer(jlVar.f16426b)) {
                return;
            }
            lw.c(p(), "fail to release frame to pool");
        }
    }

    private InputStream d(String str) {
        try {
            return new FileInputStream(new File(str));
        } catch (FileNotFoundException e10) {
            lw.c(p(), "loadFile ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    private Paint e() {
        if (this.f16405p == null) {
            this.f16405p = new Paint(2);
        }
        return this.f16405p;
    }

    private InputStream e(String str) {
        try {
            return this.f16414z.getResources().openRawResource(Integer.parseInt(str.substring(6)));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("loadFile ", p(), th2);
            return null;
        }
    }

    private InputStream f(String str) {
        try {
            return this.f16414z.getAssets().open(str.substring(8));
        } catch (IOException e10) {
            lw.c(p(), "loadFile ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f() {
        lw.b(p(), "replay " + com.huawei.openalliance.ad.ppskit.utils.dp.a(this.f16408s));
        a(this.f16408s);
    }

    private void g() {
        a(false);
        this.f16410v = 0;
        this.f16409t.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() {
        jj jjVar = this.f16413y;
        if (jjVar != null) {
            jjVar.b();
            this.f16413y = null;
        }
    }

    public static /* synthetic */ int i(jk jkVar) {
        int i10 = jkVar.f16410v;
        jkVar.f16410v = i10 + 1;
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized boolean i() {
        return this.f16412x;
    }

    private void j() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.3
            @Override // java.lang.Runnable
            public void run() {
                if (jk.this.F != null) {
                    jk.this.F.b();
                }
                jk.this.b();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        final jj jjVar;
        if (i() || (jjVar = this.f16413y) == null) {
            return;
        }
        this.D.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.4
            @Override // java.lang.Runnable
            public void run() {
                lw.b(jk.this.p(), "fetch next");
                long jCurrentTimeMillis = System.currentTimeMillis();
                jl jlVarA = jjVar.a();
                long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
                lw.a(jk.this.p(), "frame fetch - decoding duration: %d gif: %s", Long.valueOf(jCurrentTimeMillis2), jlVarA);
                jk jkVar = jk.this;
                if (jlVarA == null) {
                    jl jlVar = (jl) jkVar.f16409t.poll();
                    if (jlVar != null) {
                        jk.this.a(jlVar);
                        return;
                    }
                    long jCurrentTimeMillis3 = System.currentTimeMillis() - jk.this.A;
                    if (jCurrentTimeMillis3 < jk.this.f16411w) {
                        try {
                            Thread.sleep(((long) jk.this.f16411w) - jCurrentTimeMillis3);
                        } catch (InterruptedException unused) {
                            lw.a(jk.this.p(), "InterruptedException");
                        }
                    }
                    jk.this.l();
                    return;
                }
                boolean zA = jkVar.a(jlVarA, jCurrentTimeMillis2);
                lw.a(jk.this.p(), "need reduce size: %s", Boolean.valueOf(zA));
                jl jlVarA2 = jlVarA.a();
                jlVarA2.f16426b = jk.this.a(jlVarA.f16426b, zA);
                if (!jk.this.f16409t.offer(jlVarA2)) {
                    lw.c(jk.this.p(), "fail to add frame to cache");
                }
                int i10 = jlVarA2.f16427c;
                if (jCurrentTimeMillis2 <= i10) {
                    lw.b(jk.this.p(), "send to render directly");
                    jk jkVar2 = jk.this;
                    jkVar2.a((jl) jkVar2.f16409t.poll());
                    return;
                }
                int i11 = (int) ((jCurrentTimeMillis2 * 1.0d) / ((double) i10));
                if (i11 > 5) {
                    i11 = 5;
                }
                lw.a(jk.this.p(), "preferred cached frame num: %d", Integer.valueOf(i11));
                if (jk.this.f16409t.size() < i11) {
                    jk.this.k();
                } else {
                    jk jkVar3 = jk.this;
                    jkVar3.a((jl) jkVar3.f16409t.poll());
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.5
            @Override // java.lang.Runnable
            public void run() {
                jk.i(jk.this);
                if (jk.this.f16407r == 0 || jk.this.f16410v < jk.this.f16407r) {
                    jk.this.f();
                } else {
                    jk.this.b();
                    jk.this.o();
                }
            }
        });
    }

    private void m() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.6
            @Override // java.lang.Runnable
            public void run() {
                if (jk.this.F != null) {
                    jk.this.F.a();
                }
            }
        });
    }

    private void n() {
        this.u.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o() {
        lw.b(p(), "on play end");
        n();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.8
            @Override // java.lang.Runnable
            public void run() {
                if (jk.this.F != null) {
                    jk.this.F.c();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String p() {
        return "GifDrawable_" + hashCode();
    }

    public void a() {
        if (TextUtils.isEmpty(this.f16408s)) {
            return;
        }
        lw.b(p(), "play " + com.huawei.openalliance.ad.ppskit.utils.dp.a(this.f16408s));
        b();
        g();
        a(this.f16408s);
    }

    public void a(int i10) {
        this.f16407r = i10;
    }

    public void a(Drawable.Callback callback) {
        this.E.put(callback, null);
        setCallback(this);
    }

    public void a(jm jmVar) {
        this.F = jmVar;
    }

    public void b() {
        lw.b(p(), "stop play " + com.huawei.openalliance.ad.ppskit.utils.dp.a(this.f16408s));
        dn.a(this.f16400k);
        a(true);
        this.f16409t.clear();
        this.D.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.jk.1
            @Override // java.lang.Runnable
            public void run() {
                jk.this.h();
            }
        });
    }

    public int c() {
        int intrinsicHeight = getIntrinsicHeight() * getIntrinsicWidth() * (this.f16409t.size() + this.u.size()) * 4;
        if (intrinsicHeight > 0) {
            return intrinsicHeight;
        }
        return 1;
    }

    public void d() {
        if (this.u.isEmpty()) {
            return;
        }
        for (Bitmap bitmap : this.u) {
            if (bitmap != null) {
                try {
                    bitmap.recycle();
                } catch (Throwable th2) {
                    androidx.appcompat.widget.q.e("recycle bitmap error:", f16391a, th2);
                }
            }
        }
        this.u.clear();
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        jl jlVar = this.B;
        if (jlVar == null || jlVar.f16426b == null) {
            return;
        }
        if (lw.a()) {
            lw.a(p(), "draw frame: %d", Integer.valueOf(this.B.f16425a));
        }
        if (this.C) {
            Gravity.apply(119, getIntrinsicWidth(), getIntrinsicHeight(), getBounds(), this.f16402m);
            this.C = false;
        }
        canvas.drawBitmap(this.B.f16426b, (Rect) null, this.f16402m, e());
    }

    public void finalize() throws Throwable {
        super.finalize();
        this.D.b();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        jl jlVar = this.B;
        return jlVar != null ? jlVar.f16426b.getHeight() : super.getIntrinsicHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        jl jlVar = this.B;
        return jlVar != null ? jlVar.f16426b.getWidth() : super.getIntrinsicWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -2;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void invalidateDrawable(Drawable drawable) {
        for (Drawable.Callback callback : this.E.keySet()) {
            if (callback != null) {
                callback.invalidateDrawable(drawable);
            }
        }
    }

    @Override // android.graphics.drawable.Animatable
    public boolean isRunning() {
        return this.f16406q;
    }

    @Override // android.graphics.drawable.Drawable
    public void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        this.C = true;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void scheduleDrawable(Drawable drawable, Runnable runnable, long j10) {
        for (Drawable.Callback callback : this.E.keySet()) {
            if (callback != null) {
                callback.scheduleDrawable(drawable, runnable, j10);
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i10) {
        e().setAlpha(i10);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        e().setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setVisible(boolean z10, boolean z11) {
        lw.b(p(), "setVisible " + z10);
        if (!z10) {
            stop();
        } else if (!this.f16406q) {
            start();
        }
        return super.setVisible(z10, z11);
    }

    @Override // android.graphics.drawable.Animatable
    public void start() {
        lw.b(p(), "start");
        this.f16406q = true;
        a();
    }

    @Override // android.graphics.drawable.Animatable
    public void stop() {
        lw.b(p(), "stop");
        this.f16406q = false;
        b();
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        for (Drawable.Callback callback : this.E.keySet()) {
            if (callback != null) {
                callback.unscheduleDrawable(drawable, runnable);
            }
        }
    }
}
