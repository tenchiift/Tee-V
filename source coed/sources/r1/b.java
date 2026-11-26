package r1;

import android.graphics.Bitmap;
import android.graphics.Color;
import android.util.SparseBooleanArray;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f31872f = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<d> f31873a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<r1.c> f31874b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d f31877e;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseBooleanArray f31876d = new SparseBooleanArray();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final v.a f31875c = new v.a();

    public static class a implements c {
        @Override // r1.b.c
        public final boolean a(float[] fArr) {
            float f10 = fArr[2];
            if (f10 < 0.95f && f10 > 0.05f) {
                float f11 = fArr[0];
                if (f11 < 10.0f || f11 > 37.0f || fArr[1] > 0.82f) {
                    return true;
                }
            }
            return false;
        }
    }

    /* JADX INFO: renamed from: r1.b$b, reason: collision with other inner class name */
    public static final class C0325b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Bitmap f31878a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList f31879b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f31880c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f31881d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f31882e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final ArrayList f31883f;

        public C0325b(Bitmap bitmap) {
            ArrayList arrayList = new ArrayList();
            this.f31879b = arrayList;
            this.f31880c = 16;
            this.f31881d = 12544;
            this.f31882e = -1;
            ArrayList arrayList2 = new ArrayList();
            this.f31883f = arrayList2;
            if (bitmap.isRecycled()) {
                throw new IllegalArgumentException("Bitmap is not valid");
            }
            arrayList2.add(b.f31872f);
            this.f31878a = bitmap;
            arrayList.add(r1.c.f31893d);
            arrayList.add(r1.c.f31894e);
            arrayList.add(r1.c.f31895f);
            arrayList.add(r1.c.f31896g);
            arrayList.add(r1.c.f31897h);
            arrayList.add(r1.c.f31898i);
        }

        /* JADX WARN: Code duplicated, block: B:77:0x0173  */
        public final b a() {
            int iMax;
            int i10;
            Bitmap bitmap = this.f31878a;
            if (bitmap == null) {
                throw new AssertionError();
            }
            double dSqrt = -1.0d;
            int i11 = this.f31881d;
            if (i11 > 0) {
                int height = bitmap.getHeight() * bitmap.getWidth();
                if (height > i11) {
                    dSqrt = Math.sqrt(((double) i11) / ((double) height));
                }
            } else {
                int i12 = this.f31882e;
                if (i12 > 0 && (iMax = Math.max(bitmap.getWidth(), bitmap.getHeight())) > i12) {
                    dSqrt = ((double) i12) / ((double) iMax);
                }
            }
            Bitmap bitmapCreateScaledBitmap = dSqrt <= 0.0d ? bitmap : Bitmap.createScaledBitmap(bitmap, (int) Math.ceil(((double) bitmap.getWidth()) * dSqrt), (int) Math.ceil(((double) bitmap.getHeight()) * dSqrt), false);
            int width = bitmapCreateScaledBitmap.getWidth();
            int height2 = bitmapCreateScaledBitmap.getHeight();
            int[] iArr = new int[width * height2];
            bitmapCreateScaledBitmap.getPixels(iArr, 0, width, 0, 0, width, height2);
            int i13 = this.f31880c;
            ArrayList arrayList = this.f31883f;
            r1.a aVar = new r1.a(iArr, i13, arrayList.isEmpty() ? null : (c[]) arrayList.toArray(new c[arrayList.size()]));
            if (bitmapCreateScaledBitmap != bitmap) {
                bitmapCreateScaledBitmap.recycle();
            }
            ArrayList arrayList2 = this.f31879b;
            b bVar = new b(arrayList2, aVar.f31860c);
            int size = arrayList2.size();
            int i14 = 0;
            while (true) {
                SparseBooleanArray sparseBooleanArray = bVar.f31876d;
                if (i14 >= size) {
                    sparseBooleanArray.clear();
                    return bVar;
                }
                r1.c cVar = (r1.c) arrayList2.get(i14);
                float[] fArr = cVar.f31901c;
                float[] fArr2 = cVar.f31899a;
                float f10 = 0.0f;
                for (float f11 : fArr) {
                    if (f11 > 0.0f) {
                        f10 += f11;
                    }
                }
                if (f10 != 0.0f) {
                    int length = fArr.length;
                    for (int i15 = 0; i15 < length; i15++) {
                        float f12 = fArr[i15];
                        if (f12 > 0.0f) {
                            fArr[i15] = f12 / f10;
                        }
                    }
                }
                List<d> list = bVar.f31873a;
                int size2 = list.size();
                int i16 = 0;
                d dVar = null;
                float f13 = 0.0f;
                while (i16 < size2) {
                    d dVar2 = list.get(i16);
                    float[] fArrB = dVar2.b();
                    float f14 = fArrB[1];
                    float[] fArr3 = cVar.f31900b;
                    if (f14 < fArr2[0] || f14 > fArr2[2]) {
                        i10 = size;
                    } else {
                        float f15 = fArrB[2];
                        if (f15 < fArr3[0] || f15 > fArr3[2] || sparseBooleanArray.get(dVar2.f31887d)) {
                            i10 = size;
                        } else {
                            float[] fArrB2 = dVar2.b();
                            d dVar3 = bVar.f31877e;
                            int i17 = dVar3 != null ? dVar3.f31888e : 1;
                            i10 = size;
                            float[] fArr4 = cVar.f31901c;
                            float f16 = fArr4[0];
                            float fAbs = f16 > 0.0f ? (1.0f - Math.abs(fArrB2[1] - fArr2[1])) * f16 : 0.0f;
                            float f17 = fArr4[1];
                            float fAbs2 = f17 > 0.0f ? (1.0f - Math.abs(fArrB2[2] - fArr3[1])) * f17 : 0.0f;
                            float f18 = fArr4[2];
                            float f19 = fAbs + fAbs2 + (f18 > 0.0f ? (dVar2.f31888e / i17) * f18 : 0.0f);
                            if (dVar == null || f19 > f13) {
                                dVar = dVar2;
                                f13 = f19;
                            }
                        }
                    }
                    i16++;
                    size = i10;
                }
                int i18 = size;
                if (dVar != null) {
                    sparseBooleanArray.append(dVar.f31887d, true);
                }
                bVar.f31875c.put(cVar, dVar);
                i14++;
                size = i18;
            }
        }
    }

    public interface c {
        boolean a(float[] fArr);
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f31884a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f31885b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f31886c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f31887d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f31888e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f31889f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f31890g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f31891h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public float[] f31892i;

        public d(int i10, int i11) {
            this.f31884a = Color.red(i10);
            this.f31885b = Color.green(i10);
            this.f31886c = Color.blue(i10);
            this.f31887d = i10;
            this.f31888e = i11;
        }

        public final void a() {
            if (this.f31889f) {
                return;
            }
            int i10 = this.f31887d;
            int iF = l0.a.f(-1, 4.5f, i10);
            int iF2 = l0.a.f(-1, 3.0f, i10);
            if (iF != -1 && iF2 != -1) {
                this.f31891h = l0.a.i(-1, iF);
                this.f31890g = l0.a.i(-1, iF2);
                this.f31889f = true;
                return;
            }
            int iF3 = l0.a.f(-16777216, 4.5f, i10);
            int iF4 = l0.a.f(-16777216, 3.0f, i10);
            if (iF3 == -1 || iF4 == -1) {
                this.f31891h = iF != -1 ? l0.a.i(-1, iF) : l0.a.i(-16777216, iF3);
                this.f31890g = iF2 != -1 ? l0.a.i(-1, iF2) : l0.a.i(-16777216, iF4);
                this.f31889f = true;
            } else {
                this.f31891h = l0.a.i(-16777216, iF3);
                this.f31890g = l0.a.i(-16777216, iF4);
                this.f31889f = true;
            }
        }

        public final float[] b() {
            if (this.f31892i == null) {
                this.f31892i = new float[3];
            }
            l0.a.a(this.f31884a, this.f31885b, this.f31886c, this.f31892i);
            return this.f31892i;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && d.class == obj.getClass()) {
                d dVar = (d) obj;
                if (this.f31888e == dVar.f31888e && this.f31887d == dVar.f31887d) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return (this.f31887d * 31) + this.f31888e;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder(d.class.getSimpleName());
            sb2.append(" [RGB: #");
            sb2.append(Integer.toHexString(this.f31887d));
            sb2.append("] [HSL: ");
            sb2.append(Arrays.toString(b()));
            sb2.append("] [Population: ");
            sb2.append(this.f31888e);
            sb2.append("] [Title Text: #");
            a();
            sb2.append(Integer.toHexString(this.f31890g));
            sb2.append("] [Body Text: #");
            a();
            sb2.append(Integer.toHexString(this.f31891h));
            sb2.append(']');
            return sb2.toString();
        }
    }

    public b(ArrayList arrayList, List list) {
        this.f31873a = list;
        this.f31874b = arrayList;
        int size = list.size();
        int i10 = Integer.MIN_VALUE;
        d dVar = null;
        for (int i11 = 0; i11 < size; i11++) {
            d dVar2 = (d) list.get(i11);
            int i12 = dVar2.f31888e;
            if (i12 > i10) {
                dVar = dVar2;
                i10 = i12;
            }
        }
        this.f31877e = dVar;
    }
}
