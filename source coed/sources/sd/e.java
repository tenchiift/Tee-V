package sd;

import java.util.Iterator;
import org.w3c.dom.Element;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements Iterable, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Node f32668a;

    public e(Node node) {
        this.f32668a = node;
    }

    @Override // java.lang.Iterable
    public final Iterator<Element> iterator() {
        a aVar = new a();
        aVar.f32665a = this.f32668a;
        return aVar;
    }
}
