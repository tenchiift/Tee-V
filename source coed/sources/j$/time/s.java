package j$.time;

import j$.util.Objects;
import java.io.Externalizable;
import java.io.IOException;
import java.io.InvalidClassException;
import java.io.ObjectInput;
import java.io.ObjectOutput;
import java.io.StreamCorruptedException;

/* JADX INFO: loaded from: classes2.dex */
public final class s implements Externalizable {
    private static final long serialVersionUID = -7683839454370182990L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte f24757a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24758b;

    public s() {
    }

    public s(byte b10, Object obj) {
        this.f24757a = b10;
        this.f24758b = obj;
    }

    public static Object a(byte b10, ObjectInput objectInput) throws IOException {
        switch (b10) {
            case 1:
                Duration duration = Duration.f24596c;
                long j = objectInput.readLong();
                long j10 = objectInput.readInt();
                return Duration.i(j$.com.android.tools.r8.a.w(j, j$.com.android.tools.r8.a.A(j10, 1000000000L)), (int) j$.com.android.tools.r8.a.z(j10, 1000000000L));
            case 2:
                Instant instant = Instant.f24599c;
                return Instant.D(objectInput.readLong(), objectInput.readInt());
            case 3:
                f fVar = f.f24670d;
                return f.K(objectInput.readInt(), objectInput.readByte(), objectInput.readByte());
            case 4:
                return j.M(objectInput);
            case 5:
                h hVar = h.f24725c;
                f fVar2 = f.f24670d;
                return h.F(f.K(objectInput.readInt(), objectInput.readByte(), objectInput.readByte()), j.M(objectInput));
            case 6:
                h hVar2 = h.f24725c;
                f fVar3 = f.f24670d;
                h hVarF = h.F(f.K(objectInput.readInt(), objectInput.readByte(), objectInput.readByte()), j.M(objectInput));
                x xVarL = x.L(objectInput);
                ZoneId zoneId = (ZoneId) a(objectInput.readByte(), objectInput);
                Objects.requireNonNull(hVarF, "localDateTime");
                Objects.requireNonNull(xVarL, "offset");
                Objects.requireNonNull(zoneId, "zone");
                if (!(zoneId instanceof x) || xVarL.equals(zoneId)) {
                    return new a0(hVarF, zoneId, xVarL);
                }
                throw new IllegalArgumentException("ZoneId must match ZoneOffset");
            case 7:
                int i10 = y.f24806d;
                return ZoneId.D(objectInput.readUTF(), false);
            case 8:
                return x.L(objectInput);
            case 9:
                int i11 = q.f24750c;
                return new q(j.M(objectInput), x.L(objectInput));
            case 10:
                int i12 = p.f24747c;
                f fVar4 = f.f24670d;
                return new p(h.F(f.K(objectInput.readInt(), objectInput.readByte(), objectInput.readByte()), j.M(objectInput)), x.L(objectInput));
            case 11:
                int i13 = u.f24792b;
                return u.C(objectInput.readInt());
            case 12:
                int i14 = w.f24796c;
                int i15 = objectInput.readInt();
                byte b11 = objectInput.readByte();
                j$.time.temporal.a.YEAR.s(i15);
                j$.time.temporal.a.MONTH_OF_YEAR.s(b11);
                return new w(i15, b11);
            case 13:
                int i16 = n.f24743c;
                byte b12 = objectInput.readByte();
                byte b13 = objectInput.readByte();
                l lVarF = l.F(b12);
                Objects.requireNonNull(lVarF, "month");
                j$.time.temporal.a.DAY_OF_MONTH.s(b13);
                if (b13 <= lVarF.E()) {
                    return new n(lVarF.getValue(), b13);
                }
                throw new a("Illegal value for DayOfMonth field, value " + ((int) b13) + " is not valid for month " + lVarF.name());
            case 14:
                r rVar = r.f24753d;
                int i17 = objectInput.readInt();
                int i18 = objectInput.readInt();
                int i19 = objectInput.readInt();
                return ((i17 | i18) | i19) == 0 ? r.f24753d : new r(i17, i18, i19);
            default:
                throw new StreamCorruptedException("Unknown serialized type");
        }
    }

    private Object readResolve() {
        return this.f24758b;
    }

    @Override // java.io.Externalizable
    public final void readExternal(ObjectInput objectInput) {
        byte b10 = objectInput.readByte();
        this.f24757a = b10;
        this.f24758b = a(b10, objectInput);
    }

    @Override // java.io.Externalizable
    public final void writeExternal(ObjectOutput objectOutput) throws IOException {
        byte b10 = this.f24757a;
        Object obj = this.f24758b;
        objectOutput.writeByte(b10);
        switch (b10) {
            case 1:
                Duration duration = (Duration) obj;
                objectOutput.writeLong(duration.f24597a);
                objectOutput.writeInt(duration.f24598b);
                return;
            case 2:
                Instant instant = (Instant) obj;
                objectOutput.writeLong(instant.f24600a);
                objectOutput.writeInt(instant.f24601b);
                return;
            case 3:
                f fVar = (f) obj;
                objectOutput.writeInt(fVar.f24672a);
                objectOutput.writeByte(fVar.f24673b);
                objectOutput.writeByte(fVar.f24674c);
                return;
            case 4:
                ((j) obj).R(objectOutput);
                return;
            case 5:
                h hVar = (h) obj;
                f fVar2 = hVar.f24727a;
                objectOutput.writeInt(fVar2.f24672a);
                objectOutput.writeByte(fVar2.f24673b);
                objectOutput.writeByte(fVar2.f24674c);
                hVar.f24728b.R(objectOutput);
                return;
            case 6:
                a0 a0Var = (a0) obj;
                h hVar2 = a0Var.f24603a;
                f fVar3 = hVar2.f24727a;
                objectOutput.writeInt(fVar3.f24672a);
                objectOutput.writeByte(fVar3.f24673b);
                objectOutput.writeByte(fVar3.f24674c);
                hVar2.f24728b.R(objectOutput);
                a0Var.f24604b.M(objectOutput);
                a0Var.f24605c.G(objectOutput);
                return;
            case 7:
                objectOutput.writeUTF(((y) obj).f24807b);
                return;
            case 8:
                ((x) obj).M(objectOutput);
                return;
            case 9:
                q qVar = (q) obj;
                qVar.f24751a.R(objectOutput);
                qVar.f24752b.M(objectOutput);
                return;
            case 10:
                p pVar = (p) obj;
                h hVar3 = pVar.f24748a;
                f fVar4 = hVar3.f24727a;
                objectOutput.writeInt(fVar4.f24672a);
                objectOutput.writeByte(fVar4.f24673b);
                objectOutput.writeByte(fVar4.f24674c);
                hVar3.f24728b.R(objectOutput);
                pVar.f24749b.M(objectOutput);
                return;
            case 11:
                objectOutput.writeInt(((u) obj).f24793a);
                return;
            case 12:
                w wVar = (w) obj;
                objectOutput.writeInt(wVar.f24797a);
                objectOutput.writeByte(wVar.f24798b);
                return;
            case 13:
                n nVar = (n) obj;
                objectOutput.writeByte(nVar.f24744a);
                objectOutput.writeByte(nVar.f24745b);
                return;
            case 14:
                r rVar = (r) obj;
                objectOutput.writeInt(rVar.f24754a);
                objectOutput.writeInt(rVar.f24755b);
                objectOutput.writeInt(rVar.f24756c);
                return;
            default:
                throw new InvalidClassException("Unknown serialized type");
        }
    }
}
