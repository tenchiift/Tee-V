package g4;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d implements b5.h.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f23119a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f23120b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f23121c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f23122d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f23123e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final k f23124f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f23125g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List<f> f23126h;

    public d(long j, long j10, boolean z10, long j11, long j12, k kVar, String str, ArrayList arrayList) {
        this.f23119a = j;
        this.f23120b = j10;
        this.f23121c = z10;
        this.f23122d = j11;
        this.f23123e = j12;
        this.f23124f = kVar;
        this.f23125g = str;
        this.f23126h = arrayList;
    }

    @Override // b5.h.c
    public final String a() {
        return this.f23125g;
    }

    public final f b(int i10) {
        return this.f23126h.get(i10);
    }
}
