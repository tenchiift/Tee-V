package cg;

import java.io.IOException;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class t extends r {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<fg.c> f5908b;

    /* JADX WARN: Multi-variable type inference failed */
    public t(List<? extends fg.c> list) {
        super(r.a.f5900d);
        this.f5908b = list;
    }

    @Override // cg.r
    public final void a(oe.a aVar) throws IOException {
        aVar.k((byte) 6);
        List<fg.c> list = this.f5908b;
        aVar.h(list.size());
        StringBuilder sb2 = new StringBuilder();
        Iterator<fg.c> it = list.iterator();
        while (it.hasNext()) {
            fg.d.b(aVar, it.next(), sb2);
        }
    }
}
