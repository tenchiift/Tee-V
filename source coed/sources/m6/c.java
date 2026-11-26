package m6;

import c7.z;
import com.google.android.exoplayer2.offline.StreamKey;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f28158a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<StreamKey> f28159b;

    public c(a aVar, List list) {
        this.f28158a = aVar;
        this.f28159b = list;
    }

    @Override // m6.h
    public final z.a<f> a(d dVar, e eVar) {
        return new e6.c(this.f28158a.a(dVar, eVar), this.f28159b);
    }

    @Override // m6.h
    public final z.a<f> b() {
        return new e6.c(this.f28158a.b(), this.f28159b);
    }
}
