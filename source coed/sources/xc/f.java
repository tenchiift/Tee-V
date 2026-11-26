package xc;

import dc.r;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import lh.s;
import wc.t;

/* JADX INFO: loaded from: classes3.dex */
public final class f implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Matcher f36832a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CharSequence f36833b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f36834c;

    public static final class a extends dc.d<String> {
        public a() {
        }

        @Override // dc.b, java.util.Collection, java.util.List
        public final /* bridge */ boolean contains(Object obj) {
            if (obj instanceof String) {
                return super.contains((String) obj);
            }
            return false;
        }

        @Override // dc.d, java.util.List
        public final Object get(int i10) {
            String strGroup = f.this.f36832a.group(i10);
            return strGroup == null ? "" : strGroup;
        }

        @Override // dc.d, dc.b
        public final int getSize() {
            return f.this.f36832a.groupCount() + 1;
        }

        @Override // dc.d, java.util.List
        public final /* bridge */ int indexOf(Object obj) {
            if (obj instanceof String) {
                return super.indexOf((String) obj);
            }
            return -1;
        }

        @Override // dc.d, java.util.List
        public final /* bridge */ int lastIndexOf(Object obj) {
            if (obj instanceof String) {
                return super.lastIndexOf((String) obj);
            }
            return -1;
        }
    }

    public static final class b extends dc.b<d> {
        public b() {
        }

        @Override // dc.b, java.util.Collection, java.util.List
        public final /* bridge */ boolean contains(Object obj) {
            if (obj == null ? true : obj instanceof d) {
                return super.contains((d) obj);
            }
            return false;
        }

        @Override // dc.b
        public final int getSize() {
            return f.this.f36832a.groupCount() + 1;
        }

        @Override // dc.b, java.util.Collection
        public final boolean isEmpty() {
            return false;
        }

        @Override // dc.b, java.util.Collection, java.lang.Iterable
        public final Iterator<d> iterator() {
            return new t.a(new t(new r(new uc.f(0, size() - 1, 1)), new s(this, 3)));
        }
    }

    public f(Matcher matcher, CharSequence charSequence) {
        this.f36832a = matcher;
        this.f36833b = charSequence;
        new b();
    }

    @Override // xc.e
    public final List<String> a() {
        if (this.f36834c == null) {
            this.f36834c = new a();
        }
        return this.f36834c;
    }

    public final uc.f b() {
        Matcher matcher = this.f36832a;
        return uc.j.w(matcher.start(), matcher.end());
    }
}
