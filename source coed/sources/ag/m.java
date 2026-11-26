package ag;

import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final oe.m f608a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final oe.m f609b;

    public static final /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f610a;

        static {
            int[] iArr = new int[oe.b.values().length];
            try {
                oe.b bVar = oe.b.f29808b;
                iArr[4] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                oe.b bVar2 = oe.b.f29808b;
                iArr[7] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                oe.b bVar3 = oe.b.f29808b;
                iArr[8] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                oe.b bVar4 = oe.b.f29808b;
                iArr[9] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            f610a = iArr;
        }
    }

    public m(oe.m mVar) {
        this.f608a = mVar;
        this.f609b = mVar;
    }

    public final ArrayList a(pc.a aVar) throws IOException {
        oe.m mVar = this.f608a;
        if (mVar.d() == oe.b.f29812f) {
            mVar.D();
            return null;
        }
        int iR = mVar.r();
        ArrayList arrayList = new ArrayList(iR);
        for (int i10 = 0; i10 < iR; i10++) {
            arrayList.add(aVar.invoke());
        }
        return arrayList;
    }

    public final ArrayList b() throws IOException {
        oe.m mVar = this.f608a;
        if (mVar.d() == oe.b.f29812f) {
            mVar.D();
            return null;
        }
        int iR = mVar.r();
        ArrayList arrayList = new ArrayList(iR);
        for (int i10 = 0; i10 < iR; i10++) {
            String strC = c();
            if (strC == null) {
                strC = "";
            }
            arrayList.add(strC);
        }
        return arrayList;
    }

    public final String c() throws IOException {
        oe.m mVar = this.f608a;
        oe.b bVarD = mVar.d();
        int i10 = bVarD == null ? -1 : a.f610a[bVarD.ordinal()];
        if (i10 == 1) {
            mVar.D();
            return null;
        }
        if (i10 != 2 && i10 != 3 && i10 != 4) {
            return mVar.G();
        }
        int iS = mVar.s();
        mVar.getClass();
        byte[] bArr = new byte[iS];
        mVar.p(bArr);
        return new String(bArr, xc.a.f36811b);
    }
}
