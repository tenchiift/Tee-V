package xc;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements Iterator, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CharSequence f36825a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f36826b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f36827c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f36828d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f36829e;

    public c(CharSequence charSequence) {
        this.f36825a = charSequence;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i10;
        int i11;
        int i12 = this.f36826b;
        if (i12 != 0) {
            return i12 == 1;
        }
        if (this.f36829e < 0) {
            this.f36826b = 2;
            return false;
        }
        CharSequence charSequence = this.f36825a;
        int length = charSequence.length();
        int length2 = charSequence.length();
        for (int i13 = this.f36827c; i13 < length2; i13++) {
            char cCharAt = charSequence.charAt(i13);
            if (cCharAt == '\n' || cCharAt == '\r') {
                i10 = (cCharAt == '\r' && (i11 = i13 + 1) < charSequence.length() && charSequence.charAt(i11) == '\n') ? 2 : 1;
                length = i13;
                this.f36826b = 1;
                this.f36829e = i10;
                this.f36828d = length;
                return true;
            }
        }
        i10 = -1;
        this.f36826b = 1;
        this.f36829e = i10;
        this.f36828d = length;
        return true;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        this.f36826b = 0;
        int i10 = this.f36828d;
        int i11 = this.f36827c;
        this.f36827c = this.f36829e + i10;
        return this.f36825a.subSequence(i11, i10).toString();
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
