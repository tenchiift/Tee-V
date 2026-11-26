package vh;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.Signature;
import android.util.Base64;
import java.io.BufferedReader;
import java.io.StringReader;
import java.security.MessageDigest;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class h1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final h1 f35887a = new h1();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile int f35888b;

    static {
        cc.n nVar = ag.g0.f588c;
        f35888b = (int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000));
    }

    @SuppressLint({"PackageManagerGetSignatures"})
    public static boolean a(Context context, int[] iArr) {
        if (f35888b != -1 && iArr.length != 0) {
            int i10 = iArr[0];
            try {
                PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 64);
                ArrayList arrayList = new ArrayList();
                Signature[] signatureArr = packageInfo.signatures;
                if (signatureArr == null) {
                    signatureArr = new Signature[0];
                }
                for (Signature signature : signatureArr) {
                    MessageDigest messageDigest = MessageDigest.getInstance((String) f1.f35846a.getValue());
                    messageDigest.update(signature.toByteArray());
                    String strEncodeToString = Base64.encodeToString(messageDigest.digest(), 0);
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    int i11 = a4.b.i(strEncodeToString, studio.scillarium.ottnavigator.b.a.a().j());
                    if (i10 == i11) {
                        arrayList.add(Integer.valueOf(i11));
                    }
                }
                if (arrayList.size() != 1) {
                    return false;
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return false;
            }
        }
        return true;
    }

    @SuppressLint({"PackageManagerGetSignatures"})
    public static void b(Context context) {
        if (f35888b == -1) {
            return;
        }
        PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 64);
        ArrayList arrayList = new ArrayList();
        Signature[] signatureArr = packageInfo.signatures;
        if (signatureArr == null) {
            signatureArr = new Signature[0];
        }
        for (Signature signature : signatureArr) {
            MessageDigest messageDigest = MessageDigest.getInstance((String) f1.f35846a.getValue());
            messageDigest.update(signature.toByteArray());
            String strEncodeToString = Base64.encodeToString(messageDigest.digest(), 0);
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            arrayList.add(new cc.j(strEncodeToString, Integer.valueOf(a4.b.i(strEncodeToString, studio.scillarium.ottnavigator.b.a.a().j()))));
        }
        androidx.appcompat.app.g.a aVar = new androidx.appcompat.app.g.a(context);
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        aVar.f1419a.f1289f = studio.scillarium.ottnavigator.b.a.a().f();
        aVar.f1419a.f1289f = dc.s.h0(arrayList, "\n", null, null, new sh.h1(6), 30);
        aVar.setNegativeButton(R.string.btn_close, new g1()).create().show();
    }

    public static kh.b c(StringReader stringReader) {
        return new kh.b(stringReader, false);
    }

    public static kh.b d(h1 h1Var, BufferedReader bufferedReader) {
        h1Var.getClass();
        return new kh.b(bufferedReader, true);
    }
}
