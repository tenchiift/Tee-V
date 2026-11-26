package a1;

import java.io.Serializable;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.datastore.core.DataMigrationInitializer$Companion", f = "DataMigrationInitializer.kt", l = {42, 57}, m = "runMigrations")
public final class f extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Serializable f167a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Iterator f168b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object f169c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f170d;

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f169c = obj;
        this.f170d |= Integer.MIN_VALUE;
        return h.a(null, null, this);
    }
}
