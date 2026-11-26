package e4;

import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22102a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f22103b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22104c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f22105d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f22106e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f22107f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f22108g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f22109h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f22110i;
    public final String j;

    public static final class a implements Comparator<o> {
        @Override // java.util.Comparator
        public final int compare(o oVar, o oVar2) {
            return oVar2.f22104c - oVar.f22104c;
        }
    }

    public o(String str, String str2, int i10, int i11, float f10, int i12, int i13, int i14, String str3, String str4) {
        str.getClass();
        this.f22102a = str;
        this.f22103b = str2;
        this.f22105d = i10;
        this.f22106e = i11;
        this.f22107f = f10;
        this.f22108g = i12;
        this.f22109h = i13;
        this.f22104c = i14;
        this.j = str3;
        this.f22110i = str4;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || o.class != obj.getClass()) {
            return false;
        }
        return ((o) obj).f22102a.equals(this.f22102a);
    }

    public final int hashCode() {
        return this.f22102a.hashCode();
    }
}
