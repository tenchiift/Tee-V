package j$.time.zone;

import j$.time.x;
import java.io.DataInput;
import java.io.DataOutput;
import java.io.Externalizable;
import java.io.IOException;
import java.io.InvalidClassException;
import java.io.ObjectInput;
import java.io.ObjectOutput;
import java.io.StreamCorruptedException;
import java.util.TimeZone;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements Externalizable {
    private static final long serialVersionUID = -8885321777449118786L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte f24810a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24811b;

    public a() {
    }

    public a(byte b10, Object obj) {
        this.f24810a = b10;
        this.f24811b = obj;
    }

    public static long a(DataInput dataInput) {
        int i10 = dataInput.readByte() & 255;
        if (i10 == 255) {
            return dataInput.readLong();
        }
        return (((long) (((i10 << 16) + ((dataInput.readByte() & 255) << 8)) + (dataInput.readByte() & 255))) * 900) - 4575744000L;
    }

    public static x b(DataInput dataInput) throws IOException {
        byte b10 = dataInput.readByte();
        return b10 == 127 ? x.J(dataInput.readInt()) : x.J(b10 * 900);
    }

    public static void c(long j, DataOutput dataOutput) throws IOException {
        if (j < -4575744000L || j >= 10413792000L || j % 900 != 0) {
            dataOutput.writeByte(SnappyFramed.STREAM_IDENTIFIER_FLAG);
            dataOutput.writeLong(j);
        } else {
            int i10 = (int) ((j + 4575744000L) / 900);
            dataOutput.writeByte((i10 >>> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            dataOutput.writeByte((i10 >>> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            dataOutput.writeByte(i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        }
    }

    public static void d(x xVar, DataOutput dataOutput) throws IOException {
        int i10 = xVar.f24804b;
        int i11 = i10 % 900 == 0 ? i10 / 900 : 127;
        dataOutput.writeByte(i11);
        if (i11 == 127) {
            dataOutput.writeInt(i10);
        }
    }

    private Object readResolve() {
        return this.f24811b;
    }

    @Override // java.io.Externalizable
    public final void readExternal(ObjectInput objectInput) throws IOException {
        Object fVar;
        byte b10 = objectInput.readByte();
        this.f24810a = b10;
        if (b10 == 1) {
            long[] jArr = f.f24828i;
            int i10 = objectInput.readInt();
            long[] jArr2 = i10 == 0 ? jArr : new long[i10];
            for (int i11 = 0; i11 < i10; i11++) {
                jArr2[i11] = a(objectInput);
            }
            int i12 = i10 + 1;
            x[] xVarArr = new x[i12];
            for (int i13 = 0; i13 < i12; i13++) {
                xVarArr[i13] = b(objectInput);
            }
            int i14 = objectInput.readInt();
            if (i14 != 0) {
                jArr = new long[i14];
            }
            long[] jArr3 = jArr;
            for (int i15 = 0; i15 < i14; i15++) {
                jArr3[i15] = a(objectInput);
            }
            int i16 = i14 + 1;
            x[] xVarArr2 = new x[i16];
            for (int i17 = 0; i17 < i16; i17++) {
                xVarArr2[i17] = b(objectInput);
            }
            int i18 = objectInput.readByte();
            e[] eVarArr = i18 == 0 ? f.j : new e[i18];
            for (int i19 = 0; i19 < i18; i19++) {
                eVarArr[i19] = e.a(objectInput);
            }
            fVar = new f(jArr2, xVarArr, jArr3, xVarArr2, eVarArr);
        } else if (b10 == 2) {
            int i20 = b.f24812e;
            long jA = a(objectInput);
            x xVarB = b(objectInput);
            x xVarB2 = b(objectInput);
            if (xVarB.equals(xVarB2)) {
                throw new IllegalArgumentException("Offsets must not be equal");
            }
            fVar = new b(jA, xVarB, xVarB2);
        } else if (b10 == 3) {
            fVar = e.a(objectInput);
        } else {
            if (b10 != 100) {
                throw new StreamCorruptedException("Unknown serialized type");
            }
            fVar = new f(TimeZone.getTimeZone(objectInput.readUTF()));
        }
        this.f24811b = fVar;
    }

    @Override // java.io.Externalizable
    public final void writeExternal(ObjectOutput objectOutput) throws IOException {
        byte b10 = this.f24810a;
        Object obj = this.f24811b;
        objectOutput.writeByte(b10);
        if (b10 != 1) {
            if (b10 == 2) {
                b bVar = (b) obj;
                c(bVar.f24813a, objectOutput);
                d(bVar.f24815c, objectOutput);
                d(bVar.f24816d, objectOutput);
                return;
            }
            if (b10 == 3) {
                ((e) obj).b(objectOutput);
                return;
            } else {
                if (b10 != 100) {
                    throw new InvalidClassException("Unknown serialized type");
                }
                objectOutput.writeUTF(((f) obj).f24837g.getID());
                return;
            }
        }
        f fVar = (f) obj;
        objectOutput.writeInt(fVar.f24831a.length);
        for (long j : fVar.f24831a) {
            c(j, objectOutput);
        }
        for (x xVar : fVar.f24832b) {
            d(xVar, objectOutput);
        }
        objectOutput.writeInt(fVar.f24833c.length);
        for (long j10 : fVar.f24833c) {
            c(j10, objectOutput);
        }
        for (x xVar2 : fVar.f24835e) {
            d(xVar2, objectOutput);
        }
        objectOutput.writeByte(fVar.f24836f.length);
        for (e eVar : fVar.f24836f) {
            eVar.b(objectOutput);
        }
    }
}
