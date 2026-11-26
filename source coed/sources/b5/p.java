package b5;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final a f4527g = new a();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final b f4528h = new b();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4532d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4533e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4534f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c[] f4530b = new c[5];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<c> f4529a = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4531c = -1;

    public static class a implements Comparator<c> {
        @Override // java.util.Comparator
        public final int compare(c cVar, c cVar2) {
            return cVar.f4535a - cVar2.f4535a;
        }
    }

    public static class b implements Comparator<c> {
        @Override // java.util.Comparator
        public final int compare(c cVar, c cVar2) {
            float f10 = cVar.f4537c;
            float f11 = cVar2.f4537c;
            if (f10 < f11) {
                return -1;
            }
            return f11 < f10 ? 1 : 0;
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f4535a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4536b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f4537c;
    }

    public final void a(int i10, float f10) {
        c cVar;
        int i11 = this.f4531c;
        ArrayList<c> arrayList = this.f4529a;
        if (i11 != 1) {
            Collections.sort(arrayList, f4527g);
            this.f4531c = 1;
        }
        int i12 = this.f4534f;
        c[] cVarArr = this.f4530b;
        if (i12 > 0) {
            int i13 = i12 - 1;
            this.f4534f = i13;
            cVar = cVarArr[i13];
        } else {
            cVar = new c();
        }
        int i14 = this.f4532d;
        this.f4532d = i14 + 1;
        cVar.f4535a = i14;
        cVar.f4536b = i10;
        cVar.f4537c = f10;
        arrayList.add(cVar);
        this.f4533e += i10;
        while (true) {
            int i15 = this.f4533e;
            if (i15 <= 2000) {
                return;
            }
            int i16 = i15 - 2000;
            c cVar2 = arrayList.get(0);
            int i17 = cVar2.f4536b;
            if (i17 <= i16) {
                this.f4533e -= i17;
                arrayList.remove(0);
                int i18 = this.f4534f;
                if (i18 < 5) {
                    this.f4534f = i18 + 1;
                    cVarArr[i18] = cVar2;
                }
            } else {
                cVar2.f4536b = i17 - i16;
                this.f4533e -= i16;
            }
        }
    }

    public final float b() {
        int i10 = this.f4531c;
        ArrayList<c> arrayList = this.f4529a;
        if (i10 != 0) {
            Collections.sort(arrayList, f4528h);
            this.f4531c = 0;
        }
        float f10 = 0.5f * this.f4533e;
        int i11 = 0;
        for (int i12 = 0; i12 < arrayList.size(); i12++) {
            c cVar = arrayList.get(i12);
            i11 += cVar.f4536b;
            if (i11 >= f10) {
                return cVar.f4537c;
            }
        }
        if (arrayList.isEmpty()) {
            return Float.NaN;
        }
        return ((c) a9.b.b(1, arrayList)).f4537c;
    }
}
