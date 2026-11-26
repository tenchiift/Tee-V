package com.google.android.gms.internal.cast;

import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class z7 implements Iterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11255a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f11256b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Iterator<Map.Entry> f11257c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ b8 f11258d;

    public final Iterator<Map.Entry> a() {
        if (this.f11257c == null) {
            this.f11257c = this.f11258d.f10924c.entrySet().iterator();
        }
        return this.f11257c;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i10 = this.f11255a + 1;
        b8 b8Var = this.f11258d;
        if (i10 >= b8Var.f10923b.size()) {
            return !b8Var.f10924c.isEmpty() && a().hasNext();
        }
        return true;
    }

    @Override // java.util.Iterator
    public final /* synthetic */ Object next() {
        this.f11256b = true;
        int i10 = this.f11255a + 1;
        this.f11255a = i10;
        b8 b8Var = this.f11258d;
        return i10 < b8Var.f10923b.size() ? b8Var.f10923b.get(this.f11255a) : a().next();
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (!this.f11256b) {
            throw new IllegalStateException("remove() was called before next()");
        }
        this.f11256b = false;
        int i10 = b8.f10921g;
        b8 b8Var = this.f11258d;
        b8Var.f();
        if (this.f11255a >= b8Var.f10923b.size()) {
            a().remove();
            return;
        }
        int i11 = this.f11255a;
        this.f11255a = i11 - 1;
        b8Var.d(i11);
    }
}
