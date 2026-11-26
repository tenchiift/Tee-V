package com.applovin.mediation;

import com.applovin.impl.sdk.p;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MaxSegment {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f9248a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final List f9249b;

    public MaxSegment(int i10, List<Integer> list) {
        this.f9248a = i10;
        this.f9249b = list;
        a(i10);
        Iterator<Integer> it = list.iterator();
        while (it.hasNext()) {
            a(it.next().intValue());
        }
    }

    private void a(int i10) {
        if (i10 >= 0) {
            return;
        }
        p.h("MaxSegment", "Please ensure that the segment value entered is a non-negative number in the range of [0, 2147483647]: " + i10);
    }

    public int getKey() {
        return this.f9248a;
    }

    public List<Integer> getValues() {
        return this.f9249b;
    }

    public String toString() {
        return "MaxSegment{key=" + this.f9248a + ", values=" + this.f9249b + '}';
    }
}
