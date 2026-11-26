package c5;

import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e1 {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final g6.q.a f4966t = new g6.q.a(new Object());

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final q1 f4967a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g6.q.a f4968b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f4969c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f4970d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f4971e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final m f4972f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f4973g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TrackGroupArray f4974h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b7.i f4975i;
    public final List<Metadata> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final g6.q.a f4976k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f4977l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f4978m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final f1 f4979n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f4980o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f4981p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public volatile long f4982q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public volatile long f4983r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public volatile long f4984s;

    public e1(q1 q1Var, g6.q.a aVar, long j, long j10, int i10, m mVar, boolean z10, TrackGroupArray trackGroupArray, b7.i iVar, List<Metadata> list, g6.q.a aVar2, boolean z11, int i11, f1 f1Var, long j11, long j12, long j13, boolean z12, boolean z13) {
        this.f4967a = q1Var;
        this.f4968b = aVar;
        this.f4969c = j;
        this.f4970d = j10;
        this.f4971e = i10;
        this.f4972f = mVar;
        this.f4973g = z10;
        this.f4974h = trackGroupArray;
        this.f4975i = iVar;
        this.j = list;
        this.f4976k = aVar2;
        this.f4977l = z11;
        this.f4978m = i11;
        this.f4979n = f1Var;
        this.f4982q = j11;
        this.f4983r = j12;
        this.f4984s = j13;
        this.f4980o = z12;
        this.f4981p = z13;
    }

    public static e1 i(b7.i iVar) {
        q1.a aVar = q1.f5213a;
        TrackGroupArray trackGroupArray = TrackGroupArray.f9691d;
        q9.r.b bVar = q9.r.f31581b;
        q9.l0 l0Var = q9.l0.f31543e;
        f1 f1Var = f1.f4992d;
        g6.q.a aVar2 = f4966t;
        return new e1(aVar, aVar2, -9223372036854775807L, 0L, 1, null, false, trackGroupArray, iVar, l0Var, aVar2, false, 0, f1Var, 0L, 0L, 0L, false, false);
    }

    public final e1 a(g6.q.a aVar) {
        return new e1(this.f4967a, this.f4968b, this.f4969c, this.f4970d, this.f4971e, this.f4972f, this.f4973g, this.f4974h, this.f4975i, this.j, aVar, this.f4977l, this.f4978m, this.f4979n, this.f4982q, this.f4983r, this.f4984s, this.f4980o, this.f4981p);
    }

    public final e1 b(g6.q.a aVar, long j, long j10, long j11, long j12, TrackGroupArray trackGroupArray, b7.i iVar, List<Metadata> list) {
        return new e1(this.f4967a, aVar, j10, j11, this.f4971e, this.f4972f, this.f4973g, trackGroupArray, iVar, list, this.f4976k, this.f4977l, this.f4978m, this.f4979n, this.f4982q, j12, j, this.f4980o, this.f4981p);
    }

    public final e1 c(boolean z10) {
        return new e1(this.f4967a, this.f4968b, this.f4969c, this.f4970d, this.f4971e, this.f4972f, this.f4973g, this.f4974h, this.f4975i, this.j, this.f4976k, this.f4977l, this.f4978m, this.f4979n, this.f4982q, this.f4983r, this.f4984s, z10, this.f4981p);
    }

    public final e1 d(int i10, boolean z10) {
        return new e1(this.f4967a, this.f4968b, this.f4969c, this.f4970d, this.f4971e, this.f4972f, this.f4973g, this.f4974h, this.f4975i, this.j, this.f4976k, z10, i10, this.f4979n, this.f4982q, this.f4983r, this.f4984s, this.f4980o, this.f4981p);
    }

    public final e1 e(m mVar) {
        return new e1(this.f4967a, this.f4968b, this.f4969c, this.f4970d, this.f4971e, mVar, this.f4973g, this.f4974h, this.f4975i, this.j, this.f4976k, this.f4977l, this.f4978m, this.f4979n, this.f4982q, this.f4983r, this.f4984s, this.f4980o, this.f4981p);
    }

    public final e1 f(f1 f1Var) {
        return new e1(this.f4967a, this.f4968b, this.f4969c, this.f4970d, this.f4971e, this.f4972f, this.f4973g, this.f4974h, this.f4975i, this.j, this.f4976k, this.f4977l, this.f4978m, f1Var, this.f4982q, this.f4983r, this.f4984s, this.f4980o, this.f4981p);
    }

    public final e1 g(int i10) {
        return new e1(this.f4967a, this.f4968b, this.f4969c, this.f4970d, i10, this.f4972f, this.f4973g, this.f4974h, this.f4975i, this.j, this.f4976k, this.f4977l, this.f4978m, this.f4979n, this.f4982q, this.f4983r, this.f4984s, this.f4980o, this.f4981p);
    }

    public final e1 h(q1 q1Var) {
        return new e1(q1Var, this.f4968b, this.f4969c, this.f4970d, this.f4971e, this.f4972f, this.f4973g, this.f4974h, this.f4975i, this.j, this.f4976k, this.f4977l, this.f4978m, this.f4979n, this.f4982q, this.f4983r, this.f4984s, this.f4980o, this.f4981p);
    }
}
