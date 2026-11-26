package ze;

import dc.b0;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class a implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map<String, String> f37589a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f37590b = -1;

    /* JADX INFO: renamed from: ze.a$a, reason: collision with other inner class name */
    public static final class C0406a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final LinkedHashMap f37591a = new LinkedHashMap();

        public final a a() {
            return new a(this);
        }
    }

    public a(C0406a c0406a) {
        this.f37589a = b0.o(c0406a.f37591a);
    }

    @Override // ze.l
    public final jb.a a() {
        return b.f37592a;
    }
}
