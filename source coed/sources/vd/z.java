package vd;

import java.io.File;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public final class z implements Comparable<z> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f35459b = File.separator;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f35460a;

    public static final class a {
        public static z a(File file) {
            String str = z.f35459b;
            String string = file.toString();
            h hVar = wd.c.f36283a;
            e eVar = new e();
            eVar.F(string);
            return wd.c.d(eVar, false);
        }

        public static z b(String str) {
            h hVar = wd.c.f36283a;
            e eVar = new e();
            eVar.F(str);
            return wd.c.d(eVar, false);
        }
    }

    public z(h hVar) {
        this.f35460a = hVar;
    }

    public final ArrayList a() {
        ArrayList arrayList = new ArrayList();
        int iA = wd.c.a(this);
        h hVar = this.f35460a;
        if (iA == -1) {
            iA = 0;
        } else if (iA < hVar.p() && hVar.v(iA) == 92) {
            iA++;
        }
        int iP = hVar.p();
        int i10 = iA;
        while (iA < iP) {
            if (hVar.v(iA) == 47 || hVar.v(iA) == 92) {
                arrayList.add(hVar.z(i10, iA));
                i10 = iA + 1;
            }
            iA++;
        }
        if (i10 < hVar.p()) {
            arrayList.add(hVar.z(i10, hVar.p()));
        }
        return arrayList;
    }

    public final z b() {
        h hVar = wd.c.f36286d;
        h hVar2 = this.f35460a;
        if (kotlin.jvm.internal.l.a(hVar2, hVar)) {
            return null;
        }
        h hVar3 = wd.c.f36283a;
        if (kotlin.jvm.internal.l.a(hVar2, hVar3)) {
            return null;
        }
        h hVar4 = wd.c.f36284b;
        if (kotlin.jvm.internal.l.a(hVar2, hVar4)) {
            return null;
        }
        h hVar5 = wd.c.f36287e;
        int iP = hVar2.p();
        byte[] bArr = hVar5.f35415a;
        if (hVar2.x(iP - bArr.length, hVar5, bArr.length) && (hVar2.p() == 2 || hVar2.x(hVar2.p() - 3, hVar3, 1) || hVar2.x(hVar2.p() - 3, hVar4, 1))) {
            return null;
        }
        int i10 = b.f35380b;
        hVar2.getClass();
        int iW = hVar2.w(hVar3.u(), i10);
        if (iW == -1) {
            hVar2.getClass();
            iW = hVar2.w(hVar4.u(), i10);
        }
        if (iW == 2 && e() != null) {
            if (hVar2.p() == 3) {
                return null;
            }
            return new z(h.A(hVar2, 0, 3, 1));
        }
        if (iW == 1 && hVar2.x(0, hVar4, hVar4.p())) {
            return null;
        }
        if (iW != -1 || e() == null) {
            if (iW == -1) {
                return new z(hVar);
            }
            return iW == 0 ? new z(h.A(hVar2, 0, 1, 1)) : new z(h.A(hVar2, 0, iW, 1));
        }
        if (hVar2.p() == 2) {
            return null;
        }
        return new z(h.A(hVar2, 0, 2, 1));
    }

    public final z c(z zVar) {
        int iA = wd.c.a(this);
        h hVar = this.f35460a;
        z zVar2 = iA == -1 ? null : new z(hVar.z(0, iA));
        zVar.getClass();
        h hVar2 = zVar.f35460a;
        int iA2 = wd.c.a(zVar);
        if (!kotlin.jvm.internal.l.a(zVar2, iA2 != -1 ? new z(hVar2.z(0, iA2)) : null)) {
            throw new IllegalArgumentException(("Paths of different roots cannot be relative to each other: " + this + " and " + zVar).toString());
        }
        ArrayList arrayListA = a();
        ArrayList arrayListA2 = zVar.a();
        int iMin = Math.min(arrayListA.size(), arrayListA2.size());
        int i10 = 0;
        while (i10 < iMin && kotlin.jvm.internal.l.a(arrayListA.get(i10), arrayListA2.get(i10))) {
            i10++;
        }
        if (i10 == iMin && hVar.p() == hVar2.p()) {
            return a.b(".");
        }
        if (arrayListA2.subList(i10, arrayListA2.size()).indexOf(wd.c.f36287e) != -1) {
            throw new IllegalArgumentException(("Impossible relative path to resolve: " + this + " and " + zVar).toString());
        }
        e eVar = new e();
        h hVarC = wd.c.c(zVar);
        if (hVarC == null && (hVarC = wd.c.c(this)) == null) {
            hVarC = wd.c.f(f35459b);
        }
        int size = arrayListA2.size();
        for (int i11 = i10; i11 < size; i11++) {
            eVar.q(wd.c.f36287e);
            eVar.q(hVarC);
        }
        int size2 = arrayListA.size();
        while (i10 < size2) {
            eVar.q((h) arrayListA.get(i10));
            eVar.q(hVarC);
            i10++;
        }
        return wd.c.d(eVar, false);
    }

    @Override // java.lang.Comparable
    public final int compareTo(z zVar) {
        return this.f35460a.compareTo(zVar.f35460a);
    }

    public final z d(String str) {
        e eVar = new e();
        eVar.F(str);
        return wd.c.b(this, wd.c.d(eVar, false), false);
    }

    public final Character e() {
        h hVar = wd.c.f36283a;
        h hVar2 = this.f35460a;
        if (h.s(hVar2, hVar) != -1 || hVar2.p() < 2 || hVar2.v(1) != 58) {
            return null;
        }
        char cV = (char) hVar2.v(0);
        if (('a' > cV || cV >= '{') && ('A' > cV || cV >= '[')) {
            return null;
        }
        return Character.valueOf(cV);
    }

    public final boolean equals(Object obj) {
        return (obj instanceof z) && kotlin.jvm.internal.l.a(((z) obj).f35460a, this.f35460a);
    }

    public final int hashCode() {
        return this.f35460a.hashCode();
    }

    public final File toFile() {
        return new File(this.f35460a.E());
    }

    public final String toString() {
        return this.f35460a.E();
    }
}
