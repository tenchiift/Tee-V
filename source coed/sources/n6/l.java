package n6;

import android.net.Uri;
import d7.j0;
import java.util.HashMap;
import q9.l0;
import q9.r;
import q9.t;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t<String, String> f28882a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l0 f28883b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f28884c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f28885d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f28886e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f28887f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Uri f28888g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f28889h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f28890i;
    public final String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f28891k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f28892l;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final HashMap<String, String> f28893a = new HashMap<>();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final r.a<n6.a> f28894b = new r.a<>();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f28895c = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f28896d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f28897e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f28898f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public Uri f28899g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f28900h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f28901i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f28902k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public String f28903l;

        public final l a() {
            if (this.f28896d == null || this.f28897e == null || this.f28898f == null) {
                throw new IllegalStateException("One of more mandatory SDP fields are not set.");
            }
            return new l(this);
        }
    }

    public l(a aVar) {
        this.f28882a = t.a(aVar.f28893a);
        this.f28883b = aVar.f28894b.c();
        String str = aVar.f28896d;
        int i10 = j0.f21513a;
        this.f28884c = str;
        this.f28885d = aVar.f28897e;
        this.f28886e = aVar.f28898f;
        this.f28888g = aVar.f28899g;
        this.f28889h = aVar.f28900h;
        this.f28887f = aVar.f28895c;
        this.f28890i = aVar.f28901i;
        this.j = aVar.f28902k;
        this.f28891k = aVar.f28903l;
        this.f28892l = aVar.j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || l.class != obj.getClass()) {
            return false;
        }
        l lVar = (l) obj;
        return this.f28887f == lVar.f28887f && this.f28882a.equals(lVar.f28882a) && this.f28883b.equals(lVar.f28883b) && this.f28885d.equals(lVar.f28885d) && this.f28884c.equals(lVar.f28884c) && this.f28886e.equals(lVar.f28886e) && j0.a(this.f28892l, lVar.f28892l) && j0.a(this.f28888g, lVar.f28888g) && j0.a(this.j, lVar.j) && j0.a(this.f28891k, lVar.f28891k) && j0.a(this.f28889h, lVar.f28889h) && j0.a(this.f28890i, lVar.f28890i);
    }

    public final int hashCode() {
        int iA = (a0.a.a(a0.a.a(a0.a.a((this.f28883b.hashCode() + ((this.f28882a.hashCode() + 217) * 31)) * 31, 31, this.f28885d), 31, this.f28884c), 31, this.f28886e) + this.f28887f) * 31;
        String str = this.f28892l;
        int iHashCode = (iA + (str == null ? 0 : str.hashCode())) * 31;
        Uri uri = this.f28888g;
        int iHashCode2 = (iHashCode + (uri == null ? 0 : uri.hashCode())) * 31;
        String str2 = this.j;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.f28891k;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.f28889h;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.f28890i;
        return iHashCode5 + (str5 != null ? str5.hashCode() : 0);
    }
}
