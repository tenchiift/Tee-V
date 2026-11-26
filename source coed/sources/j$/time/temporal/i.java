package j$.time.temporal;

import j$.time.Duration;

/* JADX INFO: loaded from: classes2.dex */
public enum i implements s {
    WEEK_BASED_YEARS("WeekBasedYears"),
    QUARTER_YEARS("QuarterYears");


    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f24770a;

    static {
        Duration.i(31556952L, 0);
        Duration.i(7889238L, 0);
    }

    i(String str) {
        this.f24770a = str;
    }

    @Override // j$.time.temporal.s
    public final m i(m mVar, long j) {
        int i10 = c.f24766a[ordinal()];
        if (i10 == 1) {
            h hVar = j.f24773c;
            return mVar.c(j$.com.android.tools.r8.a.w(mVar.i(hVar), j), hVar);
        }
        if (i10 == 2) {
            return mVar.d(j / 4, b.YEARS).d((j % 4) * 3, b.MONTHS);
        }
        throw new IllegalStateException("Unreachable");
    }

    @Override // java.lang.Enum
    public final String toString() {
        return this.f24770a;
    }
}
