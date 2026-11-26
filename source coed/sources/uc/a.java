package uc;

import ah.s0;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public class a implements Iterable, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final char f34749a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final char f34750b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f34751c = 1;

    public a(char c10, char c11) {
        this.f34749a = c10;
        this.f34750b = (char) s0.a(c10, c11, 1);
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return new b(this.f34749a, this.f34750b, this.f34751c);
    }
}
