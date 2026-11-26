package lh;

import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import kg.f3;

/* JADX INFO: loaded from: classes4.dex */
public final class c implements k3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f27912a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f27913b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f27914a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final float f27915b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final float f27916c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b f27917d;

        public a(float f10, float f11, float f12, b bVar) {
            this.f27914a = f10;
            this.f27915b = f11;
            this.f27916c = f12;
            this.f27917d = bVar;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return Float.compare(this.f27914a, aVar.f27914a) == 0 && Float.compare(this.f27915b, aVar.f27915b) == 0 && Float.compare(this.f27916c, aVar.f27916c) == 0 && this.f27917d == aVar.f27917d;
        }

        public final int hashCode() {
            return this.f27917d.hashCode() + ((Float.floatToIntBits(this.f27916c) + ((Float.floatToIntBits(this.f27915b) + (Float.floatToIntBits(this.f27914a) * 31)) * 31)) * 31);
        }

        public final String toString() {
            return "Config(shadowRadius=" + this.f27914a + ", shadowDx=" + this.f27915b + ", shadowDy=" + this.f27916c + ", quality=" + this.f27917d + ")";
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f27918a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f27919b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f27920c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ b[] f27921d;

        static {
            b bVar = new b("FAST", 0);
            f27918a = bVar;
            b bVar2 = new b("BALANCED", 1);
            f27919b = bVar2;
            b bVar3 = new b("HIGH", 2);
            f27920c = bVar3;
            f27921d = new b[]{bVar, bVar2, bVar3};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f27921d.clone();
        }
    }

    public c() {
        a aVar;
        int iD = f3.B.d();
        b bVar = b.f27918a;
        b bVar2 = b.f27920c;
        b bVar3 = b.f27919b;
        int iOrdinal = (iD != -1 ? iD != 1 ? bVar3 : bVar2 : bVar).ordinal();
        if (iOrdinal == 0) {
            aVar = new a(4.0f, 2.0f, 2.0f, bVar);
        } else if (iOrdinal == 1) {
            aVar = new a(6.0f, 4.0f, 4.0f, bVar3);
        } else {
            if (iOrdinal != 2) {
                throw new cc.h();
            }
            aVar = new a(10.0f, 8.0f, 8.0f, bVar2);
        }
        this.f27912a = aVar;
        this.f27913b = "drop_shadow_" + aVar.f27914a + "_" + aVar.f27915b + "_" + aVar.f27916c + "_1610612736_" + aVar.f27917d;
    }

    @Override // k3.b
    public final String a() {
        return this.f27913b;
    }

    @Override // k3.b
    public final Bitmap b(Bitmap bitmap) {
        a aVar = this.f27912a;
        b bVar = aVar.f27917d;
        float f10 = aVar.f27915b;
        float f11 = aVar.f27916c;
        float f12 = aVar.f27914a;
        int iOrdinal = bVar.ordinal();
        if (iOrdinal == 0) {
            int iMax = (int) ((Math.max(f10, f11) / 2) + f12);
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth() + iMax, bitmap.getHeight() + iMax, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            Paint paint = new Paint();
            paint.setAntiAlias(true);
            paint.setShadowLayer(f12, f10, f11, 1610612736);
            canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
            return bitmapCreateBitmap;
        }
        if (iOrdinal == 1) {
            int iMax2 = (int) (Math.max(f10, f11) + f12);
            Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(bitmap.getWidth() + iMax2, bitmap.getHeight() + iMax2, Bitmap.Config.ARGB_8888);
            Canvas canvas2 = new Canvas(bitmapCreateBitmap2);
            Paint paint2 = new Paint();
            paint2.setAntiAlias(true);
            paint2.setColor(-16777216);
            paint2.setShadowLayer(f12, f10, f11, 1610612736);
            canvas2.drawRoundRect(new RectF(0.0f, 0.0f, bitmap.getWidth(), bitmap.getHeight()), 2.0f, 2.0f, paint2);
            canvas2.drawBitmap(bitmap, 0.0f, 0.0f, (Paint) null);
            return bitmapCreateBitmap2;
        }
        if (iOrdinal != 2) {
            throw new cc.h();
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int iMax3 = (int) (Math.max(f10, f11) + (1.5f * f12));
        float f13 = width;
        int i10 = (int) (f13 * 0.5f);
        float f14 = height;
        int i11 = (int) (f14 * 0.5f);
        Bitmap bitmapCreateBitmap3 = Bitmap.createBitmap(i10 + iMax3, i11 + iMax3, Bitmap.Config.ALPHA_8);
        Canvas canvas3 = new Canvas(bitmapCreateBitmap3);
        Paint paint3 = new Paint();
        paint3.setAntiAlias(true);
        paint3.setColor(1610612736);
        float f15 = f10 * 0.5f;
        float f16 = f11 * 0.5f;
        canvas3.drawRoundRect(new RectF(f15, f16, i10 + f15, i11 + f16), 2.0f, 2.0f, paint3);
        Paint paint4 = new Paint();
        paint4.setMaskFilter(new BlurMaskFilter(f12 * 0.5f, BlurMaskFilter.Blur.NORMAL));
        Bitmap bitmapCreateBitmap4 = Bitmap.createBitmap(width + iMax3, height + iMax3, Bitmap.Config.ARGB_8888);
        Canvas canvas4 = new Canvas(bitmapCreateBitmap4);
        Matrix matrix = new Matrix();
        matrix.setScale(2.0f, 2.0f);
        canvas4.drawBitmap(bitmapCreateBitmap3, matrix, paint4);
        bitmapCreateBitmap3.recycle();
        canvas4.drawBitmap(bitmap, 0.0f, 0.0f, (Paint) null);
        Paint paint5 = new Paint();
        paint5.setAntiAlias(true);
        paint5.setStyle(Paint.Style.STROKE);
        paint5.setStrokeWidth(0.5f);
        paint5.setColor(285212671);
        canvas4.drawRoundRect(new RectF(0.0f, 0.0f, f13, f14), 2.0f, 2.0f, paint5);
        return bitmapCreateBitmap4;
    }
}
