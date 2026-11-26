package j$.util.concurrent;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends a implements Iterator {
    @Override // java.util.Iterator
    public final Object next() {
        l lVar = this.f24895b;
        if (lVar == null) {
            throw new NoSuchElementException();
        }
        Object obj = lVar.f24887b;
        Object obj2 = lVar.f24888c;
        this.j = lVar;
        a();
        return new k(obj, obj2, this.f24877i);
    }
}
