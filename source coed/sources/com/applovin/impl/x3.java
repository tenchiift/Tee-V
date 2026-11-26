package com.applovin.impl;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class x3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final List f8871a = DesugarCollections.synchronizedList(new ArrayList());

    public interface a {
        void a(a3 a3Var);
    }

    public void a(a3 a3Var) {
        ArrayList arrayList = new ArrayList(this.f8871a);
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            ((a) obj).a(a3Var);
        }
    }

    public void a(a aVar) {
        this.f8871a.add(aVar);
    }

    public void b(a aVar) {
        this.f8871a.remove(aVar);
    }
}
