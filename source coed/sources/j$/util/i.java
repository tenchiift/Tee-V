package j$.util;

import java.util.ListIterator;
import java.util.RandomAccess;
import java.util.function.UnaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public class i extends h implements java.util.List, List {
    private static final long serialVersionUID = -7754090372962971524L;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final java.util.List f24965c;

    public i(java.util.List list) {
        super(list);
        this.f24965c = list;
    }

    public i(java.util.List list, Object obj) {
        super(list, obj);
        this.f24965c = list;
    }

    private Object readResolve() {
        java.util.List list = this.f24965c;
        return list instanceof RandomAccess ? new k(list) : this;
    }

    @Override // java.util.List
    public final void add(int i10, Object obj) {
        synchronized (this.f24960b) {
            this.f24965c.add(i10, obj);
        }
    }

    @Override // java.util.List
    public final boolean addAll(int i10, java.util.Collection collection) {
        boolean zAddAll;
        synchronized (this.f24960b) {
            zAddAll = this.f24965c.addAll(i10, collection);
        }
        return zAddAll;
    }

    @Override // java.util.Collection, java.util.List
    public final boolean equals(Object obj) {
        boolean zEquals;
        if (this == obj) {
            return true;
        }
        synchronized (this.f24960b) {
            zEquals = this.f24965c.equals(obj);
        }
        return zEquals;
    }

    @Override // java.util.List
    public final Object get(int i10) {
        Object obj;
        synchronized (this.f24960b) {
            obj = this.f24965c.get(i10);
        }
        return obj;
    }

    @Override // java.util.Collection, java.util.List
    public final int hashCode() {
        int iHashCode;
        synchronized (this.f24960b) {
            iHashCode = this.f24965c.hashCode();
        }
        return iHashCode;
    }

    @Override // java.util.List
    public final int indexOf(Object obj) {
        int iIndexOf;
        synchronized (this.f24960b) {
            iIndexOf = this.f24965c.indexOf(obj);
        }
        return iIndexOf;
    }

    @Override // java.util.List
    public final int lastIndexOf(Object obj) {
        int iLastIndexOf;
        synchronized (this.f24960b) {
            iLastIndexOf = this.f24965c.lastIndexOf(obj);
        }
        return iLastIndexOf;
    }

    @Override // java.util.List
    public final ListIterator listIterator() {
        return this.f24965c.listIterator();
    }

    @Override // java.util.List
    public final ListIterator listIterator(int i10) {
        return this.f24965c.listIterator(i10);
    }

    @Override // java.util.List
    public final Object remove(int i10) {
        Object objRemove;
        synchronized (this.f24960b) {
            objRemove = this.f24965c.remove(i10);
        }
        return objRemove;
    }

    @Override // java.util.List, j$.util.List
    public final void replaceAll(UnaryOperator unaryOperator) {
        synchronized (this.f24960b) {
            java.util.List list = this.f24965c;
            if (list instanceof List) {
                ((List) list).replaceAll(unaryOperator);
            } else {
                List.CC.$default$replaceAll(list, unaryOperator);
            }
        }
    }

    @Override // java.util.List
    public final Object set(int i10, Object obj) {
        Object obj2;
        synchronized (this.f24960b) {
            obj2 = this.f24965c.set(i10, obj);
        }
        return obj2;
    }

    @Override // java.util.List, j$.util.List
    public final void sort(java.util.Comparator comparator) {
        synchronized (this.f24960b) {
            e.r(this.f24965c, comparator);
        }
    }

    @Override // java.util.List
    public java.util.List subList(int i10, int i11) {
        i iVar;
        synchronized (this.f24960b) {
            iVar = new i(this.f24965c.subList(i10, i11), this.f24960b);
        }
        return iVar;
    }
}
