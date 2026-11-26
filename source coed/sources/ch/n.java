package ch;

import ag.g0;
import android.app.Activity;
import android.util.JsonReader;
import cc.r;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import jh.a0;
import og.v;
import oh.h3;
import oh.z2;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5960a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5961b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5962c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f5963d;

    public /* synthetic */ n(Object obj, Object obj2, Object obj3, int i10) {
        this.f5960a = i10;
        this.f5961b = obj;
        this.f5962c = obj2;
        this.f5963d = obj3;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0094  */
    @Override // pc.l
    public final Object invoke(Object obj) throws NoSuchAlgorithmException, IOException {
        int i10 = this.f5960a;
        int i11 = 1;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f5963d;
        Object obj3 = this.f5962c;
        Object obj4 = this.f5961b;
        switch (i10) {
            case 0:
                dh.b bVar = (dh.b) obj3;
                dh.a aVar = (dh.a) obj2;
                ah.a.f(145182779506688L, strArr);
                MessageDigest messageDigest = MessageDigest.getInstance(ah.a.f(145204254343168L, strArr));
                byte[] bytes = a9.a.e("as", ah.a.f(145221434212352L, strArr).replace('^', '$'), "2k", (String) obj4).getBytes(xc.a.f36811b);
                ah.a.f(145251498983424L, strArr);
                String strZ = dc.k.z(messageDigest.digest(bytes), ah.a.f(145311628525568L, strArr), new cg.f(i11));
                String str = ((o.a) obj).f5965b;
                if (!kotlin.jvm.internal.l.a(str, strZ)) {
                    if (xc.l.w(str, ah.a.f(145315923492864L, strArr), false)) {
                        Integer numN = xc.k.n(10, xc.o.r0(10, xc.n.d0(str, ah.a.f(145328808394752L, strArr))));
                        int iIntValue = numN != null ? numN.intValue() : 0;
                        cc.n nVar = g0.f588c;
                        if (iIntValue > ((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000)))) {
                            bVar.invoke();
                        }
                    }
                    aVar.invoke();
                } else {
                    bVar.invoke();
                }
                break;
            case 1:
                a0 a0Var = (a0) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                a0.c cVar = (a0.c) obj2;
                String strA = a0.a((String) obj, jsonReader);
                if (strA != null) {
                    int iHashCode = strA.hashCode();
                    if (iHashCode != 3141) {
                        if (iHashCode != 3226745) {
                            if (iHashCode == 3373707 && strA.equals("name")) {
                                cc.n nVar2 = ag.k.f605a;
                                cVar.f25865b = xc.n.l0(ag.k.b(jsonReader, strA, a0Var.f25837k)).toString();
                            } else {
                                cc.n nVar3 = g0.f588c;
                                jsonReader.skipValue();
                            }
                        } else if (strA.equals("icon")) {
                            cc.n nVar4 = ag.k.f605a;
                            cVar.f25866c = xc.n.l0(ag.k.b(jsonReader, strA, a0Var.f25837k)).toString();
                        } else {
                            cc.n nVar5 = g0.f588c;
                            jsonReader.skipValue();
                        }
                    } else if (strA.equals("bg")) {
                        cc.n nVar6 = ag.k.f605a;
                        cVar.f25867d = xc.n.l0(ag.k.b(jsonReader, strA, a0Var.f25837k)).toString();
                    } else {
                        cc.n nVar7 = g0.f588c;
                        jsonReader.skipValue();
                    }
                }
                break;
            default:
                ah.a.f(131112466644992L, strArr);
                new sh.a((og.a0.a) obj, (v) obj4, new z2((h3) obj2, i11), 2).m((Activity) obj3);
                break;
        }
        return r.f5602a;
    }
}
