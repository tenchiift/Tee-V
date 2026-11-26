package com.google.android.gms.internal.cast;

import j$.util.DesugarCollections;
import java.util.AbstractList;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class s6 extends o5 implements RandomAccess, t6 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f11170b;

    static {
        new s6(10).f11096a = false;
    }

    public s6(int i10) {
        this.f11170b = new ArrayList(i10);
    }

    public s6(ArrayList<Object> arrayList) {
        this.f11170b = arrayList;
    }

    @Override // java.util.AbstractList, java.util.List
    public final /* bridge */ /* synthetic */ void add(int i10, Object obj) {
        a();
        this.f11170b.add(i10, (String) obj);
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.List
    public final boolean addAll(int i10, Collection<? extends String> collection) {
        a();
        if (collection instanceof t6) {
            collection = ((t6) collection).q();
        }
        boolean zAddAll = this.f11170b.addAll(i10, collection);
        ((AbstractList) this).modCount++;
        return zAddAll;
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends String> collection) {
        return addAll(this.f11170b.size(), collection);
    }

    @Override // java.util.AbstractList, java.util.List
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final String get(int i10) {
        ArrayList arrayList = this.f11170b;
        Object obj = arrayList.get(i10);
        if (obj instanceof String) {
            return (String) obj;
        }
        if (obj instanceof u5) {
            u5 u5Var = (u5) obj;
            String strY = u5Var.u() == 0 ? "" : u5Var.y(p6.f11107a);
            if (u5Var.A()) {
                arrayList.set(i10, strY);
            }
            return strY;
        }
        byte[] bArr = (byte[]) obj;
        String str = new String(bArr, p6.f11107a);
        c1 c1Var = r8.f11154a;
        int length = bArr.length;
        c1Var.getClass();
        if (c1.a(length, bArr)) {
            arrayList.set(i10, str);
        }
        return str;
    }

    @Override // com.google.android.gms.internal.cast.o6
    public final o6 c(int i10) {
        ArrayList arrayList = this.f11170b;
        if (i10 < arrayList.size()) {
            throw new IllegalArgumentException();
        }
        ArrayList arrayList2 = new ArrayList(i10);
        arrayList2.addAll(arrayList);
        return new s6((ArrayList<Object>) arrayList2);
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final void clear() {
        a();
        this.f11170b.clear();
        ((AbstractList) this).modCount++;
    }

    @Override // com.google.android.gms.internal.cast.t6
    public final t6 p() {
        return this.f11096a ? new k8(this) : this;
    }

    @Override // com.google.android.gms.internal.cast.t6
    public final List<?> q() {
        return DesugarCollections.unmodifiableList(this.f11170b);
    }

    @Override // com.google.android.gms.internal.cast.t6
    public final Object r(int i10) {
        return this.f11170b.get(i10);
    }

    @Override // com.google.android.gms.internal.cast.o5, java.util.AbstractList, java.util.List
    public final Object remove(int i10) {
        a();
        Object objRemove = this.f11170b.remove(i10);
        ((AbstractList) this).modCount++;
        if (objRemove instanceof String) {
            return (String) objRemove;
        }
        if (!(objRemove instanceof u5)) {
            return new String((byte[]) objRemove, p6.f11107a);
        }
        u5 u5Var = (u5) objRemove;
        return u5Var.u() == 0 ? "" : u5Var.y(p6.f11107a);
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object set(int i10, Object obj) {
        a();
        Object obj2 = this.f11170b.set(i10, (String) obj);
        if (obj2 instanceof String) {
            return (String) obj2;
        }
        if (!(obj2 instanceof u5)) {
            return new String((byte[]) obj2, p6.f11107a);
        }
        u5 u5Var = (u5) obj2;
        return u5Var.u() == 0 ? "" : u5Var.y(p6.f11107a);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f11170b.size();
    }
}
