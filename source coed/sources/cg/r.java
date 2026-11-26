package cg;

import ah.s3;

/* JADX INFO: loaded from: classes.dex */
public abstract class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f5898a;

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'EF0' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final cc.n f5899c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f5900d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final a f5901e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final a f5902f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final a f5903g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final /* synthetic */ a[] f5904h;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final short f5905a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.p<oe.m, Byte, r> f5906b;

        /* JADX INFO: Fake field, exist only in values array */
        a EF0;

        static {
            int i10 = 0;
            a aVar = new a("None", 0, (short) 0, new m(i10));
            a aVar2 = new a("Epgs", 1, (short) 1, new n(i10));
            f5900d = aVar2;
            a aVar3 = new a("Watched", 2, (short) 2, new o(i10));
            f5901e = aVar3;
            a aVar4 = new a("Profile", 3, (short) 3, new p(i10));
            f5902f = aVar4;
            a aVar5 = new a("Bytes", 4, (short) 4, new q(i10));
            f5903g = aVar5;
            f5904h = new a[]{aVar, aVar2, aVar3, aVar4, aVar5};
            f5899c = new cc.n(new s3(1));
        }

        public a(String str, int i10, short s10, pc.p pVar) {
            super(str, i10);
            this.f5905a = s10;
            this.f5906b = pVar;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f5904h.clone();
        }
    }

    public r(a aVar) {
        this.f5898a = aVar;
    }

    public abstract void a(oe.a aVar);
}
