package xc;

import java.util.Iterator;
import java.util.NoSuchElementException;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements wc.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CharSequence f36816a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f36817b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final p<CharSequence, Integer, cc.j<Integer, Integer>> f36818c;

    public static final class a implements Iterator<uc.f>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f36819a = -1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f36820b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f36821c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public uc.f f36822d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f36823e;

        public a() {
            int iQ = uc.j.q(0, 0, b.this.f36816a.length());
            this.f36820b = iQ;
            this.f36821c = iQ;
        }

        /* JADX WARN: Code duplicated, block: B:10:0x001a  */
        /* JADX WARN: Code duplicated, block: B:12:0x0022 A[ADDED_TO_REGION, REMOVE] */
        /* JADX WARN: Code duplicated, block: B:18:0x0075  */
        /* JADX WARN: Multi-variable type inference failed */
        public final void a() {
            cc.j jVar;
            int i10 = this.f36821c;
            if (i10 < 0) {
                this.f36819a = 0;
                this.f36822d = null;
                return;
            }
            b bVar = b.this;
            int i11 = bVar.f36817b;
            if (i11 > 0) {
                int i12 = this.f36823e + 1;
                this.f36823e = i12;
                if (i12 >= i11) {
                    this.f36822d = new uc.f(this.f36820b, n.D(bVar.f36816a), 1);
                    this.f36821c = -1;
                } else if (i10 > bVar.f36816a.length() && (jVar = (cc.j) bVar.f36818c.invoke(bVar.f36816a, Integer.valueOf(this.f36821c))) != null) {
                    int iIntValue = ((Number) jVar.f5588a).intValue();
                    int iIntValue2 = ((Number) jVar.f5589b).intValue();
                    this.f36822d = uc.j.w(this.f36820b, iIntValue);
                    int i13 = iIntValue + iIntValue2;
                    this.f36820b = i13;
                    this.f36821c = i13 + (iIntValue2 == 0 ? 1 : 0);
                } else {
                    this.f36822d = new uc.f(this.f36820b, n.D(bVar.f36816a), 1);
                    this.f36821c = -1;
                }
            } else if (i10 > bVar.f36816a.length()) {
                this.f36822d = new uc.f(this.f36820b, n.D(bVar.f36816a), 1);
                this.f36821c = -1;
            } else {
                int iIntValue3 = ((Number) jVar.f5588a).intValue();
                int iIntValue4 = ((Number) jVar.f5589b).intValue();
                this.f36822d = uc.j.w(this.f36820b, iIntValue3);
                int i14 = iIntValue3 + iIntValue4;
                this.f36820b = i14;
                this.f36821c = i14 + (iIntValue4 == 0 ? 1 : 0);
            }
            this.f36819a = 1;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            if (this.f36819a == -1) {
                a();
            }
            return this.f36819a == 1;
        }

        @Override // java.util.Iterator
        public final uc.f next() {
            if (this.f36819a == -1) {
                a();
            }
            if (this.f36819a == 0) {
                throw new NoSuchElementException();
            }
            uc.f fVar = this.f36822d;
            this.f36822d = null;
            this.f36819a = -1;
            return fVar;
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public b(CharSequence charSequence, int i10, p pVar) {
        this.f36816a = charSequence;
        this.f36817b = i10;
        this.f36818c = pVar;
    }

    @Override // wc.h
    public final Iterator<uc.f> iterator() {
        return new a();
    }
}
