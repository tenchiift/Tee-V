package j$.time.zone;

import j$.time.j;
import j$.time.l;
import j$.time.x;
import j$.util.Objects;
import java.io.DataInput;
import java.io.DataOutput;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements Serializable {
    private static final long serialVersionUID = 6889046316657758795L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l f24819a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte f24820b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j$.time.c f24821c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j f24822d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f24823e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final d f24824f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f24825g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final x f24826h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final x f24827i;

    public e(l lVar, int i10, j$.time.c cVar, j jVar, boolean z10, d dVar, x xVar, x xVar2, x xVar3) {
        this.f24819a = lVar;
        this.f24820b = (byte) i10;
        this.f24821c = cVar;
        this.f24822d = jVar;
        this.f24823e = z10;
        this.f24824f = dVar;
        this.f24825g = xVar;
        this.f24826h = xVar2;
        this.f24827i = xVar3;
    }

    public static e a(DataInput dataInput) {
        j jVarD;
        int i10;
        int i11;
        int i12 = dataInput.readInt();
        l lVarF = l.F(i12 >>> 28);
        int i13 = ((264241152 & i12) >>> 22) - 32;
        int i14 = (3670016 & i12) >>> 19;
        j$.time.c cVarC = i14 == 0 ? null : j$.time.c.C(i14);
        int i15 = (507904 & i12) >>> 14;
        d dVar = d.values()[(i12 & 12288) >>> 12];
        int i16 = (i12 & 4080) >>> 4;
        int i17 = (i12 & 12) >>> 2;
        int i18 = i12 & 3;
        if (i15 == 31) {
            long j = dataInput.readInt();
            j jVar = j.f24731e;
            j$.time.temporal.a.SECOND_OF_DAY.s(j);
            int i19 = (int) (j / 3600);
            long j10 = j - ((long) (i19 * 3600));
            int i20 = (int) (j10 / 60);
            jVarD = j.D(i19, i20, (int) (j10 - ((long) (i20 * 60))), 0);
        } else {
            int i21 = i15 % 24;
            j jVar2 = j.f24731e;
            j$.time.temporal.a.HOUR_OF_DAY.s(i21);
            jVarD = j.f24734h[i21];
        }
        x xVarJ = x.J(i16 == 255 ? dataInput.readInt() : (i16 - 128) * 900);
        if (i17 == 3) {
            i10 = dataInput.readInt();
        } else {
            i10 = (i17 * 1800) + xVarJ.f24804b;
        }
        x xVarJ2 = x.J(i10);
        if (i18 == 3) {
            i11 = dataInput.readInt();
        } else {
            i11 = (i18 * 1800) + xVarJ.f24804b;
        }
        x xVarJ3 = x.J(i11);
        boolean z10 = i15 == 24;
        Objects.requireNonNull(lVarF, "month");
        Objects.requireNonNull(jVarD, "time");
        Objects.requireNonNull(dVar, "timeDefnition");
        Objects.requireNonNull(xVarJ, "standardOffset");
        Objects.requireNonNull(xVarJ2, "offsetBefore");
        Objects.requireNonNull(xVarJ3, "offsetAfter");
        if (i13 < -28 || i13 > 31 || i13 == 0) {
            throw new IllegalArgumentException("Day of month indicator must be between -28 and 31 inclusive excluding zero");
        }
        if (z10 && !jVarD.equals(j.f24733g)) {
            throw new IllegalArgumentException("Time must be midnight when end of day flag is true");
        }
        if (jVarD.f24738d == 0) {
            return new e(lVarF, i13, cVarC, jVarD, z10, dVar, xVarJ, xVarJ2, xVarJ3);
        }
        throw new IllegalArgumentException("Time's nano-of-second must be zero");
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new a((byte) 3, this);
    }

    public final void b(DataOutput dataOutput) {
        byte b10;
        int iO = this.f24823e ? 86400 : this.f24822d.O();
        int i10 = this.f24825g.f24804b;
        int i11 = this.f24826h.f24804b - i10;
        int i12 = this.f24827i.f24804b - i10;
        if (iO % 3600 == 0) {
            b10 = this.f24823e ? (byte) 24 : this.f24822d.f24735a;
        } else {
            b10 = 31;
        }
        int i13 = i10 % 900 == 0 ? (i10 / 900) + 128 : SnappyFramed.STREAM_IDENTIFIER_FLAG;
        int i14 = (i11 == 0 || i11 == 1800 || i11 == 3600) ? i11 / 1800 : 3;
        int i15 = (i12 == 0 || i12 == 1800 || i12 == 3600) ? i12 / 1800 : 3;
        j$.time.c cVar = this.f24821c;
        dataOutput.writeInt((this.f24819a.getValue() << 28) + ((this.f24820b + 32) << 22) + ((cVar == null ? 0 : cVar.getValue()) << 19) + (b10 << 14) + (this.f24824f.ordinal() << 12) + (i13 << 4) + (i14 << 2) + i15);
        if (b10 == 31) {
            dataOutput.writeInt(iO);
        }
        if (i13 == 255) {
            dataOutput.writeInt(i10);
        }
        if (i14 == 3) {
            dataOutput.writeInt(this.f24826h.f24804b);
        }
        if (i15 == 3) {
            dataOutput.writeInt(this.f24827i.f24804b);
        }
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof e) {
            e eVar = (e) obj;
            if (this.f24819a == eVar.f24819a && this.f24820b == eVar.f24820b && this.f24821c == eVar.f24821c && this.f24824f == eVar.f24824f && this.f24822d.equals(eVar.f24822d) && this.f24823e == eVar.f24823e && this.f24825g.equals(eVar.f24825g) && this.f24826h.equals(eVar.f24826h) && this.f24827i.equals(eVar.f24827i)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int iO = ((this.f24822d.O() + (this.f24823e ? 1 : 0)) << 15) + (this.f24819a.ordinal() << 11) + ((this.f24820b + 32) << 5);
        j$.time.c cVar = this.f24821c;
        return ((this.f24825g.f24804b ^ (this.f24824f.ordinal() + (iO + ((cVar == null ? 7 : cVar.ordinal()) << 2)))) ^ this.f24826h.f24804b) ^ this.f24827i.f24804b;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("TransitionRule[");
        sb2.append(this.f24827i.f24804b - this.f24826h.f24804b > 0 ? "Gap " : "Overlap ");
        sb2.append(this.f24826h);
        sb2.append(" to ");
        sb2.append(this.f24827i);
        sb2.append(", ");
        j$.time.c cVar = this.f24821c;
        if (cVar != null) {
            byte b10 = this.f24820b;
            if (b10 == -1) {
                sb2.append(cVar.name());
                sb2.append(" on or before last day of ");
                sb2.append(this.f24819a.name());
            } else if (b10 < 0) {
                sb2.append(cVar.name());
                sb2.append(" on or before last day minus ");
                sb2.append((-this.f24820b) - 1);
                sb2.append(" of ");
                sb2.append(this.f24819a.name());
            } else {
                sb2.append(cVar.name());
                sb2.append(" on or after ");
                sb2.append(this.f24819a.name());
                sb2.append(' ');
                sb2.append((int) this.f24820b);
            }
        } else {
            sb2.append(this.f24819a.name());
            sb2.append(' ');
            sb2.append((int) this.f24820b);
        }
        sb2.append(" at ");
        sb2.append(this.f24823e ? "24:00" : this.f24822d.toString());
        sb2.append(" ");
        sb2.append(this.f24824f);
        sb2.append(", standard offset ");
        sb2.append(this.f24825g);
        sb2.append(']');
        return sb2.toString();
    }
}
