package com.google.android.exoplayer2.ui;

import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements Comparator {
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        f.b bVar = (f.b) obj;
        f.b bVar2 = (f.b) obj2;
        int iCompare = Integer.compare(bVar2.f10229a, bVar.f10229a);
        if (iCompare != 0) {
            return iCompare;
        }
        int iCompareTo = bVar2.f10231c.compareTo(bVar.f10231c);
        return iCompareTo != 0 ? iCompareTo : bVar2.f10232d.compareTo(bVar.f10232d);
    }
}
