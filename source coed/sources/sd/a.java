package sd;

import java.util.Iterator;
import java.util.NoSuchElementException;
import org.w3c.dom.Element;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Node f32665a;

    @Override // java.util.Iterator
    public final boolean hasNext() {
        for (Node nextSibling = this.f32665a; nextSibling != null; nextSibling = nextSibling.getNextSibling()) {
            if (nextSibling instanceof Element) {
                this.f32665a = nextSibling;
                break;
            }
        }
        return this.f32665a instanceof Element;
    }

    @Override // java.util.Iterator
    public final Object next() {
        for (Node nextSibling = this.f32665a; nextSibling != null; nextSibling = nextSibling.getNextSibling()) {
            if (nextSibling instanceof Element) {
                this.f32665a = nextSibling;
                break;
            }
        }
        Node node = this.f32665a;
        if (!(node instanceof Element)) {
            node = null;
        }
        Element element = (Element) node;
        if (element == null) {
            throw new NoSuchElementException();
        }
        this.f32665a = element.getNextSibling();
        return element;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
