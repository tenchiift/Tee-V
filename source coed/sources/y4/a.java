package y4;

import b5.m;
import u4.e;
import u4.f;

/* JADX INFO: loaded from: classes.dex */
public final class a implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f37076a = new m();

    @Override // u4.f
    public final boolean a(String str) {
        return "application/x-quicktime-tx3g".equals(str);
    }

    @Override // u4.f
    public final e b(int i10, byte[] bArr) {
        m mVar = this.f37076a;
        mVar.u(i10, bArr);
        int iS = mVar.s();
        return iS == 0 ? b.f37077b : new b(new u4.b(mVar.k(iS)));
    }
}
