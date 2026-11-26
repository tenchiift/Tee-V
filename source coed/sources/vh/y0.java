package vh;

import android.net.Uri;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final y0 f36030a = new y0();

    /* JADX WARN: Code duplicated, block: B:6:0x0025  */
    public static void a(boolean z10, jg.u uVar) {
        Map<String, String> map;
        cg.l lVar = cg.l.f5874k;
        lVar.getClass();
        String str = null;
        cg.w wVarB = cg.k.b(lVar, null);
        if (wVarB != null) {
            cc.n nVar = ag.g0.f588c;
            if (androidx.appcompat.app.q.b(3, ((long) wVarB.f5917a) * 1000) < System.currentTimeMillis() + ag.g0.f586a) {
                wVarB = null;
            }
        } else {
            wVarB = null;
        }
        if (wVarB != null && (map = wVarB.f5919c) != null) {
            str = map.get(ah.a.f(12060268167168L, xa.k.f36809a));
        }
        if (str != null) {
            CopyOnWriteArrayList<ah.d1.a> copyOnWriteArrayList = ah.d1.f732a;
            ah.d1.b(new jg.f(str, wVarB));
        }
        if (str == null || z10) {
            ag.g0.d(new ag.i(wVarB, str, uVar, 9));
        }
    }

    public static String c(y0 y0Var, String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(11901354377216L, strArr);
        return xc.n.y(str, ah.a.f(11918534246400L, strArr), false) ? str : androidx.appcompat.widget.y.e(et.f14871a, str);
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0052  */
    /* JADX WARN: Type inference failed for: r10v1, types: [java.lang.Object, java.util.List] */
    public static String d(og.a0.a aVar, String str, String str2, int i10) {
        Integer numValueOf;
        boolean z10;
        Integer numN;
        y0 y0Var = f36030a;
        String strB = (i10 & 2) != 0 ? null : str;
        String str3 = (i10 & 4) != 0 ? null : str2;
        boolean z11 = (i10 & 8) == 0;
        String[] strArr = xa.k.f36809a;
        ah.a.f(12395275616256L, strArr);
        if (z11) {
            String strH0 = xc.n.h0(aVar.f29889d, ' ');
            if (xc.n.J(strH0) || !TextUtils.isDigitsOnly(strH0)) {
                strH0 = null;
            }
            if (strH0 == null || (numN = xc.k.n(10, strH0)) == null) {
                numValueOf = null;
            } else {
                numValueOf = Integer.valueOf(numN.intValue());
            }
        } else {
            numValueOf = null;
        }
        og.a0 a0Var = og.a0.f29882a;
        ?? r10 = og.a0.f29883b;
        if (numValueOf == null) {
            int size = r10.contains(aVar) ? r10.size() - 1 : r10.size();
            ArrayList arrayList = new ArrayList();
            for (Object obj : (Iterable) r10) {
                if (!kotlin.jvm.internal.l.a((og.a0.a) obj, aVar)) {
                    arrayList.add(obj);
                }
            }
            int size2 = arrayList.size();
            int i11 = 0;
            while (i11 < size2) {
                Object obj2 = arrayList.get(i11);
                i11++;
                og.a0.a aVar2 = (og.a0.a) obj2;
                String str4 = aVar2.f29889d;
                int length = str4.length();
                int i12 = 0;
                while (true) {
                    if (i12 >= length) {
                        i12 = -1;
                        break;
                    }
                    if (Character.isDigit(str4.charAt(i12))) {
                        break;
                    }
                    i12++;
                }
                if (i12 == 0) {
                    String strSubstring = aVar2.f29889d;
                    int length2 = strSubstring.length();
                    for (int i13 = 0; i13 < length2; i13++) {
                        if (!Character.isDigit(strSubstring.charAt(i13))) {
                            strSubstring = strSubstring.substring(0, i13);
                            ah.a.f(12403865550848L, strArr);
                            break;
                        }
                    }
                    size = Math.max(size, ag.h0.A(0, strSubstring));
                }
            }
            numValueOf = Integer.valueOf(size + 1);
        }
        if (str3 != null) {
            strB = str3;
        } else if (strB == null) {
            strB = null;
        } else if (strB.length() >= 10) {
            strB = y0Var.f(strB);
        }
        if (strB == null) {
            og.v vVar = aVar.f29896l;
            strB = (vVar != null ? vVar : null).b();
        }
        String str5 = numValueOf + " " + strB;
        Iterable iterable = (Iterable) r10;
        if (!(iterable instanceof Collection) || !((Collection) iterable).isEmpty()) {
            Iterator it = iterable.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z10 = false;
                    break;
                }
                og.a0.a aVar3 = (og.a0.a) it.next();
                if (!kotlin.jvm.internal.l.a(aVar3, aVar) && kotlin.jvm.internal.l.a(aVar3.f29889d, str5)) {
                    z10 = true;
                    break;
                }
            }
        } else {
            z10 = false;
            break;
        }
        if (!z10) {
            return str5;
        }
        sc.d.f32657a.getClass();
        int iT = sc.d.f32658b.t(2, 99);
        StringBuilder sb2 = new StringBuilder();
        sb2.append((Object) str5);
        sb2.append(iT);
        return sb2.toString();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0044 A[PHI: r8
      0x0044: PHI (r8v1 java.lang.String) = (r8v0 java.lang.String), (r8v11 java.lang.String) binds: [B:3:0x0003, B:14:0x0041] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:19:0x0059  */
    /* JADX WARN: Code duplicated, block: B:21:0x005c  */
    /* JADX WARN: Code duplicated, block: B:8:0x0029  */
    public static String e(String str) {
        String strI0;
        Map<String, String> map;
        String[] strArr = xa.k.f36809a;
        if (str == null) {
            cg.l lVar = cg.l.f5874k;
            lVar.getClass();
            cg.w wVarB = cg.k.b(lVar, null);
            if (wVarB != null) {
                cc.n nVar = ag.g0.f588c;
                if (androidx.appcompat.app.q.b(3, ((long) wVarB.f5917a) * 1000) < System.currentTimeMillis() + ag.g0.f586a) {
                    wVarB = null;
                }
            } else {
                wVarB = null;
            }
            str = (wVarB == null || (map = wVarB.f5919c) == null) ? null : map.get(ah.a.f(11948599017472L, strArr));
            if (str != null) {
                strI0 = xc.n.i0(str, ah.a.f(11978663788544L, strArr));
                if (strI0.length() != 2) {
                    strI0 = null;
                }
                if (strI0 != null) {
                    String lowerCase = strI0.toLowerCase(Locale.ROOT);
                    ah.a.f(11987253723136L, strArr);
                    return lowerCase;
                }
            }
        } else {
            strI0 = xc.n.i0(str, ah.a.f(11978663788544L, strArr));
            if (strI0.length() != 2) {
                strI0 = null;
            }
            if (strI0 != null) {
                String lowerCase2 = strI0.toLowerCase(Locale.ROOT);
                ah.a.f(11987253723136L, strArr);
                return lowerCase2;
            }
        }
        return null;
    }

    public final void b(String str, ah.c0 c0Var) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(12695923326976L, strArr);
        ah.a.f(12713103196160L, strArr);
        String host = Uri.parse(c(this, str)).getHost();
        if (host == null || xc.n.J(host)) {
            c0Var.invoke(Boolean.FALSE);
            return;
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = 100;
        ag.g0.c(num.longValue(), new og.h0(12, host, c0Var));
    }

    public final String f(String str) {
        String host = null;
        if (str == null) {
            return null;
        }
        try {
            host = Uri.parse(c(this, str)).getHost();
        } catch (Exception unused) {
        }
        return ag.h0.E(host);
    }
}
