package g4;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23111a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<h> f23112b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<b> f23113c;

    public a(int i10, ArrayList arrayList, ArrayList arrayList2) {
        this.f23111a = i10;
        this.f23112b = DesugarCollections.unmodifiableList(arrayList);
        if (arrayList2 == null) {
            this.f23113c = Collections.EMPTY_LIST;
        } else {
            this.f23113c = DesugarCollections.unmodifiableList(arrayList2);
        }
    }
}
