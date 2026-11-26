package r1;

import android.graphics.Color;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.PriorityQueue;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final C0324a f31857f = new C0324a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f31858a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f31859b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f31860c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final r1.b.c[] f31861d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float[] f31862e = new float[3];

    /* JADX INFO: renamed from: r1.a$a, reason: collision with other inner class name */
    public static class C0324a implements Comparator<b> {
        @Override // java.util.Comparator
        public final int compare(b bVar, b bVar2) {
            return bVar2.b() - bVar.b();
        }
    }

    public class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f31863a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f31864b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f31865c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f31866d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f31867e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f31868f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f31869g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f31870h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f31871i;

        public b(int i10, int i11) {
            this.f31863a = i10;
            this.f31864b = i11;
            a();
        }

        public final void a() {
            a aVar = a.this;
            int[] iArr = aVar.f31858a;
            int[] iArr2 = aVar.f31859b;
            int i10 = NetworkUtil.UNAVAILABLE;
            int i11 = NetworkUtil.UNAVAILABLE;
            int i12 = NetworkUtil.UNAVAILABLE;
            int i13 = Integer.MIN_VALUE;
            int i14 = Integer.MIN_VALUE;
            int i15 = Integer.MIN_VALUE;
            int i16 = 0;
            for (int i17 = this.f31863a; i17 <= this.f31864b; i17++) {
                int i18 = iArr[i17];
                i16 += iArr2[i18];
                int i19 = (i18 >> 10) & 31;
                int i20 = (i18 >> 5) & 31;
                int i21 = i18 & 31;
                if (i19 > i13) {
                    i13 = i19;
                }
                if (i19 < i10) {
                    i10 = i19;
                }
                if (i20 > i14) {
                    i14 = i20;
                }
                if (i20 < i11) {
                    i11 = i20;
                }
                if (i21 > i15) {
                    i15 = i21;
                }
                if (i21 < i12) {
                    i12 = i21;
                }
            }
            this.f31866d = i10;
            this.f31867e = i13;
            this.f31868f = i11;
            this.f31869g = i14;
            this.f31870h = i12;
            this.f31871i = i15;
            this.f31865c = i16;
        }

        public final int b() {
            return ((this.f31871i - this.f31870h) + 1) * ((this.f31869g - this.f31868f) + 1) * ((this.f31867e - this.f31866d) + 1);
        }
    }

    public a(int[] iArr, int i10, r1.b.c[] cVarArr) {
        b bVar;
        this.f31861d = cVarArr;
        int[] iArr2 = new int[32768];
        this.f31859b = iArr2;
        for (int i11 = 0; i11 < iArr.length; i11++) {
            int i12 = iArr[i11];
            int iB = b(Color.blue(i12), 8, 5) | (b(Color.red(i12), 8, 5) << 10) | (b(Color.green(i12), 8, 5) << 5);
            iArr[i11] = iB;
            iArr2[iB] = iArr2[iB] + 1;
        }
        int i13 = 0;
        for (int i14 = 0; i14 < 32768; i14++) {
            if (iArr2[i14] > 0) {
                int iRgb = Color.rgb(b((i14 >> 10) & 31, 5, 8), b((i14 >> 5) & 31, 5, 8), b(i14 & 31, 5, 8));
                float[] fArr = this.f31862e;
                ThreadLocal<double[]> threadLocal = l0.a.f27034a;
                l0.a.a(Color.red(iRgb), Color.green(iRgb), Color.blue(iRgb), fArr);
                r1.b.c[] cVarArr2 = this.f31861d;
                if (cVarArr2 != null && cVarArr2.length > 0) {
                    for (r1.b.c cVar : cVarArr2) {
                        if (!cVar.a(fArr)) {
                            iArr2[i14] = 0;
                            break;
                        }
                    }
                }
            }
            if (iArr2[i14] > 0) {
                i13++;
            }
        }
        int[] iArr3 = new int[i13];
        this.f31858a = iArr3;
        int i15 = 0;
        for (int i16 = 0; i16 < 32768; i16++) {
            if (iArr2[i16] > 0) {
                iArr3[i15] = i16;
                i15++;
            }
        }
        if (i13 <= i10) {
            this.f31860c = new ArrayList();
            for (int i17 = 0; i17 < i13; i17++) {
                int i18 = iArr3[i17];
                this.f31860c.add(new r1.b.d(Color.rgb(b((i18 >> 10) & 31, 5, 8), b((i18 >> 5) & 31, 5, 8), b(i18 & 31, 5, 8)), iArr2[i18]));
            }
            return;
        }
        PriorityQueue<b> priorityQueue = new PriorityQueue(i10, f31857f);
        priorityQueue.offer(new b(0, this.f31858a.length - 1));
        while (priorityQueue.size() < i10 && (bVar = (b) priorityQueue.poll()) != null) {
            int i19 = bVar.f31864b;
            int iMin = bVar.f31863a;
            if ((i19 + 1) - iMin <= 1) {
                break;
            }
            a aVar = a.this;
            if ((i19 + 1) - iMin <= 1) {
                throw new IllegalStateException("Can not split a box with only 1 color");
            }
            int i20 = bVar.f31867e - bVar.f31866d;
            int i21 = bVar.f31869g - bVar.f31868f;
            int i22 = bVar.f31871i - bVar.f31870h;
            int i23 = (i20 < i21 || i20 < i22) ? (i21 < i20 || i21 < i22) ? -1 : -2 : -3;
            int[] iArr4 = aVar.f31858a;
            int[] iArr5 = aVar.f31859b;
            a(iArr4, i23, iMin, i19);
            Arrays.sort(iArr4, iMin, bVar.f31864b + 1);
            a(iArr4, i23, iMin, bVar.f31864b);
            int i24 = bVar.f31865c / 2;
            int i25 = iMin;
            int i26 = 0;
            while (true) {
                int i27 = bVar.f31864b;
                if (i25 > i27) {
                    break;
                }
                i26 += iArr5[iArr4[i25]];
                if (i26 >= i24) {
                    iMin = Math.min(i27 - 1, i25);
                    break;
                }
                i25++;
            }
            b bVar2 = aVar.new b(iMin + 1, bVar.f31864b);
            bVar.f31864b = iMin;
            bVar.a();
            priorityQueue.offer(bVar2);
            priorityQueue.offer(bVar);
        }
        ArrayList arrayList = new ArrayList(priorityQueue.size());
        for (b bVar3 : priorityQueue) {
            a aVar2 = a.this;
            int[] iArr6 = aVar2.f31858a;
            int[] iArr7 = aVar2.f31859b;
            int i28 = 0;
            int i29 = 0;
            int i30 = 0;
            int i31 = 0;
            for (int i32 = bVar3.f31863a; i32 <= bVar3.f31864b; i32++) {
                int i33 = iArr6[i32];
                int i34 = iArr7[i33];
                i29 += i34;
                i28 = (((i33 >> 10) & 31) * i34) + i28;
                i30 = (((i33 >> 5) & 31) * i34) + i30;
                i31 += i34 * (i33 & 31);
            }
            float f10 = i29;
            r1.b.d dVar = new r1.b.d(Color.rgb(b(Math.round(i28 / f10), 5, 8), b(Math.round(i30 / f10), 5, 8), b(Math.round(i31 / f10), 5, 8)), i29);
            float[] fArrB = dVar.b();
            r1.b.c[] cVarArr3 = this.f31861d;
            if (cVarArr3 != null && cVarArr3.length > 0) {
                int length = cVarArr3.length;
                int i35 = 0;
                while (true) {
                    if (i35 < length) {
                        if (!cVarArr3[i35].a(fArrB)) {
                            break;
                        } else {
                            i35++;
                        }
                    }
                }
            }
            arrayList.add(dVar);
        }
        this.f31860c = arrayList;
    }

    public static void a(int[] iArr, int i10, int i11, int i12) {
        if (i10 == -2) {
            while (i11 <= i12) {
                int i13 = iArr[i11];
                iArr[i11] = (i13 & 31) | (((i13 >> 5) & 31) << 10) | (((i13 >> 10) & 31) << 5);
                i11++;
            }
            return;
        }
        if (i10 != -1) {
            return;
        }
        while (i11 <= i12) {
            int i14 = iArr[i11];
            iArr[i11] = ((i14 >> 10) & 31) | ((i14 & 31) << 10) | (((i14 >> 5) & 31) << 5);
            i11++;
        }
    }

    public static int b(int i10, int i11, int i12) {
        return (i12 > i11 ? i10 << (i12 - i11) : i10 >> (i11 - i12)) & ((1 << i12) - 1);
    }
}
