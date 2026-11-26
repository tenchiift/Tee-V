package org.codehaus.stax2.ri;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public class SingletonIterator implements Iterator {
    private boolean _done = false;
    private final T _value;

    @Deprecated
    public SingletonIterator(T t10) {
        this._value = t10;
    }

    public static <T> SingletonIterator<T> create(T t10) {
        return new SingletonIterator(t10);
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return !this._done;
    }

    @Override // java.util.Iterator
    public T next() {
        if (this._done) {
            throw new NoSuchElementException();
        }
        this._done = true;
        return this._value;
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException("Can not remove item from SingletonIterator.");
    }
}
