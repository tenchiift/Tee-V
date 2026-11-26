package j$.time.temporal;

import org.videolan.libvlc.MediaPlayer;

/* JADX WARN: Enum visitor error
java.lang.NullPointerException: Cannot invoke "java.util.List.iterator()" because the return value of "jadx.core.dex.nodes.MethodNode.getBasicBlocks()" is null
	at jadx.core.dex.visitors.EnumVisitor.searchEnumSuperCtrInsn(EnumVisitor.java:495)
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:473)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes2.dex */
public abstract class h implements q {
    public static final h DAY_OF_QUARTER;
    public static final h QUARTER_OF_YEAR;
    public static final h WEEK_BASED_YEAR;
    public static final h WEEK_OF_WEEK_BASED_YEAR;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int[] f24767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ h[] f24768b;

    static {
        h hVar = new h() { // from class: j$.time.temporal.d
            @Override // j$.time.temporal.q
            public final boolean i(n nVar) {
                if (!nVar.e(a.DAY_OF_YEAR) || !nVar.e(a.MONTH_OF_YEAR) || !nVar.e(a.YEAR)) {
                    return false;
                }
                h hVar2 = j.f24771a;
                return j$.com.android.tools.r8.a.u(nVar).equals(j$.time.chrono.t.f24652c);
            }

            @Override // j$.time.temporal.q
            public final u j(n nVar) {
                if (!i(nVar)) {
                    throw new t("Unsupported field: DayOfQuarter");
                }
                long jW = nVar.w(h.QUARTER_OF_YEAR);
                if (jW == 1) {
                    long jW2 = nVar.w(a.YEAR);
                    j$.time.chrono.t.f24652c.getClass();
                    return j$.time.chrono.t.j(jW2) ? u.e(1L, 91L) : u.e(1L, 90L);
                }
                if (jW == 2) {
                    return u.e(1L, 91L);
                }
                return (jW == 3 || jW == 4) ? u.e(1L, 92L) : k();
            }

            @Override // j$.time.temporal.q
            public final u k() {
                return u.f(90L, 92L);
            }

            @Override // j$.time.temporal.q
            public final long l(n nVar) {
                if (!i(nVar)) {
                    throw new t("Unsupported field: DayOfQuarter");
                }
                int i10 = nVar.i(a.DAY_OF_YEAR);
                int i11 = nVar.i(a.MONTH_OF_YEAR);
                long jW = nVar.w(a.YEAR);
                int i12 = (i11 - 1) / 3;
                j$.time.chrono.t.f24652c.getClass();
                return i10 - h.f24767a[i12 + (j$.time.chrono.t.j(jW) ? 4 : 0)];
            }

            @Override // j$.time.temporal.q
            public final m o(m mVar, long j) {
                long jL = l(mVar);
                k().b(j, this);
                a aVar = a.DAY_OF_YEAR;
                return mVar.c((j - jL) + mVar.w(aVar), aVar);
            }

            @Override // java.lang.Enum
            public final String toString() {
                return "DayOfQuarter";
            }
        };
        DAY_OF_QUARTER = hVar;
        h hVar2 = new h() { // from class: j$.time.temporal.e
            @Override // j$.time.temporal.q
            public final boolean i(n nVar) {
                if (!nVar.e(a.MONTH_OF_YEAR)) {
                    return false;
                }
                h hVar3 = j.f24771a;
                return j$.com.android.tools.r8.a.u(nVar).equals(j$.time.chrono.t.f24652c);
            }

            @Override // j$.time.temporal.q
            public final u j(n nVar) {
                if (i(nVar)) {
                    return k();
                }
                throw new t("Unsupported field: QuarterOfYear");
            }

            @Override // j$.time.temporal.q
            public final u k() {
                return u.e(1L, 4L);
            }

            @Override // j$.time.temporal.q
            public final long l(n nVar) {
                if (i(nVar)) {
                    return (nVar.w(a.MONTH_OF_YEAR) + 2) / 3;
                }
                throw new t("Unsupported field: QuarterOfYear");
            }

            @Override // j$.time.temporal.q
            public final m o(m mVar, long j) {
                long jL = l(mVar);
                k().b(j, this);
                a aVar = a.MONTH_OF_YEAR;
                return mVar.c(((j - jL) * 3) + mVar.w(aVar), aVar);
            }

            @Override // java.lang.Enum
            public final String toString() {
                return "QuarterOfYear";
            }
        };
        QUARTER_OF_YEAR = hVar2;
        h hVar3 = new h() { // from class: j$.time.temporal.f
            @Override // j$.time.temporal.q
            public final boolean i(n nVar) {
                if (!nVar.e(a.EPOCH_DAY)) {
                    return false;
                }
                h hVar4 = j.f24771a;
                return j$.com.android.tools.r8.a.u(nVar).equals(j$.time.chrono.t.f24652c);
            }

            @Override // j$.time.temporal.q
            public final u j(n nVar) {
                if (i(nVar)) {
                    return u.e(1L, h.C(h.w(j$.time.f.E(nVar))));
                }
                throw new t("Unsupported field: WeekOfWeekBasedYear");
            }

            @Override // j$.time.temporal.q
            public final u k() {
                return u.f(52L, 53L);
            }

            @Override // j$.time.temporal.q
            public final long l(n nVar) {
                if (i(nVar)) {
                    return h.s(j$.time.f.E(nVar));
                }
                throw new t("Unsupported field: WeekOfWeekBasedYear");
            }

            @Override // j$.time.temporal.q
            public final m o(m mVar, long j) {
                k().b(j, this);
                return mVar.d(j$.com.android.tools.r8.a.B(j, l(mVar)), b.WEEKS);
            }

            @Override // java.lang.Enum
            public final String toString() {
                return "WeekOfWeekBasedYear";
            }
        };
        WEEK_OF_WEEK_BASED_YEAR = hVar3;
        h hVar4 = new h() { // from class: j$.time.temporal.g
            @Override // j$.time.temporal.q
            public final boolean i(n nVar) {
                if (!nVar.e(a.EPOCH_DAY)) {
                    return false;
                }
                h hVar5 = j.f24771a;
                return j$.com.android.tools.r8.a.u(nVar).equals(j$.time.chrono.t.f24652c);
            }

            @Override // j$.time.temporal.q
            public final u j(n nVar) {
                if (i(nVar)) {
                    return k();
                }
                throw new t("Unsupported field: WeekBasedYear");
            }

            @Override // j$.time.temporal.q
            public final u k() {
                return a.YEAR.f24763b;
            }

            @Override // j$.time.temporal.q
            public final long l(n nVar) {
                if (i(nVar)) {
                    return h.w(j$.time.f.E(nVar));
                }
                throw new t("Unsupported field: WeekBasedYear");
            }

            @Override // j$.time.temporal.q
            public final m o(m mVar, long j) {
                if (!i(mVar)) {
                    throw new t("Unsupported field: WeekBasedYear");
                }
                int iA = a.YEAR.f24763b.a(j, h.WEEK_BASED_YEAR);
                j$.time.f fVarE = j$.time.f.E(mVar);
                a aVar = a.DAY_OF_WEEK;
                int i10 = fVarE.i(aVar);
                int iS = h.s(fVarE);
                if (iS == 53 && h.C(iA) == 52) {
                    iS = 52;
                }
                j$.time.f fVarK = j$.time.f.K(iA, 1, 4);
                return mVar.j(fVarK.N(((iS - 1) * 7) + (i10 - fVarK.i(aVar))));
            }

            @Override // java.lang.Enum
            public final String toString() {
                return "WeekBasedYear";
            }
        };
        WEEK_BASED_YEAR = hVar4;
        f24768b = new h[]{hVar, hVar2, hVar3, hVar4};
        f24767a = new int[]{0, 90, 181, MediaPlayer.Event.LengthChanged, 0, 91, 182, MediaPlayer.Event.Vout};
    }

    public static int C(int i10) {
        j$.time.f fVarK = j$.time.f.K(i10, 1, 1);
        if (fVarK.G() != j$.time.c.THURSDAY) {
            return (fVarK.G() == j$.time.c.WEDNESDAY && fVarK.I()) ? 53 : 52;
        }
        return 53;
    }

    public static int s(j$.time.f fVar) {
        int iOrdinal = fVar.G().ordinal();
        int iH = fVar.H() - 1;
        int i10 = (3 - iOrdinal) + iH;
        int i11 = i10 - ((i10 / 7) * 7);
        int i12 = i11 - 3;
        if (i12 < -3) {
            i12 = i11 + 4;
        }
        if (iH < i12) {
            return (int) u.e(1L, C(w(fVar.T(180).P(-1L)))).f24791d;
        }
        int i13 = ((iH - i12) / 7) + 1;
        if (i13 != 53 || i12 == -3 || (i12 == -2 && fVar.I())) {
            return i13;
        }
        return 1;
    }

    public static h valueOf(String str) {
        return (h) Enum.valueOf(h.class, str);
    }

    public static h[] values() {
        return (h[]) f24768b.clone();
    }

    public static int w(j$.time.f fVar) {
        int i10 = fVar.f24672a;
        int iH = fVar.H();
        if (iH <= 3) {
            return iH - fVar.G().ordinal() < -2 ? i10 - 1 : i10;
        }
        if (iH >= 363) {
            return ((iH - 363) - (fVar.I() ? 1 : 0)) - fVar.G().ordinal() >= 0 ? i10 + 1 : i10;
        }
        return i10;
    }

    @Override // j$.time.temporal.q
    public final boolean isDateBased() {
        return true;
    }
}
