package g4;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f23129a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<a> f23130b;

    public f(long j, ArrayList arrayList) {
        this.f23129a = j;
        this.f23130b = DesugarCollections.unmodifiableList(arrayList);
    }
}
