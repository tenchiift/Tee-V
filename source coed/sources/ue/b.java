package ue;

import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.zip.CRC32;
import java.util.zip.CheckedOutputStream;
import qe.b0;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList<d> f34778f;

    public b() {
        super(new b0("XZ Stream or its Index has grown too big"));
        this.f34778f = new ArrayList<>();
    }

    @Override // ue.a
    public final void a(long j, long j10) throws b0 {
        super.a(j, j10);
        this.f34778f.add(new d(j, j10));
    }

    public final void b(OutputStream outputStream) throws IOException {
        CRC32 crc32 = new CRC32();
        CheckedOutputStream checkedOutputStream = new CheckedOutputStream(outputStream, crc32);
        checkedOutputStream.write(0);
        se.b.s(checkedOutputStream, this.f34777e);
        ArrayList<d> arrayList = this.f34778f;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            d dVar = arrayList.get(i10);
            i10++;
            d dVar2 = dVar;
            se.b.s(checkedOutputStream, dVar2.f34780a);
            se.b.s(checkedOutputStream, dVar2.f34781b);
        }
        for (int iN = (int) (3 & (4 - ((((long) (a8.d.n(this.f34777e) + 1)) + this.f34776d) + 4))); iN > 0; iN--) {
            checkedOutputStream.write(0);
        }
        long value = crc32.getValue();
        for (int i11 = 0; i11 < 4; i11++) {
            outputStream.write((byte) (value >>> (i11 * 8)));
        }
    }
}
