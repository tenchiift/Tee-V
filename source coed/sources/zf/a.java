package zf;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37636a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f37637b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f37638c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Map<String, String> f37639d;

    public /* synthetic */ a(String str, String str2, int i10, Map map) {
        this((i10 & 1) != 0 ? null : str, str2, map, false);
    }

    public a(String str, String str2, Map map, boolean z10) {
        this.f37636a = str;
        this.f37637b = str2;
        this.f37638c = z10;
        this.f37639d = map;
    }
}
