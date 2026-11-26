package d7;

import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class a0 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final y f21453h = new y(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final z f21454i = new z();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f21455a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21459e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f21460f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f21461g;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a[] f21457c = new a[5];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<a> f21456b = new ArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21458d = -1;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f21462a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f21463b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f21464c;
    }

    public a0(int i10) {
        this.f21455a = i10;
    }

    public final void a(int i10, float f10) {
        a aVar;
        int i11 = this.f21458d;
        ArrayList<a> arrayList = this.f21456b;
        if (i11 != 1) {
            Collections.sort(arrayList, f21453h);
            this.f21458d = 1;
        }
        int i12 = this.f21461g;
        a[] aVarArr = this.f21457c;
        if (i12 > 0) {
            int i13 = i12 - 1;
            this.f21461g = i13;
            aVar = aVarArr[i13];
        } else {
            aVar = new a();
        }
        int i14 = this.f21459e;
        this.f21459e = i14 + 1;
        aVar.f21462a = i14;
        aVar.f21463b = i10;
        aVar.f21464c = f10;
        arrayList.add(aVar);
        this.f21460f += i10;
        while (true) {
            int i15 = this.f21460f;
            int i16 = this.f21455a;
            if (i15 <= i16) {
                return;
            }
            int i17 = i15 - i16;
            a aVar2 = arrayList.get(0);
            int i18 = aVar2.f21463b;
            if (i18 <= i17) {
                this.f21460f -= i18;
                arrayList.remove(0);
                int i19 = this.f21461g;
                if (i19 < 5) {
                    this.f21461g = i19 + 1;
                    aVarArr[i19] = aVar2;
                }
            } else {
                aVar2.f21463b = i18 - i17;
                this.f21460f -= i17;
            }
        }
    }

    public final float b() {
        int i10 = this.f21458d;
        ArrayList<a> arrayList = this.f21456b;
        if (i10 != 0) {
            Collections.sort(arrayList, f21454i);
            this.f21458d = 0;
        }
        float f10 = 0.5f * this.f21460f;
        int i11 = 0;
        for (int i12 = 0; i12 < arrayList.size(); i12++) {
            a aVar = arrayList.get(i12);
            i11 += aVar.f21463b;
            if (i11 >= f10) {
                return aVar.f21464c;
            }
        }
        if (arrayList.isEmpty()) {
            return Float.NaN;
        }
        return ((a) a9.b.b(1, arrayList)).f21464c;
    }
}
