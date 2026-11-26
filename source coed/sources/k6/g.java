package k6;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f26275a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f26276b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<a> f26277c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<f> f26278d;

    public g() {
        throw null;
    }

    public g(String str, long j, ArrayList arrayList, List list) {
        this.f26275a = str;
        this.f26276b = j;
        this.f26277c = DesugarCollections.unmodifiableList(arrayList);
        this.f26278d = DesugarCollections.unmodifiableList(list);
    }
}
