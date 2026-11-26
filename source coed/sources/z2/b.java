package z2;

import ah.c1;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorSpace;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.os.Build;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.Set;
import vd.c0;
import vd.c0.a;

/* JADX INFO: loaded from: classes.dex */
public final class b implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r f37267a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f37268b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final id.h f37269c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i f37270d;

    public static final class a extends vd.n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Exception f37271a;

        @Override // vd.n, vd.i0
        public final long read(vd.e eVar, long j) throws Exception {
            try {
                return super.read(eVar, j);
            } catch (Exception e10) {
                this.f37271a = e10;
                throw e10;
            }
        }
    }

    /* JADX INFO: renamed from: z2.b$b, reason: collision with other inner class name */
    public static final class C0403b implements f.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i f37272a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final id.i f37273b;

        public C0403b(int i10, i iVar) {
            this.f37272a = iVar;
            int i11 = id.l.f24548a;
            this.f37273b = new id.i(i10);
        }

        @Override // z2.f.a
        public final f a(c3.m mVar, h3.l lVar) {
            return new b(mVar.f4742a, lVar, this.f37273b, this.f37272a);
        }

        public final boolean equals(Object obj) {
            return obj instanceof C0403b;
        }

        public final int hashCode() {
            return C0403b.class.hashCode();
        }
    }

    @ic.e(c = "coil.decode.BitmapFactoryDecoder", f = "BitmapFactoryDecoder.kt", l = {231, 46}, m = "decode")
    public static final class c extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f37274a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public id.h f37275b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public /* synthetic */ Object f37276c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f37278e;

        public c(ic.c cVar) {
            super(cVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f37276c = obj;
            this.f37278e |= Integer.MIN_VALUE;
            return b.this.a(this);
        }
    }

    public b(r rVar, h3.l lVar, id.i iVar, i iVar2) {
        this.f37267a = rVar;
        this.f37268b = lVar;
        this.f37269c = iVar;
        this.f37270d = iVar2;
    }

    /* JADX WARN: Code duplicated, block: B:137:0x0204 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:138:0x0206  */
    /* JADX WARN: Code duplicated, block: B:141:0x0217  */
    /* JADX WARN: Code duplicated, block: B:143:0x022c  */
    /* JADX WARN: Code duplicated, block: B:145:0x0235  */
    /* JADX WARN: Code duplicated, block: B:148:0x0252  */
    /* JADX WARN: Code duplicated, block: B:151:0x025b  */
    /* JADX WARN: Code duplicated, block: B:153:0x0265  */
    /* JADX WARN: Code duplicated, block: B:160:0x027f  */
    /* JADX WARN: Code duplicated, block: B:162:0x028d  */
    /* JADX WARN: Code duplicated, block: B:171:0x02b8  */
    /* JADX WARN: Code duplicated, block: B:174:0x02bd  */
    /* JADX WARN: Code duplicated, block: B:176:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:44:0x00ac  */
    public static e b(b bVar) throws Exception {
        g gVar;
        Context context;
        int i10;
        int iMin;
        double dMax;
        Bitmap bitmapDecodeStream;
        Exception exc;
        Matrix matrix;
        float width;
        float height;
        RectF rectF;
        float f10;
        Bitmap.Config config;
        Bitmap bitmapCreateBitmap;
        boolean z10;
        ColorSpace colorSpace;
        int iE;
        int iE2;
        int i11;
        BitmapFactory.Options options = new BitmapFactory.Options();
        h3.l lVar = bVar.f37268b;
        r rVar = bVar.f37267a;
        a aVar = new a(rVar.h());
        c0 c0Var = new c0(aVar);
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeStream(c0Var.peek().new a(), null, options);
        Exception exc2 = aVar.f37271a;
        if (exc2 != null) {
            throw exc2;
        }
        options.inJustDecodeBounds = false;
        Paint paint = j.f37294a;
        String str = options.outMimeType;
        i iVar = bVar.f37270d;
        Set<String> set = k.f37295a;
        int iOrdinal = iVar.ordinal();
        if (iOrdinal == 0) {
            gVar = g.f37287c;
        } else {
            if (iOrdinal != 1) {
                if (iOrdinal != 2) {
                    throw new cc.h();
                }
            } else if (str == null || !k.f37295a.contains(str)) {
                gVar = g.f37287c;
            }
            h1.a aVar2 = new h1.a(new h(c0Var.peek().new a()));
            h1.a.c cVarC = aVar2.c("Orientation");
            if (cVarC == null) {
                iE = 1;
            } else {
                try {
                    iE = cVarC.e(aVar2.f23695e);
                } catch (NumberFormatException unused) {
                    iE = 1;
                }
            }
            boolean z11 = iE == 2 || iE == 7 || iE == 4 || iE == 5;
            h1.a.c cVarC2 = aVar2.c("Orientation");
            if (cVarC2 == null) {
                iE2 = 1;
            } else {
                try {
                    iE2 = cVarC2.e(aVar2.f23695e);
                } catch (NumberFormatException unused2) {
                    iE2 = 1;
                }
            }
            switch (iE2) {
                case 3:
                case 4:
                    i11 = 180;
                    break;
                case 5:
                case 8:
                    i11 = 270;
                    break;
                case 6:
                case 7:
                    i11 = 90;
                    break;
                default:
                    i11 = 0;
                    break;
            }
            gVar = new g(z11, i11);
        }
        int i12 = gVar.f37289b;
        boolean z12 = gVar.f37288a;
        Exception exc3 = aVar.f37271a;
        if (exc3 != null) {
            throw exc3;
        }
        options.inMutable = false;
        int i13 = Build.VERSION.SDK_INT;
        if (i13 >= 26 && (colorSpace = lVar.f23788c) != null) {
            options.inPreferredColorSpace = colorSpace;
        }
        boolean z13 = lVar.f23793h;
        Context context2 = lVar.f23786a;
        i3.g gVar2 = lVar.f23789d;
        options.inPremultiplied = z13;
        Bitmap.Config config2 = lVar.f23787b;
        if ((z12 || i12 > 0) && (config2 == null || m3.a.b(config2))) {
            config2 = Bitmap.Config.ARGB_8888;
        }
        if (lVar.f23792g && config2 == Bitmap.Config.ARGB_8888 && kotlin.jvm.internal.l.a(options.outMimeType, "image/jpeg")) {
            config2 = Bitmap.Config.RGB_565;
        }
        if (i13 >= 26) {
            Bitmap.Config config3 = options.outConfig;
            Bitmap.Config config4 = Bitmap.Config.RGBA_F16;
            if (config3 == config4 && config2 != Bitmap.Config.HARDWARE) {
                config2 = config4;
            }
        }
        options.inPreferredConfig = config2;
        r.a aVarD = rVar.d();
        try {
            if (!(aVarD instanceof s) || !kotlin.jvm.internal.l.a(gVar2, i3.g.f24197c)) {
                int i14 = options.outWidth;
                if (i14 <= 0 || (i10 = options.outHeight) <= 0) {
                    context = context2;
                    options.inSampleSize = 1;
                    options.inScaled = false;
                } else {
                    int i15 = (i12 == 90 || i12 == 270) ? i10 : i14;
                    if (i12 != 90 && i12 != 270) {
                        i14 = i10;
                    }
                    i3.f fVar = lVar.f23790e;
                    i3.g gVar3 = i3.g.f24197c;
                    int iE3 = kotlin.jvm.internal.l.a(gVar2, gVar3) ? i15 : m3.j.e(gVar2.f24198a, fVar);
                    int iE4 = kotlin.jvm.internal.l.a(gVar2, gVar3) ? i14 : m3.j.e(gVar2.f24199b, fVar);
                    int iHighestOneBit = Integer.highestOneBit(i15 / iE3);
                    int iHighestOneBit2 = Integer.highestOneBit(i14 / iE4);
                    int iOrdinal2 = fVar.ordinal();
                    if (iOrdinal2 == 0) {
                        iMin = Math.min(iHighestOneBit, iHighestOneBit2);
                    } else {
                        if (iOrdinal2 != 1) {
                            throw new cc.h();
                        }
                        iMin = Math.max(iHighestOneBit, iHighestOneBit2);
                    }
                    if (iMin < 1) {
                        iMin = 1;
                    }
                    options.inSampleSize = iMin;
                    double d10 = iMin;
                    context = context2;
                    double d11 = ((double) iE3) / (((double) i15) / d10);
                    double d12 = ((double) iE4) / (((double) i14) / d10);
                    int iOrdinal3 = fVar.ordinal();
                    if (iOrdinal3 == 0) {
                        dMax = Math.max(d11, d12);
                    } else {
                        if (iOrdinal3 != 1) {
                            throw new cc.h();
                        }
                        dMax = Math.min(d11, d12);
                    }
                    if (lVar.f23791f && dMax > 1.0d) {
                        dMax = 1.0d;
                    }
                    boolean z14 = dMax == 1.0d;
                    options.inScaled = !z14;
                    if (!z14) {
                        if (dMax > 1.0d) {
                            options.inDensity = a4.b.l(((double) NetworkUtil.UNAVAILABLE) / dMax);
                            options.inTargetDensity = NetworkUtil.UNAVAILABLE;
                        } else {
                            options.inDensity = NetworkUtil.UNAVAILABLE;
                            options.inTargetDensity = a4.b.l(((double) NetworkUtil.UNAVAILABLE) * dMax);
                        }
                    }
                }
                bitmapDecodeStream = BitmapFactory.decodeStream(c0Var.new a(), null, options);
                c0Var.close();
                exc = aVar.f37271a;
                if (exc == null) {
                    throw exc;
                }
                if (bitmapDecodeStream != null) {
                    throw new IllegalStateException("BitmapFactory returned a null bitmap. Often this means BitmapFactory could not decode the image data read from the input source (e.g. network, disk, or memory) as it's not encoded as a valid image format.");
                }
                bitmapDecodeStream.setDensity(context.getResources().getDisplayMetrics().densityDpi);
                if (z12 || i12 > 0) {
                    matrix = new Matrix();
                    width = bitmapDecodeStream.getWidth() / 2.0f;
                    height = bitmapDecodeStream.getHeight() / 2.0f;
                    if (z12) {
                        matrix.postScale(-1.0f, 1.0f, width, height);
                    }
                    if (i12 > 0) {
                        matrix.postRotate(i12, width, height);
                    }
                    rectF = new RectF(0.0f, 0.0f, bitmapDecodeStream.getWidth(), bitmapDecodeStream.getHeight());
                    matrix.mapRect(rectF);
                    f10 = rectF.left;
                    if (f10 == 0.0f || rectF.top != 0.0f) {
                        matrix.postTranslate(-f10, -rectF.top);
                    }
                    if (i12 != 90 || i12 == 270) {
                        int height2 = bitmapDecodeStream.getHeight();
                        int width2 = bitmapDecodeStream.getWidth();
                        config = bitmapDecodeStream.getConfig();
                        if (config == null) {
                            config = Bitmap.Config.ARGB_8888;
                        }
                        bitmapCreateBitmap = Bitmap.createBitmap(height2, width2, config);
                    } else {
                        int width3 = bitmapDecodeStream.getWidth();
                        int height3 = bitmapDecodeStream.getHeight();
                        Bitmap.Config config5 = bitmapDecodeStream.getConfig();
                        if (config5 == null) {
                            config5 = Bitmap.Config.ARGB_8888;
                        }
                        bitmapCreateBitmap = Bitmap.createBitmap(width3, height3, config5);
                    }
                    new Canvas(bitmapCreateBitmap).drawBitmap(bitmapDecodeStream, matrix, j.f37294a);
                    bitmapDecodeStream.recycle();
                    bitmapDecodeStream = bitmapCreateBitmap;
                }
                BitmapDrawable bitmapDrawable = new BitmapDrawable(context.getResources(), bitmapDecodeStream);
                if (options.inSampleSize <= 1 || options.inScaled) {
                    z10 = true;
                } else {
                    z10 = false;
                }
                return new e(bitmapDrawable, z10);
            }
            options.inSampleSize = 1;
            options.inScaled = true;
            options.inDensity = ((s) aVarD).f37330c;
            options.inTargetDensity = context2.getResources().getDisplayMetrics().densityDpi;
            context = context2;
            bitmapDecodeStream = BitmapFactory.decodeStream(c0Var.new a(), null, options);
            c0Var.close();
            exc = aVar.f37271a;
            if (exc == null) {
                throw exc;
            }
            if (bitmapDecodeStream != null) {
                throw new IllegalStateException("BitmapFactory returned a null bitmap. Often this means BitmapFactory could not decode the image data read from the input source (e.g. network, disk, or memory) as it's not encoded as a valid image format.");
            }
            bitmapDecodeStream.setDensity(context.getResources().getDisplayMetrics().densityDpi);
            if (z12) {
                matrix = new Matrix();
                width = bitmapDecodeStream.getWidth() / 2.0f;
                height = bitmapDecodeStream.getHeight() / 2.0f;
                if (z12) {
                    matrix.postScale(-1.0f, 1.0f, width, height);
                }
                if (i12 > 0) {
                    matrix.postRotate(i12, width, height);
                }
                rectF = new RectF(0.0f, 0.0f, bitmapDecodeStream.getWidth(), bitmapDecodeStream.getHeight());
                matrix.mapRect(rectF);
                f10 = rectF.left;
                if (f10 == 0.0f) {
                    matrix.postTranslate(-f10, -rectF.top);
                } else {
                    matrix.postTranslate(-f10, -rectF.top);
                }
                if (i12 != 90) {
                    int height4 = bitmapDecodeStream.getHeight();
                    int width4 = bitmapDecodeStream.getWidth();
                    config = bitmapDecodeStream.getConfig();
                    if (config == null) {
                        config = Bitmap.Config.ARGB_8888;
                    }
                    bitmapCreateBitmap = Bitmap.createBitmap(height4, width4, config);
                } else {
                    int height5 = bitmapDecodeStream.getHeight();
                    int width5 = bitmapDecodeStream.getWidth();
                    config = bitmapDecodeStream.getConfig();
                    if (config == null) {
                        config = Bitmap.Config.ARGB_8888;
                    }
                    bitmapCreateBitmap = Bitmap.createBitmap(height5, width5, config);
                }
                new Canvas(bitmapCreateBitmap).drawBitmap(bitmapDecodeStream, matrix, j.f37294a);
                bitmapDecodeStream.recycle();
                bitmapDecodeStream = bitmapCreateBitmap;
            } else {
                matrix = new Matrix();
                width = bitmapDecodeStream.getWidth() / 2.0f;
                height = bitmapDecodeStream.getHeight() / 2.0f;
                if (z12) {
                    matrix.postScale(-1.0f, 1.0f, width, height);
                }
                if (i12 > 0) {
                    matrix.postRotate(i12, width, height);
                }
                rectF = new RectF(0.0f, 0.0f, bitmapDecodeStream.getWidth(), bitmapDecodeStream.getHeight());
                matrix.mapRect(rectF);
                f10 = rectF.left;
                if (f10 == 0.0f) {
                    matrix.postTranslate(-f10, -rectF.top);
                } else {
                    matrix.postTranslate(-f10, -rectF.top);
                }
                if (i12 != 90) {
                    int height6 = bitmapDecodeStream.getHeight();
                    int width6 = bitmapDecodeStream.getWidth();
                    config = bitmapDecodeStream.getConfig();
                    if (config == null) {
                        config = Bitmap.Config.ARGB_8888;
                    }
                    bitmapCreateBitmap = Bitmap.createBitmap(height6, width6, config);
                } else {
                    int height7 = bitmapDecodeStream.getHeight();
                    int width7 = bitmapDecodeStream.getWidth();
                    config = bitmapDecodeStream.getConfig();
                    if (config == null) {
                        config = Bitmap.Config.ARGB_8888;
                    }
                    bitmapCreateBitmap = Bitmap.createBitmap(height7, width7, config);
                }
                new Canvas(bitmapCreateBitmap).drawBitmap(bitmapDecodeStream, matrix, j.f37294a);
                bitmapDecodeStream.recycle();
                bitmapDecodeStream = bitmapCreateBitmap;
            }
            BitmapDrawable bitmapDrawable2 = new BitmapDrawable(context.getResources(), bitmapDecodeStream);
            if (options.inSampleSize <= 1) {
                z10 = true;
            } else {
                z10 = true;
            }
            return new e(bitmapDrawable2, z10);
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(c0Var, th2);
                throw th3;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // z2.f
    public final Object a(gc.d<? super e> dVar) throws Throwable {
        c cVar;
        id.h hVar;
        b bVar;
        id.h hVar2;
        Throwable th2;
        if (dVar instanceof c) {
            cVar = (c) dVar;
            int i10 = cVar.f37278e;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                cVar.f37278e = i10 - Integer.MIN_VALUE;
            } else {
                cVar = new c((ic.c) dVar);
            }
        } else {
            cVar = new c((ic.c) dVar);
        }
        Object obj = cVar.f37276c;
        int i11 = cVar.f37278e;
        hc.a aVar = hc.a.f23978a;
        try {
            if (i11 == 0) {
                cc.l.a(obj);
                cVar.f37274a = this;
                hVar = this.f37269c;
                cVar.f37275b = hVar;
                cVar.f37278e = 1;
                if (hVar.a(cVar) != aVar) {
                    bVar = this;
                }
                return aVar;
            }
            if (i11 != 1) {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                hVar2 = (id.h) cVar.f37274a;
                try {
                    cc.l.a(obj);
                    e eVar = (e) obj;
                    hVar2.release();
                    return eVar;
                } catch (Throwable th3) {
                    th2 = th3;
                    hVar2.release();
                    throw th2;
                }
            }
            id.h hVar3 = cVar.f37275b;
            bVar = (b) cVar.f37274a;
            cc.l.a(obj);
            hVar = hVar3;
            c1 c1Var = new c1(bVar, 18);
            cVar.f37274a = hVar;
            cVar.f37275b = null;
            cVar.f37278e = 2;
            Object objE = h3.k.e(c1Var, cVar);
            if (objE != aVar) {
                hVar2 = hVar;
                obj = objE;
                e eVar2 = (e) obj;
                hVar2.release();
                return eVar2;
            }
            return aVar;
        } catch (Throwable th4) {
            hVar2 = hVar;
            th2 = th4;
            hVar2.release();
            throw th2;
        }
    }
}
