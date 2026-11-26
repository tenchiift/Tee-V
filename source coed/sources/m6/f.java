package m6;

import j$.util.DesugarCollections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class f implements e6.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f28217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<String> f28218b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f28219c;

    public f(String str, List<String> list, boolean z10) {
        this.f28217a = str;
        this.f28218b = DesugarCollections.unmodifiableList(list);
        this.f28219c = z10;
    }
}
