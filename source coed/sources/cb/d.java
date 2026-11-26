package cb;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f5555a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f5556b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f5557c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final d f5558d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ d[] f5559e;

    public static final class a {
        /* JADX WARN: Code restructure failed: missing block: B:11:0x001a, code lost:
        
            if (r6 != false) goto L30;
         */
        /* JADX WARN: Code restructure failed: missing block: B:13:0x001d, code lost:
        
            if (r6 != false) goto L33;
         */
        /* JADX WARN: Code restructure failed: missing block: B:15:0x0020, code lost:
        
            if (r6 != false) goto L28;
         */
        /* JADX WARN: Code restructure failed: missing block: B:23:0x002d, code lost:
        
            if (r6 != false) goto L30;
         */
        /* JADX WARN: Code restructure failed: missing block: B:25:0x0030, code lost:
        
            if (r6 != false) goto L35;
         */
        /* JADX WARN: Code restructure failed: missing block: B:27:0x0033, code lost:
        
            if (r6 != false) goto L28;
         */
        /* JADX WARN: Code restructure failed: missing block: B:29:0x0037, code lost:
        
            return cb.d.f5558d;
         */
        /* JADX WARN: Code restructure failed: missing block: B:31:0x003a, code lost:
        
            return cb.d.f5557c;
         */
        /* JADX WARN: Code restructure failed: missing block: B:32:0x003b, code lost:
        
            if (r6 != false) goto L33;
         */
        /* JADX WARN: Code restructure failed: missing block: B:34:0x003f, code lost:
        
            return cb.d.f5556b;
         */
        /* JADX WARN: Code restructure failed: missing block: B:36:0x0042, code lost:
        
            return cb.d.f5555a;
         */
        /* JADX WARN: Code restructure failed: missing block: B:9:0x0017, code lost:
        
            if (r6 != false) goto L35;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public static cb.d a(int r4, boolean r5, boolean r6) {
            /*
                int r4 = b(r4, r5, r5)
                r0 = 130(0x82, float:1.82E-43)
                r1 = 66
                r2 = 33
                r3 = 17
                if (r5 == 0) goto L23
                if (r4 == r3) goto L20
                if (r4 == r2) goto L1d
                if (r4 == r1) goto L1a
                if (r4 == r0) goto L17
                goto L2b
            L17:
                if (r6 == 0) goto L3d
                goto L40
            L1a:
                if (r6 == 0) goto L35
                goto L38
            L1d:
                if (r6 == 0) goto L40
                goto L3d
            L20:
                if (r6 == 0) goto L38
                goto L35
            L23:
                if (r4 == r3) goto L3b
                if (r4 == r2) goto L33
                if (r4 == r1) goto L30
                if (r4 == r0) goto L2d
            L2b:
                r4 = 0
                return r4
            L2d:
                if (r6 == 0) goto L35
                goto L38
            L30:
                if (r6 == 0) goto L3d
                goto L40
            L33:
                if (r6 == 0) goto L38
            L35:
                cb.d r4 = cb.d.f5558d
                return r4
            L38:
                cb.d r4 = cb.d.f5557c
                return r4
            L3b:
                if (r6 == 0) goto L40
            L3d:
                cb.d r4 = cb.d.f5556b
                return r4
            L40:
                cb.d r4 = cb.d.f5555a
                return r4
            */
            throw new UnsupportedOperationException("Method not decompiled: cb.d.a.a(int, boolean, boolean):cb.d");
        }

        public static int b(int i10, boolean z10, boolean z11) {
            if (i10 != 2 && i10 != 1) {
                return i10;
            }
            if (z10) {
                return i10 == 2 ? 130 : 33;
            }
            return (i10 == 2) ^ z11 ? 66 : 17;
        }
    }

    static {
        d dVar = new d("PREVIOUS_ROW", 0);
        f5555a = dVar;
        d dVar2 = new d("NEXT_ROW", 1);
        f5556b = dVar2;
        d dVar3 = new d("PREVIOUS_COLUMN", 2);
        f5557c = dVar3;
        d dVar4 = new d("NEXT_COLUMN", 3);
        f5558d = dVar4;
        f5559e = new d[]{dVar, dVar2, dVar3, dVar4};
    }

    public d() {
        throw null;
    }

    public static d valueOf(String str) {
        return (d) Enum.valueOf(d.class, str);
    }

    public static d[] values() {
        return (d[]) f5559e.clone();
    }
}
