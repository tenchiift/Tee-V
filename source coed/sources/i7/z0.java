package i7;

import android.content.Context;
import android.os.Bundle;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public final class z0 extends r7.a.AbstractC0328a {
    @Override // r7.a.AbstractC0328a
    public final r7.a.e b(Context context, Looper looper, t7.b bVar, Object obj, r7.d.a aVar, r7.d.b bVar2) {
        Bundle bundle = new Bundle();
        ((c.a) obj).getClass();
        bundle.putInt("configuration", 0);
        com.google.android.gms.internal.cast.f0 f0Var = new com.google.android.gms.internal.cast.f0(context, looper, 83, bVar, aVar, bVar2);
        com.google.android.gms.internal.cast.f0.A.a("instance created", new Object[0]);
        return f0Var;
    }
}
