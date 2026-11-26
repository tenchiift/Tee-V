package z5;

import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.dvbsi.AppInfoTable;
import d7.w;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.ArrayList;
import k7.c;
import y5.b;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {
    @Override // k7.c
    public final Metadata i(b bVar, ByteBuffer byteBuffer) {
        if (byteBuffer.get() == 116) {
            w wVar = new w(byteBuffer.array(), byteBuffer.limit());
            wVar.l(12);
            int iD = (wVar.d() + wVar.f(12)) - 4;
            wVar.l(44);
            wVar.m(wVar.f(12));
            wVar.l(16);
            ArrayList arrayList = new ArrayList();
            while (wVar.d() < iD) {
                wVar.l(48);
                int iF = wVar.f(8);
                wVar.l(4);
                int iD2 = wVar.d() + wVar.f(12);
                String str = null;
                String str2 = null;
                while (wVar.d() < iD2) {
                    int iF2 = wVar.f(8);
                    int iF3 = wVar.f(8);
                    int iD3 = wVar.d() + iF3;
                    if (iF2 == 2) {
                        int iF4 = wVar.f(16);
                        wVar.l(8);
                        if (iF4 == 3) {
                            while (wVar.d() < iD3) {
                                int iF5 = wVar.f(8);
                                Charset charset = p9.c.f30911a;
                                byte[] bArr = new byte[iF5];
                                wVar.h(iF5, bArr);
                                str = new String(bArr, charset);
                                int iF6 = wVar.f(8);
                                for (int i10 = 0; i10 < iF6; i10++) {
                                    wVar.m(wVar.f(8));
                                }
                            }
                        }
                    } else if (iF2 == 21) {
                        Charset charset2 = p9.c.f30911a;
                        byte[] bArr2 = new byte[iF3];
                        wVar.h(iF3, bArr2);
                        str2 = new String(bArr2, charset2);
                    }
                    wVar.j(iD3 * 8);
                }
                wVar.j(iD2 * 8);
                if (str != null && str2 != null) {
                    arrayList.add(new AppInfoTable(iF, str.concat(str2)));
                }
            }
            if (!arrayList.isEmpty()) {
                return new Metadata(arrayList);
            }
        }
        return null;
    }
}
