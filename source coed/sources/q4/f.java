package q4;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class f extends i {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<s> f31203c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<s> f31204d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List<s> f31205e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f31206f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f31207g;

    public f(String str, ArrayList arrayList, List list, List list2, String str2, String str3) {
        super(str, 0);
        this.f31203c = DesugarCollections.unmodifiableList(arrayList);
        this.f31204d = DesugarCollections.unmodifiableList(list);
        this.f31205e = DesugarCollections.unmodifiableList(list2);
        this.f31206f = str2;
        this.f31207g = str3;
    }
}
