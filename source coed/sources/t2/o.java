package t2;

import androidx.work.impl.WorkDatabase_Impl;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WorkDatabase_Impl f34062a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f34063b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m f34064c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f34065d;

    public o(WorkDatabase_Impl workDatabase_Impl) {
        this.f34062a = workDatabase_Impl;
        this.f34063b = new l(workDatabase_Impl);
        this.f34064c = new m(workDatabase_Impl);
        this.f34065d = new n(workDatabase_Impl);
    }
}
