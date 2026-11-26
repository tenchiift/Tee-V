package xg;

import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes4.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CharSequence f36899a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f36900b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f36901c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f36902d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Integer f36903e;

    public e(CharSequence charSequence, float f10, float f11, int i10, Integer num) {
        this.f36899a = charSequence;
        this.f36900b = f10;
        this.f36901c = f11;
        this.f36902d = i10;
        this.f36903e = num;
    }

    public /* synthetic */ e(CharSequence charSequence, Integer num, int i10) {
        this(charSequence, 0.85f, 0.5f, 17, (i10 & 16) != 0 ? null : num);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return l.a(this.f36899a, eVar.f36899a) && Float.compare(this.f36900b, eVar.f36900b) == 0 && Float.compare(this.f36901c, eVar.f36901c) == 0 && this.f36902d == eVar.f36902d && l.a(this.f36903e, eVar.f36903e);
    }

    public final int hashCode() {
        int iFloatToIntBits = (((Float.floatToIntBits(this.f36901c) + ((Float.floatToIntBits(this.f36900b) + (this.f36899a.hashCode() * 31)) * 31)) * 31) + this.f36902d) * 31;
        Integer num = this.f36903e;
        return iFloatToIntBits + (num == null ? 0 : num.hashCode());
    }

    public final String toString() {
        return "SubtitleItem(text=" + ((Object) this.f36899a) + ", verticalPos=" + this.f36900b + ", horizontalPos=" + this.f36901c + ", alignment=" + this.f36902d + ", lineNumber=" + this.f36903e + ")";
    }
}
