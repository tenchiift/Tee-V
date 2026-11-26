package fe;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;
import le.s;
import le.u;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    public static class a extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22819a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f22820b = "DS";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Exception f22821c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final u<? extends le.h> f22822d;

        public a(ae.b.a aVar, u uVar, Exception exc) {
            this.f22819a = aVar.f551a;
            this.f22822d = uVar;
            this.f22821c = exc;
        }

        @Override // fe.d
        public final String a() {
            String strValueOf = String.valueOf(this.f22822d.f27846a);
            String strValueOf2 = String.valueOf(this.f22821c);
            StringBuilder sb2 = new StringBuilder();
            sb2.append(this.f22820b);
            sb2.append(" algorithm ");
            sb2.append(this.f22819a);
            sb2.append(" threw exception while verifying ");
            sb2.append(strValueOf);
            return a0.a.c(sb2, ": ", strValueOf2);
        }
    }

    public static class b extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f22823a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final u.b f22824b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final u<? extends le.h> f22825c;

        public b(byte b10, u.b bVar, u<? extends le.h> uVar) {
            this.f22823a = Integer.toString(b10 & 255);
            this.f22824b = bVar;
            this.f22825c = uVar;
        }

        @Override // fe.d
        public final String a() {
            return this.f22824b.name() + " algorithm " + this.f22823a + " required to verify " + String.valueOf(this.f22825c.f27846a) + " is unknown or not supported by platform";
        }
    }

    public static class c extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final u<le.f> f22826a;

        public c(u<le.f> uVar) {
            this.f22826a = uVar;
        }

        @Override // fe.d
        public final String a() {
            return a0.a.b("Zone ", this.f22826a.f27846a.f21809a, " is in list of known SEPs, but DNSKEY from response mismatches!");
        }
    }

    /* JADX INFO: renamed from: fe.d$d, reason: collision with other inner class name */
    public static class C0227d extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ce.b f22827a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final u<? extends le.h> f22828b;

        public C0227d(ce.b bVar, u<? extends le.h> uVar) {
            this.f22827a = bVar;
            this.f22828b = uVar;
        }

        @Override // fe.d
        public final String a() {
            String strValueOf = String.valueOf(this.f22828b.f27846a);
            ce.b bVar = this.f22827a;
            String strValueOf2 = String.valueOf(bVar.f5839b);
            String strValueOf3 = String.valueOf(bVar.f5838a);
            StringBuilder sbF = a0.g.f("NSEC ", strValueOf, " does nat match question for ", strValueOf2, " at ");
            sbF.append(strValueOf3);
            return sbF.toString();
        }
    }

    public static class e extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ce.b f22829a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final List<s> f22830b;

        public e(ce.b bVar, ArrayList arrayList) {
            this.f22829a = bVar;
            this.f22830b = DesugarCollections.unmodifiableList(arrayList);
        }

        @Override // fe.d
        public final String a() {
            ce.b bVar = this.f22829a;
            return a9.a.e("No currently active signatures were attached to answer on question for ", String.valueOf(bVar.f5839b), " at ", String.valueOf(bVar.f5838a));
        }
    }

    public static class f extends d {
        @Override // fe.d
        public final String a() {
            return "No secure entry point was found for the root zone (\"Did you forget to configure a root SEP?\")";
        }
    }

    public static class g extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final de.a f22831a;

        public g(de.a aVar) {
            this.f22831a = aVar;
        }

        @Override // fe.d
        public final String a() {
            return "No secure entry point was found for zone ".concat(String.valueOf(this.f22831a));
        }
    }

    public static class h extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ce.b f22832a;

        public h(ce.b bVar) {
            this.f22832a = bVar;
        }

        @Override // fe.d
        public final String a() {
            ce.b bVar = this.f22832a;
            return a9.a.e("No signatures were attached to answer on question for ", String.valueOf(bVar.f5839b), " at ", String.valueOf(bVar.f5838a));
        }
    }

    public static class i extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final de.a f22833a;

        public i(de.a aVar) {
            this.f22833a = aVar;
        }

        @Override // fe.d
        public final String a() {
            return a0.a.b("No trust anchor was found for zone ", String.valueOf(this.f22833a), ". Try enabling DLV");
        }
    }

    public abstract String a();

    public final boolean equals(Object obj) {
        return (obj instanceof d) && ((d) obj).a().equals(a());
    }

    public final int hashCode() {
        return a().hashCode();
    }

    public final String toString() {
        return a();
    }
}
