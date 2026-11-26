package i7;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f24448a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f24449b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f24450c = new HashMap();

    public final void a(int i10, String str, String str2) {
        this.f24448a.put(str, str2);
        this.f24449b.put(str2, str);
        this.f24450c.put(str, Integer.valueOf(i10));
    }
}
