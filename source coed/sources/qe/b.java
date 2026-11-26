package qe;

import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class b implements l, k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f31650a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f31651b;

    public b(long j, byte[] bArr) throws y {
        this.f31650a = j;
        if (bArr.length == 0) {
            this.f31651b = 0;
            return;
        }
        if (bArr.length != 4) {
            throw new y("Unsupported BCJ filter properties");
        }
        int i10 = 0;
        for (int i11 = 0; i11 < 4; i11++) {
            i10 |= (bArr[i11] & 255) << (i11 * 8);
        }
        this.f31651b = i10;
    }

    @Override // qe.l
    public final int b() {
        int i10 = v.j;
        return 5;
    }

    @Override // qe.k
    public final boolean c() {
        return true;
    }

    @Override // qe.l
    public final InputStream d(InputStream inputStream, a aVar) {
        ye.f fVar;
        int i10 = this.f31651b;
        long j = this.f31650a;
        if (j == 4) {
            ye.g gVar = new ye.g();
            gVar.f37200b = 0;
            gVar.f37199a = i10 + 5;
            fVar = gVar;
        } else if (j == 5) {
            c4.c cVar = new c4.c();
            cVar.f4748a = i10;
            fVar = cVar;
        } else if (j == 6) {
            ye.d dVar = new ye.d();
            dVar.f37195a = i10;
            fVar = dVar;
        } else if (j == 7) {
            ye.b bVar = new ye.b();
            bVar.f37192a = i10 + 8;
            fVar = bVar;
        } else if (j == 8) {
            ye.c cVar2 = new ye.c();
            cVar2.f37193a = i10 + 4;
            fVar = cVar2;
        } else if (j == 9) {
            ye.e eVar = new ye.e();
            eVar.f37196a = i10;
            fVar = eVar;
        } else if (j == 10) {
            ye.a aVar2 = new ye.a();
            aVar2.f37191a = i10;
            fVar = aVar2;
        } else if (j == 11) {
            we.g gVar2 = new we.g();
            gVar2.f36386a = i10;
            fVar = gVar2;
        } else {
            fVar = null;
        }
        return new v(inputStream, fVar);
    }

    @Override // qe.k
    public final boolean e() {
        return false;
    }

    @Override // qe.k
    public final boolean f() {
        return false;
    }
}
