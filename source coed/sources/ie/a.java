package ie;

import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import le.q;
import le.u;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24555a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24556b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24557c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<ie.b> f24558d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f24559e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public u<q> f24560f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f24561g;

    /* JADX INFO: renamed from: ie.a$a, reason: collision with other inner class name */
    public static final class C0250a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f24562a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f24563b;
    }

    public enum b {
        UNKNOWN(-1),
        NSID(3);


        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final HashMap f24566d = new HashMap(values().length);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f24568a;

        static {
            for (b bVar : values()) {
                f24566d.put(Integer.valueOf(bVar.f24568a), bVar);
            }
        }

        b(int i10) {
            this.f24568a = i10;
        }
    }

    public a(C0250a c0250a) {
        this.f24555a = c0250a.f24562a;
        this.f24556b = 0;
        boolean z10 = c0250a.f24563b;
        int i10 = z10 ? 32768 : 0;
        this.f24559e = z10;
        this.f24557c = i10;
        this.f24558d = Collections.EMPTY_LIST;
    }

    public a(u<q> uVar) {
        this.f24555a = uVar.f27849d;
        long j = uVar.f27850e;
        this.f24556b = (int) ((j >> 16) & 255);
        this.f24557c = ((int) j) & 65535;
        this.f24559e = (j & 32768) > 0;
        this.f24558d = ((q) uVar.f27851f).f27834c;
        this.f24560f = uVar;
    }

    public final String toString() {
        if (this.f24561g == null) {
            StringBuilder sb2 = new StringBuilder("EDNS: version: ");
            sb2.append(this.f24556b);
            sb2.append(", flags:");
            if (this.f24559e) {
                sb2.append(" do");
            }
            sb2.append("; udp: ");
            sb2.append(this.f24555a);
            List<ie.b> list = this.f24558d;
            if (!list.isEmpty()) {
                sb2.append('\n');
                Iterator<ie.b> it = list.iterator();
                while (it.hasNext()) {
                    ie.b next = it.next();
                    sb2.append(next.b());
                    sb2.append(": ");
                    if (next.f24573e == null) {
                        next.f24573e = next.a().toString();
                    }
                    sb2.append(next.f24573e);
                    if (it.hasNext()) {
                        sb2.append('\n');
                    }
                }
            }
            this.f24561g = sb2.toString();
        }
        return this.f24561g;
    }
}
