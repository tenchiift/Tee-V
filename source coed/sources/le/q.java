package le;

import j$.util.DesugarCollections;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class q extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<ie.b> f27834c;

    public q() {
        this(Collections.EMPTY_LIST);
    }

    public q(List<ie.b> list) {
        this.f27834c = DesugarCollections.unmodifiableList(list);
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        for (ie.b bVar : this.f27834c) {
            dataOutputStream.writeShort(bVar.f24569a);
            dataOutputStream.writeShort(bVar.f24570b);
            dataOutputStream.write(bVar.f24571c);
        }
    }
}
