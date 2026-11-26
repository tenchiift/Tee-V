package le;

import j$.util.DesugarCollections;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public final class o extends h {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Logger f27828f = Logger.getLogger(o.class.getName());

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final de.a f27829c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte[] f27830d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List<u.b> f27831e;

    public o(de.a aVar, ArrayList arrayList) {
        this.f27829c = aVar;
        this.f27831e = DesugarCollections.unmodifiableList(arrayList);
        this.f27830d = c(arrayList);
    }

    public static byte[] c(ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList(arrayList.size());
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            arrayList2.add(Integer.valueOf(((u.b) obj).f27874a));
        }
        Collections.sort(arrayList2);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
        try {
            int size2 = arrayList2.size();
            byte[] bArr = null;
            int iIntValue = -1;
            while (i10 < size2) {
                Object obj2 = arrayList2.get(i10);
                i10++;
                Integer num = (Integer) obj2;
                if (iIntValue == -1 || (num.intValue() >> 8) != iIntValue) {
                    if (iIntValue != -1) {
                        e(bArr, dataOutputStream);
                    }
                    iIntValue = num.intValue() >> 8;
                    dataOutputStream.writeByte(iIntValue);
                    bArr = new byte[32];
                }
                int iIntValue2 = (num.intValue() >> 3) % 32;
                bArr[iIntValue2] = (byte) (((byte) (128 >> (num.intValue() % 8))) | bArr[iIntValue2]);
            }
            if (iIntValue != -1) {
                e(bArr, dataOutputStream);
            }
            return byteArrayOutputStream.toByteArray();
        } catch (IOException e10) {
            throw new RuntimeException(e10);
        }
    }

    public static ArrayList d(byte[] bArr) throws IOException {
        DataInputStream dataInputStream = new DataInputStream(new ByteArrayInputStream(bArr));
        ArrayList arrayList = new ArrayList();
        int i10 = 0;
        while (bArr.length > i10) {
            int unsignedByte = dataInputStream.readUnsignedByte();
            int unsignedByte2 = dataInputStream.readUnsignedByte();
            for (int i11 = 0; i11 < unsignedByte2; i11++) {
                int unsignedByte3 = dataInputStream.readUnsignedByte();
                for (int i12 = 0; i12 < 8; i12++) {
                    if (((unsignedByte3 >> i12) & 1) > 0) {
                        int i13 = (7 - i12) + (i11 * 8) + (unsignedByte << 8);
                        u.b bVarA = u.b.a(i13);
                        if (bVarA == u.b.UNKNOWN) {
                            f27828f.warning("Skipping unknown type in type bitmap: " + i13);
                        } else {
                            arrayList.add(bVarA);
                        }
                    }
                }
            }
            i10 += unsignedByte2 + 2;
        }
        return arrayList;
    }

    public static void e(byte[] bArr, DataOutputStream dataOutputStream) throws IOException {
        int i10 = 0;
        for (int i11 = 0; i11 < bArr.length; i11++) {
            if (bArr[i11] != 0) {
                i10 = i11 + 1;
            }
        }
        dataOutputStream.writeByte(i10);
        for (int i12 = 0; i12 < i10; i12++) {
            dataOutputStream.writeByte(bArr[i12]);
        }
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        this.f27829c.z(dataOutputStream);
        dataOutputStream.write(this.f27830d);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append((CharSequence) this.f27829c);
        sb2.append('.');
        for (u.b bVar : this.f27831e) {
            sb2.append(' ');
            sb2.append(bVar);
        }
        return sb2.toString();
    }
}
