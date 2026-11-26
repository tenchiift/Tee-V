package com.huawei.hms.ads;

import android.content.Context;
import android.content.res.Resources;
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
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.Queue;
import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes3.dex */
public class dt extends Drawable implements Animatable, Drawable.Callback {
    private static final int B = 2;
    private static final int C = 119;
    private static final String Code = "GifDrawable";
    private static final int D = 2;
    private static final int F = 5;
    private static final int I = 640;
    private static final int L = 4;
    private static final String S = "render_frame";
    private static final int V = 0;
    private static final int Z = 960;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Paint f12739f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f12742i;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f12744l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f12745m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ds f12747o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Context f12748p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private du f12750r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f12751s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private com.huawei.openalliance.ad.utils.t f12752t;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private dv f12753v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private a f12754w;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f12734a = S + hashCode();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Canvas f12735b = new Canvas();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Rect f12736c = new Rect();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Rect f12737d = new Rect();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Rect f12738e = new Rect();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f12740g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f12741h = 0;
    private Queue<du> j = new ConcurrentLinkedQueue();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Queue<Bitmap> f12743k = new ConcurrentLinkedQueue();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f12746n = false;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private long f12749q = 0;
    private final WeakHashMap<Drawable.Callback, Void> u = new WeakHashMap<>();

    public interface a {
        void Code(Bitmap bitmap);
    }

    public dt(Context context, String str) {
        this.f12748p = context.getApplicationContext();
        this.f12742i = str;
        com.huawei.openalliance.ad.utils.t tVar = new com.huawei.openalliance.ad.utils.t("gif-thread");
        this.f12752t = tVar;
        tVar.Code();
        setCallback(this);
    }

    private InputStream B(String str) {
        try {
            return this.f12748p.getResources().openRawResource(Integer.parseInt(str.substring(com.huawei.openalliance.ad.constant.bx.RES.toString().length())));
        } catch (Resources.NotFoundException | NumberFormatException e10) {
            ex.I(e(), "loadFile ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B() {
        ex.V(e(), "replay " + com.huawei.openalliance.ad.utils.bf.Code(this.f12742i));
        Code(this.f12742i);
    }

    private InputStream C(String str) {
        try {
            return this.f12748p.getAssets().open(str.substring(com.huawei.openalliance.ad.constant.bx.ASSET.toString().length()));
        } catch (IOException e10) {
            ex.I(e(), "loadFile ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    private void C() {
        Code(false);
        this.f12744l = 0;
        this.j.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:17:0x0048  */
    public Bitmap Code(Bitmap bitmap, boolean z10) {
        int i10;
        if (ex.Code()) {
            ex.Code(e(), "image pool size: %d", Integer.valueOf(this.f12743k.size()));
        }
        Bitmap bitmapPoll = this.f12743k.poll();
        if (bitmapPoll == null) {
            ex.V(e(), "cache bitmap null");
            if (!z10) {
                return bitmap.copy(bitmap.getConfig(), true);
            }
            int width = bitmap.getWidth();
            int height = bitmap.getHeight();
            if (width < height) {
                i10 = I;
                if (width <= I) {
                    i10 = width;
                }
            } else {
                i10 = Z;
                if (width <= Z) {
                    i10 = width;
                }
            }
            int i11 = (int) (((i10 * height) * 1.0f) / width);
            ex.V(e(), "reduce image size to w: %d, h: %d src w: %d, h: %d", Integer.valueOf(i10), Integer.valueOf(i11), Integer.valueOf(width), Integer.valueOf(height));
            bitmapPoll = Bitmap.createBitmap(i10, i11, Bitmap.Config.RGB_565);
        }
        Code(bitmap, bitmapPoll);
        return bitmapPoll;
    }

    private void Code(Bitmap bitmap, Bitmap bitmap2) {
        if (bitmap2 != null) {
            this.f12735b.setBitmap(bitmap2);
            this.f12735b.drawColor(0, PorterDuff.Mode.CLEAR);
            this.f12737d.set(0, 0, bitmap.getWidth(), bitmap.getHeight());
            this.f12738e.set(0, 0, bitmap2.getWidth(), bitmap2.getHeight());
            this.f12735b.drawBitmap(bitmap, this.f12737d, this.f12738e, (Paint) null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(du duVar) {
        if (duVar == null) {
            ex.V(e(), "invalid frame.");
            return;
        }
        ex.V(e(), "onFrameDecoded index: %d isstop: %s", Integer.valueOf(duVar.Code), Boolean.valueOf(F()));
        if (F()) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis() - this.f12749q;
        if (ex.Code()) {
            ex.Code(e(), "onFrameDecoded decodeInterval: %d currentFrameDuration: %d", Long.valueOf(jCurrentTimeMillis), Integer.valueOf(this.f12745m));
        }
        if (duVar.Code == 1) {
            b();
            V(duVar);
            return;
        }
        int i10 = this.f12745m;
        if (jCurrentTimeMillis < i10) {
            try {
                Thread.sleep(((long) i10) - jCurrentTimeMillis);
            } catch (InterruptedException unused) {
                ex.Code(e(), "sleep InterruptedException");
            }
        }
        V(duVar);
    }

    private void Code(final String str) {
        this.f12752t.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.2
            @Override // java.lang.Runnable
            public void run() {
                dt.this.V(str);
            }
        });
    }

    private synchronized void Code(boolean z10) {
        this.f12746n = z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean Code(du duVar, long j) {
        int iCeil;
        long width = ((long) duVar.V.getWidth()) * ((long) duVar.V.getHeight()) * ((long) (duVar.V.getConfig() == Bitmap.Config.RGB_565 ? 2 : 4));
        int i10 = duVar.I;
        if (j > i10) {
            iCeil = (int) Math.ceil((j * 1.0d) / ((double) i10));
            if (iCeil > 5) {
                iCeil = 5;
            }
        } else {
            iCeil = 1;
        }
        long jMax = width * ((long) Math.max(iCeil, this.j.size()));
        long jV = com.huawei.openalliance.ad.utils.w.V();
        if (ex.Code()) {
            ex.Code(e(), "max frame mem: %d unused memory: %d", Long.valueOf(jMax), Long.valueOf(jV));
        }
        return jMax >= jV;
    }

    public static /* synthetic */ int D(dt dtVar) {
        int i10 = dtVar.f12744l;
        dtVar.f12744l = i10 + 1;
        return i10;
    }

    private void D() {
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.3
            @Override // java.lang.Runnable
            public void run() {
                if (dt.this.f12753v != null) {
                    dt.this.f12753v.V();
                }
                dt.this.V();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized boolean F() {
        return this.f12746n;
    }

    private InputStream I(String str) {
        try {
            return this.f12748p.getContentResolver().openInputStream(Uri.parse(str));
        } catch (FileNotFoundException e10) {
            ex.I(e(), "oPIs ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    private void I(du duVar) {
        if (duVar == null || this.f12743k.size() >= 2) {
            ex.V(e(), "drop frame");
        } else {
            if (this.f12743k.contains(duVar.V) || this.f12743k.offer(duVar.V)) {
                return;
            }
            ex.I(e(), "fail to release frame to pool");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void L() {
        final ds dsVar;
        if (F() || (dsVar = this.f12747o) == null || dsVar.I()) {
            return;
        }
        this.f12752t.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.4
            @Override // java.lang.Runnable
            public void run() {
                ex.V(dt.this.e(), "fetch next");
                long jCurrentTimeMillis = System.currentTimeMillis();
                du duVarCode = dsVar.Code();
                long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
                ex.Code(dt.this.e(), "frame fetch - decoding duration: %d gif: %s", Long.valueOf(jCurrentTimeMillis2), duVarCode);
                dt dtVar = dt.this;
                if (duVarCode == null) {
                    du duVar = (du) dtVar.j.poll();
                    if (duVar != null) {
                        dt.this.Code(duVar);
                        return;
                    }
                    long jCurrentTimeMillis3 = System.currentTimeMillis() - dt.this.f12749q;
                    if (jCurrentTimeMillis3 < dt.this.f12745m) {
                        try {
                            Thread.sleep(((long) dt.this.f12745m) - jCurrentTimeMillis3);
                        } catch (InterruptedException unused) {
                            ex.Code(dt.this.e(), "InterruptedException");
                        }
                    }
                    dt.this.a();
                    return;
                }
                boolean zCode = dtVar.Code(duVarCode, jCurrentTimeMillis2);
                ex.Code(dt.this.e(), "need reduce size: %s", Boolean.valueOf(zCode));
                du duVarCode2 = duVarCode.Code();
                duVarCode2.V = dt.this.Code(duVarCode.V, zCode);
                if (!dt.this.j.offer(duVarCode2)) {
                    ex.I(dt.this.e(), "fail to add frame to cache");
                }
                int i10 = duVarCode2.I;
                if (jCurrentTimeMillis2 <= i10) {
                    ex.V(dt.this.e(), "send to render directly");
                    dt dtVar2 = dt.this;
                    dtVar2.Code((du) dtVar2.j.poll());
                    return;
                }
                int i11 = (int) ((jCurrentTimeMillis2 * 1.0d) / ((double) i10));
                if (i11 > 5) {
                    i11 = 5;
                }
                ex.Code(dt.this.e(), "preferred cached frame num: %d", Integer.valueOf(i11));
                if (dt.this.j.size() < i11) {
                    dt.this.L();
                } else {
                    dt dtVar3 = dt.this;
                    dtVar3.Code((du) dtVar3.j.poll());
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void S() {
        ds dsVar = this.f12747o;
        if (dsVar != null) {
            dsVar.V();
            this.f12747o = null;
        }
    }

    private void V(du duVar) {
        a aVar;
        I(this.f12750r);
        this.f12750r = duVar;
        if (duVar != null && (aVar = this.f12754w) != null) {
            aVar.Code(duVar.V);
        }
        this.f12745m = duVar.I;
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.7
            @Override // java.lang.Runnable
            public void run() {
                if (dt.this.F()) {
                    dt.this.f12750r = null;
                } else {
                    dt.this.invalidateSelf();
                    dt.this.L();
                }
            }
        }, this.f12734a, 0L);
        this.f12749q = System.currentTimeMillis();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(String str) {
        InputStream inputStreamI;
        S();
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (str.startsWith(com.huawei.openalliance.ad.constant.bx.ASSET.toString())) {
            inputStreamI = C(str);
        } else if (str.startsWith(com.huawei.openalliance.ad.constant.bx.RES.toString())) {
            inputStreamI = B(str);
        } else {
            inputStreamI = str.startsWith(com.huawei.openalliance.ad.constant.bx.CONTENT.toString()) ? I(str) : Z(str);
        }
        if (inputStreamI != null) {
            try {
                this.f12747o = new ds(inputStreamI, 100);
                L();
            } catch (Exception unused) {
                ex.I(e(), "exception in creating gif decoder");
                D();
            }
        }
    }

    private Paint Z() {
        if (this.f12739f == null) {
            this.f12739f = new Paint(2);
        }
        return this.f12739f;
    }

    private InputStream Z(String str) {
        try {
            return new FileInputStream(new File(str));
        } catch (FileNotFoundException e10) {
            ex.I(e(), "loadFile ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a() {
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.5
            @Override // java.lang.Runnable
            public void run() {
                dt.D(dt.this);
                if (dt.this.f12741h == 0 || dt.this.f12744l < dt.this.f12741h) {
                    dt.this.B();
                } else {
                    dt.this.V();
                    dt.this.d();
                }
            }
        });
    }

    private void b() {
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.6
            @Override // java.lang.Runnable
            public void run() {
                if (dt.this.f12753v != null) {
                    dt.this.f12753v.Code();
                }
            }
        });
    }

    private void c() {
        this.f12743k.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        ex.V(e(), "on play end");
        c();
        com.huawei.openalliance.ad.utils.bd.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.8
            @Override // java.lang.Runnable
            public void run() {
                if (dt.this.f12753v != null) {
                    dt.this.f12753v.I();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String e() {
        return "GifDrawable_" + hashCode();
    }

    public void Code() {
        if (TextUtils.isEmpty(this.f12742i)) {
            return;
        }
        ex.V(e(), "play " + com.huawei.openalliance.ad.utils.bf.Code(this.f12742i));
        V();
        C();
        Code(this.f12742i);
    }

    public void Code(int i10) {
        this.f12741h = i10;
    }

    public void Code(Drawable.Callback callback) {
        this.u.put(callback, null);
        setCallback(this);
    }

    public void Code(a aVar) {
        this.f12754w = aVar;
    }

    public void Code(dv dvVar) {
        this.f12753v = dvVar;
    }

    public int I() {
        int intrinsicHeight = getIntrinsicHeight() * getIntrinsicWidth() * (this.j.size() + this.f12743k.size()) * 4;
        if (intrinsicHeight > 0) {
            return intrinsicHeight;
        }
        return 1;
    }

    public void V() {
        ex.V(e(), "stop play " + com.huawei.openalliance.ad.utils.bf.Code(this.f12742i));
        com.huawei.openalliance.ad.utils.bd.Code(this.f12734a);
        Code(true);
        this.j.clear();
        this.f12752t.Code(new Runnable() { // from class: com.huawei.hms.ads.dt.1
            @Override // java.lang.Runnable
            public void run() {
                dt.this.S();
            }
        });
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        du duVar = this.f12750r;
        if (duVar == null || duVar.V == null) {
            return;
        }
        if (ex.Code()) {
            ex.Code(e(), "draw frame: %d", Integer.valueOf(this.f12750r.Code));
        }
        if (this.f12751s) {
            Gravity.apply(119, getIntrinsicWidth(), getIntrinsicHeight(), getBounds(), this.f12736c);
            this.f12751s = false;
        }
        canvas.drawBitmap(this.f12750r.V, (Rect) null, this.f12736c, Z());
    }

    public void finalize() throws Throwable {
        super.finalize();
        this.f12752t.V();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        du duVar = this.f12750r;
        return duVar != null ? duVar.V.getHeight() : super.getIntrinsicHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        du duVar = this.f12750r;
        return duVar != null ? duVar.V.getWidth() : super.getIntrinsicWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -2;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void invalidateDrawable(Drawable drawable) {
        for (Drawable.Callback callback : this.u.keySet()) {
            if (callback != null) {
                callback.invalidateDrawable(drawable);
            }
        }
    }

    @Override // android.graphics.drawable.Animatable
    public boolean isRunning() {
        return this.f12740g;
    }

    @Override // android.graphics.drawable.Drawable
    public void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        this.f12751s = true;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
        for (Drawable.Callback callback : this.u.keySet()) {
            if (callback != null) {
                callback.scheduleDrawable(drawable, runnable, j);
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i10) {
        Z().setAlpha(i10);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        Z().setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setVisible(boolean z10, boolean z11) {
        ex.V(e(), "setVisible " + z10);
        if (!z10) {
            stop();
        } else if (!this.f12740g) {
            start();
        }
        return super.setVisible(z10, z11);
    }

    @Override // android.graphics.drawable.Animatable
    public void start() {
        ex.V(e(), "start");
        this.f12740g = true;
        Code();
    }

    @Override // android.graphics.drawable.Animatable
    public void stop() {
        ex.V(e(), "stop");
        this.f12740g = false;
        V();
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        for (Drawable.Callback callback : this.u.keySet()) {
            if (callback != null) {
                callback.unscheduleDrawable(drawable, runnable);
            }
        }
    }
}
