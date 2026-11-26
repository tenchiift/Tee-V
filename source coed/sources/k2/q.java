package k2;

import android.text.TextUtils;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class q {
    public final void a(r rVar) {
        List listSingletonList = Collections.singletonList(rVar);
        l2.j jVar = (l2.j) this;
        if (listSingletonList.isEmpty()) {
            throw new IllegalArgumentException("enqueue needs at least one WorkRequest.");
        }
        l2.f fVar = new l2.f(jVar, listSingletonList);
        if (fVar.f27090f) {
            k.c().f(l2.f.f27084g, a0.a.b("Already enqueued work ids (", TextUtils.join(", ", fVar.f27088d), ")"), new Throwable[0]);
        } else {
            jVar.f27099d.a(new u2.d(fVar));
        }
    }
}
