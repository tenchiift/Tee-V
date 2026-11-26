package androidx.recyclerview.widget;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f3978a = new a();

    public class a implements Comparator<c> {
        @Override // java.util.Comparator
        public final int compare(c cVar, c cVar2) {
            return cVar.f3979a - cVar2.f3979a;
        }
    }

    public static abstract class b {
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f3979a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f3980b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f3981c;

        public c(int i10, int i11, int i12) {
            this.f3979a = i10;
            this.f3980b = i11;
            this.f3981c = i12;
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int[] f3982a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final mh.p.a f3983b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f3984c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f3985d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f3986e;

        public d(mh.p.a aVar, ArrayList arrayList, int[] iArr, int[] iArr2) {
            int i10;
            int i11;
            this.f3982a = iArr2;
            Arrays.fill(iArr, 0);
            Arrays.fill(iArr2, 0);
            this.f3983b = aVar;
            int size = aVar.f28499a.size();
            this.f3984c = size;
            int size2 = aVar.f28500b.size();
            this.f3985d = size2;
            this.f3986e = true;
            c cVar = arrayList.isEmpty() ? null : (c) arrayList.get(0);
            if (cVar == null || cVar.f3979a != 0 || cVar.f3980b != 0) {
                arrayList.add(0, new c(0, 0, 0));
            }
            arrayList.add(new c(size, size2, 0));
            int size3 = arrayList.size();
            int i12 = 0;
            while (i12 < size3) {
                Object obj = arrayList.get(i12);
                i12++;
                c cVar2 = (c) obj;
                for (int i13 = 0; i13 < cVar2.f3981c; i13++) {
                    int i14 = cVar2.f3979a + i13;
                    int i15 = cVar2.f3980b + i13;
                    iArr[i14] = (i15 << 4) | 1;
                    iArr2[i15] = (i14 << 4) | 1;
                }
            }
            if (this.f3986e) {
                int size4 = arrayList.size();
                int i16 = 0;
                int i17 = 0;
                while (i17 < size4) {
                    Object obj2 = arrayList.get(i17);
                    i17++;
                    c cVar3 = (c) obj2;
                    while (true) {
                        i10 = cVar3.f3979a;
                        if (i16 < i10) {
                            if (iArr[i16] == 0) {
                                int size5 = arrayList.size();
                                int i18 = 0;
                                for (int i19 = 0; i19 < size5; i19++) {
                                    c cVar4 = (c) arrayList.get(i19);
                                    while (true) {
                                        i11 = cVar4.f3980b;
                                        if (i18 < i11) {
                                            if (iArr2[i18] == 0 && aVar.a(i16, i18)) {
                                                iArr[i16] = (i18 << 4) | 8;
                                                iArr2[i18] = (i16 << 4) | 8;
                                                break;
                                            }
                                            i18++;
                                        }
                                    }
                                    i18 = cVar4.f3981c + i11;
                                }
                            }
                            i16++;
                        }
                    }
                    i16 = cVar3.f3981c + i10;
                }
            }
        }

        public static e a(ArrayDeque arrayDeque, int i10, boolean z10) {
            e eVar;
            Iterator it = arrayDeque.iterator();
            while (true) {
                if (!it.hasNext()) {
                    eVar = null;
                    break;
                }
                eVar = (e) it.next();
                if (eVar.f3987a == i10 && eVar.f3989c == z10) {
                    it.remove();
                    break;
                }
            }
            while (it.hasNext()) {
                e eVar2 = (e) it.next();
                if (z10) {
                    eVar2.f3988b--;
                } else {
                    eVar2.f3988b++;
                }
            }
            return eVar;
        }
    }

    public static class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f3987a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3988b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f3989c;

        public e(int i10, int i11, boolean z10) {
            this.f3987a = i10;
            this.f3988b = i11;
            this.f3989c = z10;
        }
    }

    public static class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3990a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3991b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3992c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3993d;

        public final int a() {
            return this.f3993d - this.f3992c;
        }

        public final int b() {
            return this.f3991b - this.f3990a;
        }
    }

    public static class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3994a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3995b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3996c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3997d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f3998e;

        public final int a() {
            return Math.min(this.f3996c - this.f3994a, this.f3997d - this.f3995b);
        }
    }
}
