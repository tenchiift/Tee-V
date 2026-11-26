package fe;

import j$.util.DesugarCollections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ee.c f22817a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Set<d> f22818b;

    public c(ee.c cVar, HashSet hashSet, HashSet hashSet2) {
        this.f22817a = cVar;
        DesugarCollections.unmodifiableSet(hashSet);
        this.f22818b = DesugarCollections.unmodifiableSet(hashSet2);
    }
}
