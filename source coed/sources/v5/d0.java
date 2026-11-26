package v5;

import c5.c1;
import com.applovin.impl.v8;
import d7.g0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface d0 {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f35078a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f35079b;

        public a(String str, byte[] bArr) {
            this.f35078a = str;
            this.f35079b = bArr;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f35080a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final List<a> f35081b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final byte[] f35082c;

        public b(int i10, String str, ArrayList arrayList, byte[] bArr) {
            this.f35080a = str;
            this.f35081b = arrayList == null ? Collections.EMPTY_LIST : DesugarCollections.unmodifiableList(arrayList);
            this.f35082c = bArr;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f35083a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f35084b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f35085c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f35086d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f35087e;

        public c(int i10, int i11) {
            this(Integer.MIN_VALUE, i10, i11);
        }

        public c(int i10, int i11, int i12) {
            this.f35083a = i10 != Integer.MIN_VALUE ? v8.c(i10, "/") : "";
            this.f35084b = i11;
            this.f35085c = i12;
            this.f35086d = Integer.MIN_VALUE;
            this.f35087e = "";
        }

        public final void a() {
            int i10 = this.f35086d;
            this.f35086d = i10 == Integer.MIN_VALUE ? this.f35084b : i10 + this.f35085c;
            this.f35087e = this.f35083a + this.f35086d;
        }

        public final void b() {
            if (this.f35086d == Integer.MIN_VALUE) {
                throw new IllegalStateException("generateNewId() must be called before retrieving ids.");
            }
        }
    }

    void a(g0 g0Var, l5.j jVar, c cVar);

    void b();

    void c(int i10, d7.x xVar) throws c1;
}
