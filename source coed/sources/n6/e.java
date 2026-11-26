package n6;

import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TreeSet<a> f28860a = new TreeSet<>(new d());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f28861b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f28862c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f28863d;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f28864a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f28865b;

        public a(c cVar, long j) {
            this.f28864a = cVar;
            this.f28865b = j;
        }
    }

    public e() {
        e();
    }

    public static int b(int i10, int i11) {
        int iMin;
        int i12 = i10 - i11;
        if (Math.abs(i12) <= 1000 || (iMin = (Math.min(i10, i11) - Math.max(i10, i11)) + 65535) >= 1000) {
            return i12;
        }
        return i10 < i11 ? iMin : -iMin;
    }

    public final synchronized void a(a aVar) {
        this.f28861b = aVar.f28864a.f28850c;
        this.f28860a.add(aVar);
    }

    public final synchronized void c(c cVar, long j) {
        if (this.f28860a.size() >= 5000) {
            throw new IllegalStateException("Queue size limit of 5000 reached.");
        }
        int i10 = cVar.f28850c;
        int i11 = 65534;
        if (!this.f28863d) {
            e();
            if (i10 != 0) {
                i11 = (i10 - 1) % 65535;
            }
            this.f28862c = i11;
            this.f28863d = true;
            a(new a(cVar, j));
            return;
        }
        if (Math.abs(b(i10, (this.f28861b + 1) % 65535)) < 1000) {
            if (b(i10, this.f28862c) > 0) {
                a(new a(cVar, j));
            }
        } else {
            this.f28862c = i10 != 0 ? (i10 - 1) % 65535 : 65534;
            this.f28860a.clear();
            a(new a(cVar, j));
        }
    }

    public final synchronized c d(long j) {
        if (this.f28860a.isEmpty()) {
            return null;
        }
        a aVarFirst = this.f28860a.first();
        int i10 = aVarFirst.f28864a.f28850c;
        if (i10 != (this.f28862c + 1) % 65535 && j < aVarFirst.f28865b) {
            return null;
        }
        this.f28860a.pollFirst();
        this.f28862c = i10;
        return aVarFirst.f28864a;
    }

    public final synchronized void e() {
        this.f28860a.clear();
        this.f28863d = false;
        this.f28862c = -1;
        this.f28861b = -1;
    }
}
