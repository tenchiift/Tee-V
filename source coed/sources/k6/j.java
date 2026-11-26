package k6;

import android.net.Uri;
import com.google.android.exoplayer2.Format;
import d7.j0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public abstract class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Format f26288a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r<k6.b> f26289b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f26290c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<e> f26291d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f26292e;

    public static class a extends j implements j6.c {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final k.a f26293f;

        public a(Format format, r rVar, k.a aVar, ArrayList arrayList) {
            super(format, rVar, aVar, arrayList);
            this.f26293f = aVar;
        }

        @Override // j6.c
        public final long a(long j) {
            return this.f26293f.g(j);
        }

        @Override // j6.c
        /* JADX INFO: renamed from: b */
        public final long mo250b(long j, long j10) {
            return this.f26293f.f(j, j10);
        }

        @Override // j6.c
        public final boolean c() {
            return this.f26293f.i();
        }

        @Override // j6.c
        /* JADX INFO: renamed from: d */
        public final long mo251d() {
            return this.f26293f.f26299d;
        }

        @Override // j6.c
        public final long e(long j, long j10) {
            return this.f26293f.e(j, j10);
        }

        @Override // j6.c
        public final long f(long j, long j10) {
            return this.f26293f.c(j, j10);
        }

        @Override // k6.j
        public final String g() {
            return null;
        }

        @Override // k6.j
        public final j6.c h() {
            return this;
        }

        @Override // j6.c
        public final long i(long j, long j10) {
            k.a aVar = this.f26293f;
            if (aVar.f26301f != null) {
                return -9223372036854775807L;
            }
            long jB = aVar.b(j, j10) + aVar.c(j, j10);
            return (aVar.e(jB, j) + aVar.g(jB)) - aVar.f26304i;
        }

        @Override // j6.c
        public final i j(long j) {
            return this.f26293f.h(this, j);
        }

        @Override // j6.c
        public final long k(long j) {
            return this.f26293f.d(j);
        }

        @Override // k6.j
        public final i l() {
            return null;
        }

        @Override // j6.c
        public final long n(long j, long j10) {
            return this.f26293f.b(j, j10);
        }
    }

    public static class b extends j {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final i f26294f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final g4.c f26295g;

        /* JADX WARN: Multi-variable type inference failed */
        public b(Format format, r rVar, k.e eVar, ArrayList arrayList) {
            super(format, rVar, eVar, arrayList);
            Uri.parse(((k6.b) rVar.get(0)).f26241a);
            long j = eVar.f26310e;
            i iVar = j <= 0 ? null : new i(null, eVar.f26309d, j);
            this.f26294f = iVar;
            this.f26295g = iVar == null ? new g4.c(new i(null, 0L, -1L), 1) : null;
        }

        @Override // k6.j
        public final String g() {
            return null;
        }

        @Override // k6.j
        public final j6.c h() {
            return this.f26295g;
        }

        @Override // k6.j
        public final i l() {
            return this.f26294f;
        }
    }

    public j() {
        throw null;
    }

    public j(Format format, List list, k kVar, List list2) {
        d7.a.b(!list.isEmpty());
        this.f26288a = format;
        this.f26289b = r.H(list);
        this.f26291d = list2 == null ? Collections.EMPTY_LIST : DesugarCollections.unmodifiableList(list2);
        this.f26292e = kVar.a(this);
        this.f26290c = j0.K(kVar.f26298c, 1000000L, kVar.f26297b);
    }

    public abstract String g();

    public abstract j6.c h();

    public abstract i l();
}
