package com.google.android.exoplayer2.ui;

import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements Comparator {
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        f.b bVar = (f.b) obj;
        f.b bVar2 = (f.b) obj2;
        int iCompare = Integer.compare(bVar2.f10230b, bVar.f10230b);
        if (iCompare != 0) {
            return iCompare;
        }
        int iCompareTo = bVar.f10231c.compareTo(bVar2.f10231c);
        return iCompareTo != 0 ? iCompareTo : bVar.f10232d.compareTo(bVar2.f10232d);
    }
}
