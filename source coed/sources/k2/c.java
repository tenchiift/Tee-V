package k2;

import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final c f26149i;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f26151b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f26152c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f26153d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f26154e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public l f26150a = l.f26175a;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f26155f = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f26156g = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d f26157h = new d();

    static {
        d dVar = new d();
        c cVar = new c();
        l lVar = l.f26175a;
        cVar.f26150a = lVar;
        cVar.f26155f = -1L;
        cVar.f26156g = -1L;
        cVar.f26157h = new d();
        cVar.f26151b = false;
        int i10 = Build.VERSION.SDK_INT;
        cVar.f26152c = false;
        cVar.f26150a = lVar;
        cVar.f26153d = false;
        cVar.f26154e = false;
        if (i10 >= 24) {
            cVar.f26157h = dVar;
            cVar.f26155f = -1L;
            cVar.f26156g = -1L;
        }
        f26149i = cVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || c.class != obj.getClass()) {
            return false;
        }
        c cVar = (c) obj;
        if (this.f26151b == cVar.f26151b && this.f26152c == cVar.f26152c && this.f26153d == cVar.f26153d && this.f26154e == cVar.f26154e && this.f26155f == cVar.f26155f && this.f26156g == cVar.f26156g && this.f26150a == cVar.f26150a) {
            return this.f26157h.equals(cVar.f26157h);
        }
        return false;
    }

    public final int hashCode() {
        int iHashCode = ((((((((this.f26150a.hashCode() * 31) + (this.f26151b ? 1 : 0)) * 31) + (this.f26152c ? 1 : 0)) * 31) + (this.f26153d ? 1 : 0)) * 31) + (this.f26154e ? 1 : 0)) * 31;
        long j = this.f26155f;
        int i10 = (iHashCode + ((int) (j ^ (j >>> 32)))) * 31;
        long j10 = this.f26156g;
        return this.f26157h.f26158a.hashCode() + ((i10 + ((int) (j10 ^ (j10 >>> 32)))) * 31);
    }
}
