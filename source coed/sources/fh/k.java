package fh;

import android.annotation.SuppressLint;
import android.content.pm.Signature;
import android.util.Base64;
import android.util.SparseArray;
import defpackage.nl;
import java.security.MessageDigest;
import vh.h1;

/* JADX INFO: loaded from: classes4.dex */
public final class k implements Runnable {
    @Override // java.lang.Runnable
    @SuppressLint({"PackageManagerGetSignatures"})
    public final void run() {
        int i10;
        String[] strArr = xa.k.f36809a;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        studio.scillarium.ottnavigator.b.a.a().getClass();
        if (studio.scillarium.ottnavigator.b.a.a().l()) {
            h1.f35887a.getClass();
            if (h1.f35888b == -1) {
                return;
            }
            studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
            Signature[] signatureArr = bVarA.getPackageManager().getPackageInfo(bVarA.getPackageName(), 64).signatures;
            int i11 = 0;
            if (signatureArr == null) {
                signatureArr = new Signature[0];
            }
            if (signatureArr.length > 0) {
                Signature signature = signatureArr[0];
                MessageDigest messageDigest = MessageDigest.getInstance(ah.a.f(29523605192704L, strArr));
                cc.n nVar = ag.g0.f588c;
                xa.k.a(29540785061888L);
                messageDigest.update(signature.toByteArray());
                i10 = a4.b.i(Base64.encodeToString(messageDigest.digest(), 0), studio.scillarium.ottnavigator.b.a.a().j()) * 13;
            } else {
                i10 = 0;
            }
            MessageDigest messageDigest2 = MessageDigest.getInstance(ah.a.f(29592324669440L, strArr));
            ag.x<SparseArray<String>> xVar = lg.a.f27900a;
            nl nlVar = nl.f29247a;
            byte[] bArrE = nlVar.e();
            if (bArrE != null) {
                cc.n nVar2 = ag.g0.f588c;
                xa.k.a(29609504538624L);
                messageDigest2.update(bArrE);
                i11 = a4.b.i(Base64.encodeToString(messageDigest2.digest(), 0), studio.scillarium.ottnavigator.b.a.a().j()) * 13;
            }
            if (i10 - i11 != 0) {
                cc.n nVar3 = ag.g0.f588c;
                xa.k.a(29661044146176L);
                if (i11 != 0) {
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar4 = vh.p.f35950a;
                        vh.p.a();
                    }
                    nlVar.l();
                    lg.a.f27901b = true;
                }
            }
        }
    }
}
