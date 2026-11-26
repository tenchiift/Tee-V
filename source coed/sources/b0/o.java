package b0;

import androidx.appcompat.app.t;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static int f4384f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ArrayList<a0.h> f4385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f4386b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4387c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ArrayList<a> f4388d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4389e;

    public static class a {
    }

    public final void a(ArrayList<o> arrayList) {
        int size = this.f4385a.size();
        if (this.f4389e != -1 && size > 0) {
            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                o oVar = arrayList.get(i10);
                if (this.f4389e == oVar.f4386b) {
                    c(this.f4387c, oVar);
                }
            }
        }
        if (size == 0) {
            arrayList.remove(this);
        }
    }

    public final int b(y.d dVar, int i10) {
        int iN;
        int iN2;
        ArrayList<a0.h> arrayList = this.f4385a;
        if (arrayList.size() == 0) {
            return 0;
        }
        a0.i iVar = (a0.i) arrayList.get(0).V;
        dVar.t();
        iVar.b(dVar, false);
        for (int i11 = 0; i11 < arrayList.size(); i11++) {
            arrayList.get(i11).b(dVar, false);
        }
        if (i10 == 0 && iVar.A0 > 0) {
            a0.c.a(iVar, dVar, arrayList, 0);
        }
        if (i10 == 1 && iVar.B0 > 0) {
            a0.c.a(iVar, dVar, arrayList, 1);
        }
        try {
            dVar.p();
        } catch (Exception e10) {
            System.err.println(e10.toString() + "\n" + Arrays.toString(e10.getStackTrace()).replace("[", "   at ").replace(",", "\n   at").replace("]", ""));
        }
        this.f4388d = new ArrayList<>();
        for (int i12 = 0; i12 < arrayList.size(); i12++) {
            a0.h hVar = arrayList.get(i12);
            a aVar = new a();
            new WeakReference(hVar);
            y.d.n(hVar.J);
            y.d.n(hVar.K);
            y.d.n(hVar.L);
            y.d.n(hVar.M);
            y.d.n(hVar.N);
            this.f4388d.add(aVar);
        }
        if (i10 == 0) {
            iN = y.d.n(iVar.J);
            iN2 = y.d.n(iVar.L);
            dVar.t();
        } else {
            iN = y.d.n(iVar.K);
            iN2 = y.d.n(iVar.M);
            dVar.t();
        }
        return iN2 - iN;
    }

    public final void c(int i10, o oVar) {
        int i11 = oVar.f4386b;
        ArrayList<a0.h> arrayList = this.f4385a;
        int size = arrayList.size();
        int i12 = 0;
        while (i12 < size) {
            a0.h hVar = arrayList.get(i12);
            i12++;
            a0.h hVar2 = hVar;
            ArrayList<a0.h> arrayList2 = oVar.f4385a;
            if (!arrayList2.contains(hVar2)) {
                arrayList2.add(hVar2);
            }
            if (i10 == 0) {
                hVar2.f76p0 = i11;
            } else {
                hVar2.f78q0 = i11;
            }
        }
        this.f4389e = i11;
    }

    public final String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder();
        int i10 = this.f4387c;
        if (i10 == 0) {
            str = "Horizontal";
        } else if (i10 == 1) {
            str = "Vertical";
        } else {
            str = i10 == 2 ? "Both" : "Unknown";
        }
        sb2.append(str);
        sb2.append(" [");
        String strC = a0.g.c(sb2, this.f4386b, "] <");
        ArrayList<a0.h> arrayList = this.f4385a;
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            a0.h hVar = arrayList.get(i11);
            i11++;
            StringBuilder sbF = t.f(strC, " ");
            sbF.append(hVar.f65j0);
            strC = sbF.toString();
        }
        return a9.a.d(strC, " >");
    }
}
