package androidx.work;

import android.content.Context;
import java.util.Collections;
import java.util.List;
import k2.k;
import l2.j;

/* JADX INFO: loaded from: classes.dex */
public final class WorkManagerInitializer implements b2.b {
    static {
        k.e("WrkMgrInitializer");
    }

    @Override // b2.b
    public final Object create(Context context) {
        k.c().a(new Throwable[0]);
        j.d(context, new a(new a.C0043a()));
        return j.c(context);
    }

    @Override // b2.b
    public final List<Class<? extends b2.b<?>>> dependencies() {
        return Collections.EMPTY_LIST;
    }
}
