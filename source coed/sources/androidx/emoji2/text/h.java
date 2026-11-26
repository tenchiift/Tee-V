package androidx.emoji2.text;

import android.graphics.Typeface;
import android.util.SparseArray;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f1.b f2690a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final char[] f2691b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f2692c = new a(1024);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Typeface f2693d;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final SparseArray<a> f2694a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public e1.h f2695b;

        public a() {
            this(1);
        }

        public a(int i10) {
            this.f2694a = new SparseArray<>(i10);
        }

        public final void a(e1.h hVar, int i10, int i11) {
            int iA = hVar.a(i10);
            SparseArray<a> sparseArray = this.f2694a;
            a aVar = sparseArray == null ? null : sparseArray.get(iA);
            if (aVar == null) {
                aVar = new a();
                sparseArray.put(hVar.a(i10), aVar);
            }
            if (i11 > i10) {
                aVar.a(hVar, i10 + 1, i11);
            } else {
                aVar.f2695b = hVar;
            }
        }
    }

    public h(Typeface typeface, f1.b bVar) {
        int i10;
        int i11;
        int i12;
        int i13;
        this.f2693d = typeface;
        this.f2690a = bVar;
        int iA = bVar.a(6);
        if (iA != 0) {
            int i14 = iA + bVar.f22636a;
            i10 = bVar.f22637b.getInt(bVar.f22637b.getInt(i14) + i14);
        } else {
            i10 = 0;
        }
        this.f2691b = new char[i10 * 2];
        int iA2 = bVar.a(6);
        if (iA2 != 0) {
            int i15 = iA2 + bVar.f22636a;
            i11 = bVar.f22637b.getInt(bVar.f22637b.getInt(i15) + i15);
        } else {
            i11 = 0;
        }
        for (int i16 = 0; i16 < i11; i16++) {
            e1.h hVar = new e1.h(this, i16);
            f1.a aVarB = hVar.b();
            int iA3 = aVarB.a(4);
            Character.toChars(iA3 != 0 ? aVarB.f22637b.getInt(iA3 + aVarB.f22636a) : 0, this.f2691b, i16 * 2);
            f1.a aVarB2 = hVar.b();
            int iA4 = aVarB2.a(16);
            if (iA4 != 0) {
                int i17 = iA4 + aVarB2.f22636a;
                i12 = aVarB2.f22637b.getInt(aVarB2.f22637b.getInt(i17) + i17);
            } else {
                i12 = 0;
            }
            cd.f.f("invalid metadata codepoint length", i12 > 0);
            a aVar = this.f2692c;
            f1.a aVarB3 = hVar.b();
            int iA5 = aVarB3.a(16);
            if (iA5 != 0) {
                int i18 = iA5 + aVarB3.f22636a;
                i13 = aVarB3.f22637b.getInt(aVarB3.f22637b.getInt(i18) + i18);
            } else {
                i13 = 0;
            }
            aVar.a(hVar, 0, i13 - 1);
        }
    }
}
