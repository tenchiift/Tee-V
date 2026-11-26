package t7;

import android.accounts.Account;
import android.content.Context;
import android.os.Looper;
import com.google.android.gms.common.api.Scope;
import java.util.Collections;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends a implements r7.a.e {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final Set<Scope> f34331y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final Account f34332z;

    /* JADX WARN: Illegal instructions before constructor call */
    public c(Context context, Looper looper, int i10, b bVar, com.google.android.gms.common.api.internal.d dVar, com.google.android.gms.common.api.internal.i iVar) {
        synchronized (d.f34333a) {
            try {
                if (d.f34334b == null) {
                    d.f34334b = new q0(context.getApplicationContext(), context.getMainLooper());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        q0 q0Var = d.f34334b;
        Object obj = q7.c.f31438c;
        g.f(dVar);
        g.f(iVar);
        super(context, looper, q0Var, i10, new p(dVar), new q(iVar), bVar.f34321e);
        this.f34332z = bVar.f34317a;
        Set<Scope> set = bVar.f34319c;
        Iterator<Scope> it = set.iterator();
        while (it.hasNext()) {
            if (!set.contains(it.next())) {
                throw new IllegalStateException("Expanding scopes is not permitted, use implied scopes instead");
            }
        }
        this.f34331y = set;
    }

    @Override // r7.a.e
    public final Set<Scope> i() {
        return f() ? this.f34331y : Collections.EMPTY_SET;
    }

    @Override // t7.a
    public final Account r() {
        return this.f34332z;
    }
}
