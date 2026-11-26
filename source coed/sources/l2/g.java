package l2;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class g implements z1.b.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Context f27091a;

    public g(Context context) {
        this.f27091a = context;
    }

    @Override // z1.b.c
    public final z1.b a(z1.b.C0402b c0402b) {
        String str = c0402b.f37263b;
        z1.b.a aVar = c0402b.f37264c;
        if (aVar == null) {
            throw new IllegalArgumentException("Must set a callback to create the configuration.");
        }
        Context context = this.f27091a;
        if (context == null) {
            throw new IllegalArgumentException("Must set a non-null context to create the configuration.");
        }
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("Must set a non-null database name to a configuration that uses the no backup directory.");
        }
        z1.b.C0402b c0402b2 = new z1.b.C0402b(context, str, aVar, true);
        return new a2.b(c0402b2.f37262a, c0402b2.f37263b, c0402b2.f37264c, c0402b2.f37265d);
    }
}
