package ke;

import java.io.IOException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public class c extends yd.a {
    public final a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b f26482k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public EnumC0264c f26483l;

    public class a extends ke.b {
        public a(k7.c cVar) {
            super(cVar);
            this.j = 128;
        }

        @Override // yd.a
        public final boolean c(ce.b bVar, ee.d dVar) {
            ce.a aVar = dVar.f22581a;
            return c.this.h(aVar) == null && aVar.f5799e;
        }

        @Override // ke.b, yd.a
        public final ce.a.C0059a d(ce.a.C0059a c0059a) {
            c0059a.f5821g = false;
            if (c0059a.f5829p == null) {
                c0059a.f5829p = new ie.a.C0250a();
            }
            ie.a.C0250a c0250a = c0059a.f5829p;
            this.f37183e.getClass();
            c0250a.f24562a = 1232;
            return c.this.d(c0059a);
        }
    }

    public class b extends yd.b {
        public b(k7.c cVar) {
            super(cVar);
        }

        @Override // yd.a
        public final boolean c(ce.b bVar, ee.d dVar) {
            return c.this.h(dVar.f22581a) == null && super.c(bVar, dVar);
        }

        @Override // yd.b, yd.a
        public final ce.a.C0059a d(ce.a.C0059a c0059a) {
            super.d(c0059a);
            return c.this.d(c0059a);
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: ke.c$c, reason: collision with other inner class name */
    public static final class EnumC0264c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0264c f26486a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final EnumC0264c f26487b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final EnumC0264c f26488c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ EnumC0264c[] f26489d;

        static {
            EnumC0264c enumC0264c = new EnumC0264c("recursiveWithIterativeFallback", 0);
            f26486a = enumC0264c;
            EnumC0264c enumC0264c2 = new EnumC0264c("recursiveOnly", 1);
            f26487b = enumC0264c2;
            EnumC0264c enumC0264c3 = new EnumC0264c("iterativeOnly", 2);
            f26488c = enumC0264c3;
            f26489d = new EnumC0264c[]{enumC0264c, enumC0264c2, enumC0264c3};
        }

        public EnumC0264c() {
            throw null;
        }

        public static EnumC0264c valueOf(String str) {
            return (EnumC0264c) Enum.valueOf(EnumC0264c.class, str);
        }

        public static EnumC0264c[] values() {
            return (EnumC0264c[]) f26489d.clone();
        }
    }

    public c(k7.c cVar) {
        super(cVar);
        this.f26483l = EnumC0264c.f26486a;
        this.j = new a(cVar);
        this.f26482k = new b(cVar);
    }

    @Override // yd.a
    public final boolean c(ce.b bVar, ee.d dVar) {
        return h(dVar.f22581a) == null;
    }

    @Override // yd.a
    public ce.a.C0059a d(ce.a.C0059a c0059a) {
        return c0059a;
    }

    @Override // yd.a
    public final ee.c e(ce.a.C0059a c0059a) throws IOException {
        ee.c cVarE;
        String str;
        String strE;
        ArrayList arrayList = new ArrayList();
        EnumC0264c enumC0264c = this.f26483l;
        ee.c cVarE2 = null;
        String strH = null;
        EnumC0264c enumC0264c2 = EnumC0264c.f26488c;
        if (enumC0264c != enumC0264c2) {
            try {
                cVarE = this.f26482k.e(c0059a);
                try {
                    strH = h(cVarE.f22581a);
                    if (strH == null) {
                        return cVarE;
                    }
                } catch (IOException e10) {
                    e = e10;
                    arrayList.add(e);
                }
            } catch (IOException e11) {
                e = e11;
                cVarE = null;
            }
            String str2 = strH;
            cVarE2 = cVarE;
            str = str2;
        } else {
            str = null;
        }
        if (this.f26483l == EnumC0264c.f26487b) {
            return cVarE2;
        }
        Level level = Level.FINE;
        Logger logger = yd.a.f37177h;
        if (logger.isLoggable(level) && this.f26483l != enumC0264c2) {
            if (!arrayList.isEmpty()) {
                strE = "Resolution fall back to iterative mode because: ".concat(String.valueOf(arrayList.get(0)));
            } else if (cVarE2 == null) {
                strE = "Resolution fall back to iterative mode because:  DnsClient did not return a response";
            } else {
                if (str == null) {
                    throw new AssertionError("This should never been reached");
                }
                strE = a9.a.e("Resolution fall back to iterative mode because: ", str, ". Response:\n", String.valueOf(cVarE2));
            }
            logger.log(level, strE);
        }
        try {
            cVarE2 = this.j.e(c0059a);
        } catch (IOException e12) {
            arrayList.add(e12);
        }
        if (cVarE2 == null) {
            ne.d.a(arrayList);
        }
        return cVarE2;
    }

    public String h(ce.a aVar) {
        return null;
    }
}
