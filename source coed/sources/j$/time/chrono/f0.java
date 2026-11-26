package j$.time.chrono;

import j$.time.ZoneId;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.Externalizable;
import java.io.IOException;
import java.io.InvalidClassException;
import java.io.ObjectInput;
import java.io.ObjectOutput;
import java.io.StreamCorruptedException;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 implements Externalizable {
    private static final long serialVersionUID = -6103370247208168577L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte f24617a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24618b;

    public f0() {
    }

    public f0(byte b10, Object obj) {
        this.f24617a = b10;
        this.f24618b = obj;
    }

    private Object readResolve() {
        return this.f24618b;
    }

    @Override // java.io.Externalizable
    public final void readExternal(ObjectInput objectInput) throws IOException {
        Object objD;
        byte b10 = objectInput.readByte();
        this.f24617a = b10;
        switch (b10) {
            case 1:
                ConcurrentHashMap concurrentHashMap = a.f24608a;
                objD = j$.com.android.tools.r8.a.D(objectInput.readUTF());
                break;
            case 2:
                objD = ((b) objectInput.readObject()).y((j$.time.j) objectInput.readObject());
                break;
            case 3:
                objD = ((e) objectInput.readObject()).m((j$.time.x) objectInput.readObject()).r((ZoneId) objectInput.readObject());
                break;
            case 4:
                j$.time.f fVar = y.f24657d;
                int i10 = objectInput.readInt();
                byte b11 = objectInput.readByte();
                byte b12 = objectInput.readByte();
                w.f24655c.getClass();
                objD = new y(j$.time.f.K(i10, b11, b12));
                break;
            case 5:
                z zVar = z.f24661d;
                objD = z.q(objectInput.readByte());
                break;
            case 6:
                p pVar = (p) objectInput.readObject();
                int i11 = objectInput.readInt();
                byte b13 = objectInput.readByte();
                byte b14 = objectInput.readByte();
                pVar.getClass();
                objD = new r(pVar, i11, b13, b14);
                break;
            case 7:
                int i12 = objectInput.readInt();
                byte b15 = objectInput.readByte();
                byte b16 = objectInput.readByte();
                b0.f24611c.getClass();
                objD = new d0(j$.time.f.K(i12 + 1911, b15, b16));
                break;
            case 8:
                int i13 = objectInput.readInt();
                byte b17 = objectInput.readByte();
                byte b18 = objectInput.readByte();
                h0.f24627c.getClass();
                objD = new j0(j$.time.f.K(i13 - 543, b17, b18));
                break;
            case 9:
                int i14 = h.f24622e;
                objD = new h(j$.com.android.tools.r8.a.D(objectInput.readUTF()), objectInput.readInt(), objectInput.readInt(), objectInput.readInt());
                break;
            default:
                throw new StreamCorruptedException("Unknown serialized type");
        }
        this.f24618b = objD;
    }

    @Override // java.io.Externalizable
    public final void writeExternal(ObjectOutput objectOutput) throws IOException {
        byte b10 = this.f24617a;
        Object obj = this.f24618b;
        objectOutput.writeByte(b10);
        switch (b10) {
            case 1:
                objectOutput.writeUTF(((a) obj).h());
                return;
            case 2:
                g gVar = (g) obj;
                objectOutput.writeObject(gVar.f24619a);
                objectOutput.writeObject(gVar.f24620b);
                return;
            case 3:
                l lVar = (l) obj;
                objectOutput.writeObject(lVar.f24633a);
                objectOutput.writeObject(lVar.f24634b);
                objectOutput.writeObject(lVar.f24635c);
                return;
            case 4:
                y yVar = (y) obj;
                yVar.getClass();
                objectOutput.writeInt(j$.time.temporal.r.a(yVar, j$.time.temporal.a.YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(yVar, j$.time.temporal.a.MONTH_OF_YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(yVar, j$.time.temporal.a.DAY_OF_MONTH));
                return;
            case 5:
                objectOutput.writeByte(((z) obj).f24663a);
                return;
            case 6:
                r rVar = (r) obj;
                objectOutput.writeObject(rVar.f24647a);
                objectOutput.writeInt(j$.time.temporal.r.a(rVar, j$.time.temporal.a.YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(rVar, j$.time.temporal.a.MONTH_OF_YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(rVar, j$.time.temporal.a.DAY_OF_MONTH));
                return;
            case 7:
                d0 d0Var = (d0) obj;
                d0Var.getClass();
                objectOutput.writeInt(j$.time.temporal.r.a(d0Var, j$.time.temporal.a.YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(d0Var, j$.time.temporal.a.MONTH_OF_YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(d0Var, j$.time.temporal.a.DAY_OF_MONTH));
                return;
            case 8:
                j0 j0Var = (j0) obj;
                j0Var.getClass();
                objectOutput.writeInt(j$.time.temporal.r.a(j0Var, j$.time.temporal.a.YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(j0Var, j$.time.temporal.a.MONTH_OF_YEAR));
                objectOutput.writeByte(j$.time.temporal.r.a(j0Var, j$.time.temporal.a.DAY_OF_MONTH));
                return;
            case 9:
                h hVar = (h) obj;
                objectOutput.writeUTF(hVar.f24623a.h());
                objectOutput.writeInt(hVar.f24624b);
                objectOutput.writeInt(hVar.f24625c);
                objectOutput.writeInt(hVar.f24626d);
                return;
            default:
                throw new InvalidClassException("Unknown serialized type");
        }
    }
}
