package o3;

import android.util.Log;
import androidx.appcompat.widget.y;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public e f29263a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public s f29264b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f29265c;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f29266a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final EnumC0290b f29267b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f29268c;

        public a(String str, EnumC0290b enumC0290b, String str2) {
            this.f29266a = str;
            this.f29267b = enumC0290b;
            this.f29268c = str2;
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: o3.b$b, reason: collision with other inner class name */
    public static final class EnumC0290b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0290b f29269a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final EnumC0290b f29270b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final EnumC0290b f29271c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final EnumC0290b f29272d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ EnumC0290b[] f29273e;

        static {
            EnumC0290b enumC0290b = new EnumC0290b("EXISTS", 0);
            f29269a = enumC0290b;
            EnumC0290b enumC0290b2 = new EnumC0290b("EQUALS", 1);
            f29270b = enumC0290b2;
            EnumC0290b enumC0290b3 = new EnumC0290b("INCLUDES", 2);
            f29271c = enumC0290b3;
            EnumC0290b enumC0290b4 = new EnumC0290b("DASHMATCH", 3);
            f29272d = enumC0290b4;
            f29273e = new EnumC0290b[]{enumC0290b, enumC0290b2, enumC0290b3, enumC0290b4};
        }

        public EnumC0290b() {
            throw null;
        }

        public static EnumC0290b valueOf(String str) {
            return (EnumC0290b) Enum.valueOf(EnumC0290b.class, str);
        }

        public static EnumC0290b[] values() {
            return (EnumC0290b[]) f29273e.clone();
        }
    }

    public static class c extends o3.j.h {

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final int f29274a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final int f29275b;

            public a(int i10, int i11) {
                this.f29274a = i10;
                this.f29275b = i11;
            }
        }

        public c(String str) {
            super(str.replaceAll("(?s)/\\*.*?\\*/", ""));
        }

        public static int r(int i10) {
            if (i10 >= 48 && i10 <= 57) {
                return i10 - 48;
            }
            if (i10 >= 65 && i10 <= 70) {
                return i10 - 55;
            }
            if (i10 < 97 || i10 > 102) {
                return -1;
            }
            return i10 - 87;
        }

        public final String s() {
            int iR;
            if (f()) {
                return null;
            }
            char cCharAt = this.f29595a.charAt(this.f29596b);
            if (cCharAt != '\'' && cCharAt != '\"') {
                return null;
            }
            StringBuilder sb2 = new StringBuilder();
            this.f29596b++;
            int iIntValue = h().intValue();
            while (iIntValue != -1 && iIntValue != cCharAt) {
                if (iIntValue == 92) {
                    iIntValue = h().intValue();
                    if (iIntValue != -1) {
                        if (iIntValue == 10 || iIntValue == 13 || iIntValue == 12) {
                            iIntValue = h().intValue();
                        } else {
                            int iR2 = r(iIntValue);
                            if (iR2 != -1) {
                                for (int i10 = 1; i10 <= 5 && (iR = r((iIntValue = h().intValue()))) != -1; i10++) {
                                    iR2 = (iR2 * 16) + iR;
                                }
                                sb2.append((char) iR2);
                            }
                        }
                    }
                }
                sb2.append((char) iIntValue);
                iIntValue = h().intValue();
            }
            return sb2.toString();
        }

        public final String t() {
            int i10;
            int i11;
            boolean zF = f();
            String str = this.f29595a;
            if (zF) {
                i11 = this.f29596b;
            } else {
                int i12 = this.f29596b;
                int iCharAt = str.charAt(i12);
                if (iCharAt == 45) {
                    iCharAt = a();
                }
                if ((iCharAt < 65 || iCharAt > 90) && ((iCharAt < 97 || iCharAt > 122) && iCharAt != 95)) {
                    i10 = i12;
                } else {
                    int iA = a();
                    while (true) {
                        if ((iA < 65 || iA > 90) && ((iA < 97 || iA > 122) && !((iA >= 48 && iA <= 57) || iA == 45 || iA == 95))) {
                            break;
                        }
                        iA = a();
                    }
                    i10 = this.f29596b;
                }
                this.f29596b = i12;
                i11 = i10;
            }
            int i13 = this.f29596b;
            if (i11 == i13) {
                return null;
            }
            String strSubstring = str.substring(i13, i11);
            this.f29596b = i11;
            return strSubstring;
        }

        /* JADX WARN: Code duplicated, block: B:125:0x01d8  */
        /* JADX WARN: Code duplicated, block: B:186:0x030d  */
        /* JADX WARN: Code duplicated, block: B:22:0x004c  */
        /* JADX WARN: Code duplicated, block: B:240:0x03de  */
        /* JADX WARN: Code duplicated, block: B:249:0x041d  */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r10v3, types: [o3.b$b] */
        /* JADX WARN: Type inference failed for: r10v58 */
        /* JADX WARN: Type inference failed for: r10v59 */
        /* JADX WARN: Type inference failed for: r11v17 */
        /* JADX WARN: Type inference failed for: r11v18 */
        /* JADX WARN: Type inference failed for: r11v19, types: [java.util.ArrayList] */
        /* JADX WARN: Type inference failed for: r11v22 */
        /* JADX WARN: Type inference failed for: r11v23 */
        /* JADX WARN: Type inference failed for: r6v1 */
        /* JADX WARN: Type inference failed for: r6v10 */
        /* JADX WARN: Type inference failed for: r6v2, types: [o3.b$d] */
        /* JADX WARN: Type inference failed for: r6v9 */
        /* JADX WARN: Type inference failed for: r7v18 */
        /* JADX WARN: Type inference failed for: r7v22, types: [o3.b$c$a] */
        /* JADX WARN: Type inference failed for: r7v24 */
        /* JADX WARN: Type inference failed for: r7v30 */
        /* JADX WARN: Type inference failed for: r8v10, types: [o3.b$r] */
        /* JADX WARN: Type inference failed for: r8v11 */
        /* JADX WARN: Type inference failed for: r8v12, types: [o3.b$r] */
        /* JADX WARN: Type inference failed for: r8v13, types: [o3.b$r] */
        /* JADX WARN: Type inference failed for: r8v14, types: [o3.b$r] */
        /* JADX WARN: Type inference failed for: r8v15, types: [o3.b$r] */
        /* JADX WARN: Type inference failed for: r8v16, types: [o3.b$r] */
        /* JADX WARN: Type inference failed for: r8v19 */
        /* JADX WARN: Type inference failed for: r8v20 */
        /* JADX WARN: Type inference failed for: r8v21 */
        /* JADX WARN: Type inference failed for: r8v3 */
        /* JADX WARN: Type inference failed for: r8v6 */
        /* JADX WARN: Type inference failed for: r8v7 */
        /* JADX WARN: Type inference failed for: r8v8, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r8v9, types: [o3.b$r] */
        public final ArrayList u() throws o3.a {
            ArrayList arrayList;
            ?? r10;
            ?? rVar;
            Object obj;
            String strK;
            int i10;
            o3.c cVarA;
            a aVar;
            ?? r11;
            a aVar2;
            Object obj2;
            g gVar;
            Object obj3;
            ArrayList arrayListU;
            String str = null;
            if (f()) {
                return null;
            }
            int i11 = 1;
            ArrayList arrayList2 = new ArrayList(1);
            q qVar = new q();
            while (!f() && !f()) {
                int i12 = this.f29596b;
                ArrayList arrayList3 = qVar.f29302a;
                if (arrayList3 == null || arrayList3.isEmpty()) {
                    r10 = str;
                } else if (d('>')) {
                    q();
                    r10 = d.f29277b;
                } else if (d('+')) {
                    q();
                    r10 = d.f29278c;
                } else {
                    r10 = str;
                }
                if (d('*')) {
                    rVar = new r(r10, str);
                } else {
                    String strT = t();
                    if (strT != null) {
                        r rVar2 = new r(r10, strT);
                        qVar.f29303b += i11;
                        rVar = rVar2;
                    } else {
                        rVar = str;
                    }
                }
                while (!f()) {
                    boolean zD = d('.');
                    EnumC0290b enumC0290b = EnumC0290b.f29270b;
                    if (!zD) {
                        if (!d('#')) {
                            if (!d('[')) {
                                rVar = rVar;
                                if (!d(':')) {
                                    break;
                                }
                                if (rVar == 0) {
                                    rVar = new r(r10, str);
                                }
                                String strT2 = t();
                                if (strT2 == null) {
                                    throw new o3.a("Invalid pseudo class");
                                }
                                i iVar = (i) i.f29292e.get(strT2);
                                if (iVar == null) {
                                    iVar = i.f29291d;
                                }
                                switch (iVar.ordinal()) {
                                    case 0:
                                        n nVar = new n();
                                        qVar.a();
                                        obj2 = nVar;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 1:
                                        m mVar = new m();
                                        qVar.a();
                                        obj2 = mVar;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 2:
                                    case 3:
                                    case 4:
                                    case 5:
                                        String str2 = str;
                                        boolean z10 = iVar == i.f29288a || iVar == i.f29289b;
                                        boolean z11 = iVar == i.f29289b || iVar == i.f29290c;
                                        if (f()) {
                                            r11 = str2;
                                        } else {
                                            int i13 = this.f29596b;
                                            if (d('(')) {
                                                q();
                                                if (e("odd")) {
                                                    aVar2 = new a(2, 1);
                                                } else {
                                                    if (e("even")) {
                                                        aVar2 = new a(2, 0);
                                                    } else {
                                                        int i14 = (!d('+') && d('-')) ? -1 : 1;
                                                        int i15 = this.f29596b;
                                                        int i16 = this.f29597c;
                                                        String str3 = this.f29595a;
                                                        o3.c cVarA2 = o3.c.a(i15, i16, str3);
                                                        if (cVarA2 != null) {
                                                            this.f29596b = cVarA2.f29311a;
                                                        }
                                                        if (d('n') || d('N')) {
                                                            if (cVarA2 == null) {
                                                                cVarA2 = new o3.c(this.f29596b, 1L);
                                                            }
                                                            q();
                                                            boolean zD2 = d('+');
                                                            i10 = (zD2 || !(zD2 = d('-'))) ? 1 : -1;
                                                            if (zD2) {
                                                                q();
                                                                cVarA = o3.c.a(this.f29596b, i16, str3);
                                                                if (cVarA != null) {
                                                                    this.f29596b = cVarA.f29311a;
                                                                } else {
                                                                    this.f29596b = i13;
                                                                }
                                                            } else {
                                                                cVarA = null;
                                                            }
                                                        } else {
                                                            cVarA = cVarA2;
                                                            i10 = i14;
                                                            cVarA2 = null;
                                                            i14 = 1;
                                                        }
                                                        aVar = new a(cVarA2 == null ? 0 : ((int) cVarA2.f29312b) * i14, cVarA == null ? 0 : ((int) cVarA.f29312b) * i10);
                                                        q();
                                                        r11 = aVar;
                                                        if (!d(')')) {
                                                            this.f29596b = i13;
                                                        }
                                                    }
                                                    r11 = 0;
                                                }
                                                aVar = aVar2;
                                                q();
                                                r11 = aVar;
                                                if (!d(')')) {
                                                    this.f29596b = i13;
                                                    r11 = 0;
                                                }
                                            } else {
                                                r11 = str2;
                                            }
                                        }
                                        if (r11 == 0) {
                                            throw new o3.a("Invalid or missing parameter section for pseudo class: ".concat(strT2));
                                        }
                                        g gVar2 = new g(rVar.f29305b, r11.f29274a, r11.f29275b, z10, z11);
                                        qVar.a();
                                        obj2 = gVar2;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                        break;
                                    case 6:
                                        gVar = new g(null, 0, 1, true, false);
                                        qVar.a();
                                        obj3 = gVar;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 7:
                                        g gVar3 = new g(null, 0, 1, false, false);
                                        qVar.a();
                                        obj3 = gVar3;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 8:
                                        g gVar4 = new g(rVar.f29305b, 0, 1, true, true);
                                        qVar.a();
                                        obj3 = gVar4;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 9:
                                        gVar = new g(rVar.f29305b, 0, 1, false, true);
                                        qVar.a();
                                        obj3 = gVar;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 10:
                                        l lVar = new l(false, null);
                                        qVar.a();
                                        obj3 = lVar;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 11:
                                        l lVar2 = new l(true, rVar.f29305b);
                                        qVar.a();
                                        obj3 = lVar2;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 12:
                                        h hVar = new h();
                                        qVar.a();
                                        obj3 = hVar;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 13:
                                        if (f()) {
                                            arrayListU = str;
                                        } else {
                                            int i17 = this.f29596b;
                                            if (d('(')) {
                                                q();
                                                arrayListU = u();
                                                if (arrayListU != null && d(')')) {
                                                    int size = arrayListU.size();
                                                    int i18 = 0;
                                                    while (i18 < size) {
                                                        Object obj4 = arrayListU.get(i18);
                                                        i18++;
                                                        ArrayList arrayList4 = ((q) obj4).f29302a;
                                                        if (arrayList4 == null) {
                                                            break;
                                                        }
                                                        int size2 = arrayList4.size();
                                                        int i19 = 0;
                                                        while (i19 < size2) {
                                                            Object obj5 = arrayList4.get(i19);
                                                            int i20 = i19 + 1;
                                                            ArrayList arrayList5 = ((r) obj5).f29307d;
                                                            if (arrayList5 == null) {
                                                                break;
                                                            }
                                                            int size3 = arrayList5.size();
                                                            int i21 = 0;
                                                            while (i21 < size3) {
                                                                Object obj6 = arrayList5.get(i21);
                                                                int i22 = i21 + 1;
                                                                if (((f) obj6) instanceof j) {
                                                                    arrayListU = null;
                                                                    break;
                                                                }
                                                                i21 = i22;
                                                            }
                                                            i19 = i20;
                                                        }
                                                    }
                                                } else {
                                                    this.f29596b = i17;
                                                    arrayListU = str;
                                                }
                                            } else {
                                                arrayListU = str;
                                            }
                                        }
                                        if (arrayListU == null) {
                                            throw new o3.a("Invalid or missing parameter section for pseudo class: ".concat(strT2));
                                        }
                                        j jVar = new j();
                                        jVar.f29294a = arrayListU;
                                        int size4 = arrayListU.size();
                                        int i23 = Integer.MIN_VALUE;
                                        int i24 = 0;
                                        while (i24 < size4) {
                                            Object obj7 = arrayListU.get(i24);
                                            i24++;
                                            int i25 = ((q) obj7).f29303b;
                                            if (i25 > i23) {
                                                i23 = i25;
                                            }
                                        }
                                        qVar.f29303b = i23;
                                        obj3 = jVar;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                        break;
                                    case 14:
                                        if (!f()) {
                                            int i26 = this.f29596b;
                                            if (d('(')) {
                                                q();
                                                ?? arrayList6 = str;
                                                while (true) {
                                                    String strT3 = t();
                                                    arrayList6 = arrayList6;
                                                    if (strT3 == null) {
                                                        this.f29596b = i26;
                                                        break;
                                                    }
                                                    if (arrayList6 == 0) {
                                                        arrayList6 = new ArrayList();
                                                    }
                                                    arrayList6.add(strT3);
                                                    q();
                                                    if (!p()) {
                                                        if (!d(')')) {
                                                            this.f29596b = i26;
                                                            break;
                                                        }
                                                        break;
                                                    }
                                                }
                                            }
                                        }
                                        k kVar = new k(strT2);
                                        qVar.a();
                                        obj3 = kVar;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    case 15:
                                    case 16:
                                    case 17:
                                    case 18:
                                    case 19:
                                    case 20:
                                    case 21:
                                    case 22:
                                    case 23:
                                        k kVar2 = new k(strT2);
                                        qVar.a();
                                        obj3 = kVar2;
                                        obj2 = obj3;
                                        if (rVar.f29307d == null) {
                                            rVar.f29307d = new ArrayList();
                                        }
                                        rVar.f29307d.add(obj2);
                                        str = null;
                                        break;
                                    default:
                                        throw new o3.a("Unsupported pseudo class: ".concat(strT2));
                                }
                            } else {
                                if (rVar == 0) {
                                    rVar = new r(r10, str);
                                }
                                q();
                                String strT4 = t();
                                if (strT4 == null) {
                                    throw new o3.a("Invalid attribute simpleSelectors");
                                }
                                q();
                                if (!d('=')) {
                                    if (e("~=")) {
                                        obj = enumC0290b;
                                        obj = EnumC0290b.f29271c;
                                    } else if (e("|=")) {
                                        obj = enumC0290b;
                                        obj = EnumC0290b.f29272d;
                                    } else {
                                        obj = enumC0290b;
                                        obj = str;
                                    }
                                }
                                if (obj != null) {
                                    q();
                                    if (f()) {
                                        strK = str;
                                    } else {
                                        strK = k();
                                        if (strK == null) {
                                            strK = t();
                                        }
                                    }
                                    if (strK == null) {
                                        throw new o3.a("Invalid attribute simpleSelectors");
                                    }
                                    q();
                                } else {
                                    strK = str;
                                }
                                ?? r12 = obj;
                                if (!d(']')) {
                                    throw new o3.a("Invalid attribute simpleSelectors");
                                }
                                if (obj == null) {
                                    r12 = EnumC0290b.f29269a;
                                }
                                rVar.a(strT4, r12, strK);
                                qVar.a();
                            }
                        } else {
                            if (rVar == 0) {
                                rVar = new r(r10, str);
                            }
                            String strT5 = t();
                            if (strT5 == null) {
                                throw new o3.a("Invalid \"#id\" simpleSelectors");
                            }
                            rVar.a("id", enumC0290b, strT5);
                            qVar.f29303b += aw.fU;
                        }
                    } else {
                        if (rVar == 0) {
                            rVar = new r(r10, str);
                        }
                        String strT6 = t();
                        if (strT6 == null) {
                            throw new o3.a("Invalid \".class\" simpleSelectors");
                        }
                        rVar.a("class", enumC0290b, strT6);
                        qVar.a();
                    }
                }
                if (rVar == 0) {
                    this.f29596b = i12;
                    arrayList = qVar.f29302a;
                    if (arrayList != null && !arrayList.isEmpty()) {
                        arrayList2.add(qVar);
                    }
                    return arrayList2;
                }
                if (qVar.f29302a == null) {
                    qVar.f29302a = new ArrayList();
                }
                qVar.f29302a.add(rVar);
                if (p()) {
                    arrayList2.add(qVar);
                    qVar = new q();
                }
                str = null;
                i11 = 1;
            }
            arrayList = qVar.f29302a;
            if (arrayList != null) {
                arrayList2.add(qVar);
            }
            return arrayList2;
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final d f29276a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final d f29277b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final d f29278c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ d[] f29279d;

        static {
            d dVar = new d("DESCENDANT", 0);
            f29276a = dVar;
            d dVar2 = new d("CHILD", 1);
            f29277b = dVar2;
            d dVar3 = new d("FOLLOWS", 2);
            f29278c = dVar3;
            f29279d = new d[]{dVar, dVar2, dVar3};
        }

        public d() {
            throw null;
        }

        public static d valueOf(String str) {
            return (d) Enum.valueOf(d.class, str);
        }

        public static d[] values() {
            return (d[]) f29279d.clone();
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final e f29280a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final e f29281b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ e[] f29282c;

        static {
            e eVar = new e("all", 0);
            f29280a = eVar;
            e eVar2 = new e("aural", 1);
            e eVar3 = new e("braille", 2);
            e eVar4 = new e("embossed", 3);
            e eVar5 = new e("handheld", 4);
            e eVar6 = new e("print", 5);
            e eVar7 = new e("projection", 6);
            e eVar8 = new e("screen", 7);
            f29281b = eVar8;
            f29282c = new e[]{eVar, eVar2, eVar3, eVar4, eVar5, eVar6, eVar7, eVar8, new e("speech", 8), new e("tty", 9), new e("tv", 10)};
        }

        public e() {
            throw null;
        }

        public static e valueOf(String str) {
            return (e) Enum.valueOf(e.class, str);
        }

        public static e[] values() {
            return (e[]) f29282c.clone();
        }
    }

    public interface f {
        boolean a(o3.g.k0 k0Var);
    }

    public static class g implements f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f29283a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f29284b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f29285c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f29286d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f29287e;

        public g(String str, int i10, int i11, boolean z10, boolean z11) {
            this.f29283a = i10;
            this.f29284b = i11;
            this.f29285c = z10;
            this.f29286d = z11;
            this.f29287e = str;
        }

        /* JADX WARN: Code duplicated, block: B:33:0x0064 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:34:0x0065 A[RETURN] */
        @Override // o3.b.f
        public final boolean a(o3.g.k0 k0Var) {
            int i10;
            int i11;
            boolean z10 = this.f29286d;
            String strO = this.f29287e;
            if (z10 && strO == null) {
                strO = k0Var.o();
            }
            o3.g.i0 i0Var = k0Var.f29468b;
            if (i0Var != null) {
                Iterator<o3.g.m0> it = i0Var.a().iterator();
                i10 = 0;
                i11 = 0;
                while (it.hasNext()) {
                    o3.g.k0 k0Var2 = (o3.g.k0) it.next();
                    if (k0Var2 == k0Var) {
                        i10 = i11;
                    }
                    if (strO == null || k0Var2.o().equals(strO)) {
                        i11++;
                    }
                }
            } else {
                i10 = 0;
                i11 = 1;
            }
            int i12 = this.f29285c ? i10 + 1 : i11 - i10;
            int i13 = this.f29283a;
            int i14 = this.f29284b;
            if (i13 == 0) {
                if (i12 == i14) {
                    return true;
                }
                return false;
            }
            int i15 = i12 - i14;
            if (i15 % i13 == 0 && (Integer.signum(i15) == 0 || Integer.signum(i15) == Integer.signum(i13))) {
                return true;
            }
            return false;
        }

        public final String toString() {
            String str = this.f29285c ? "" : "last-";
            boolean z10 = this.f29286d;
            int i10 = this.f29284b;
            int i11 = this.f29283a;
            return z10 ? String.format("nth-%schild(%dn%+d of type <%s>)", str, Integer.valueOf(i11), Integer.valueOf(i10), this.f29287e) : String.format("nth-%schild(%dn%+d)", str, Integer.valueOf(i11), Integer.valueOf(i10));
        }
    }

    public static class h implements f {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // o3.b.f
        public final boolean a(o3.g.k0 k0Var) {
            return !(k0Var instanceof o3.g.i0) || ((o3.g.i0) k0Var).a().size() == 0;
        }

        public final String toString() {
            return "empty";
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final i f29288a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final i f29289b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final i f29290c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final i f29291d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final HashMap f29292e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ i[] f29293f;

        /* JADX INFO: Fake field, exist only in values array */
        i EF0;

        static {
            i iVar = new i("target", 0);
            i iVar2 = new i("root", 1);
            i iVar3 = new i("nth_child", 2);
            f29288a = iVar3;
            i iVar4 = new i("nth_last_child", 3);
            i iVar5 = new i("nth_of_type", 4);
            f29289b = iVar5;
            i iVar6 = new i("nth_last_of_type", 5);
            f29290c = iVar6;
            i iVar7 = new i("first_child", 6);
            i iVar8 = new i("last_child", 7);
            i iVar9 = new i("first_of_type", 8);
            i iVar10 = new i("last_of_type", 9);
            i iVar11 = new i("only_child", 10);
            i iVar12 = new i("only_of_type", 11);
            i iVar13 = new i("empty", 12);
            i iVar14 = new i("not", 13);
            i iVar15 = new i("lang", 14);
            i iVar16 = new i("link", 15);
            i iVar17 = new i("visited", 16);
            i iVar18 = new i("hover", 17);
            i iVar19 = new i("active", 18);
            i iVar20 = new i("focus", 19);
            i iVar21 = new i("enabled", 20);
            i iVar22 = new i("disabled", 21);
            i iVar23 = new i("checked", 22);
            i iVar24 = new i("indeterminate", 23);
            i iVar25 = new i("UNSUPPORTED", 24);
            f29291d = iVar25;
            f29293f = new i[]{iVar, iVar2, iVar3, iVar4, iVar5, iVar6, iVar7, iVar8, iVar9, iVar10, iVar11, iVar12, iVar13, iVar14, iVar15, iVar16, iVar17, iVar18, iVar19, iVar20, iVar21, iVar22, iVar23, iVar24, iVar25};
            f29292e = new HashMap();
            for (i iVar26 : values()) {
                if (iVar26 != f29291d) {
                    f29292e.put(iVar26.name().replace('_', '-'), iVar26);
                }
            }
        }

        public i() {
            throw null;
        }

        public static i valueOf(String str) {
            return (i) Enum.valueOf(i.class, str);
        }

        public static i[] values() {
            return (i[]) f29293f.clone();
        }
    }

    public static class j implements f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public List<q> f29294a;

        @Override // o3.b.f
        public final boolean a(o3.g.k0 k0Var) {
            Iterator<q> it = this.f29294a.iterator();
            while (it.hasNext()) {
                if (b.g(it.next(), k0Var)) {
                    return false;
                }
            }
            return true;
        }

        public final String toString() {
            return "not(" + this.f29294a + ")";
        }
    }

    public static class k implements f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f29295a;

        public k(String str) {
            this.f29295a = str;
        }

        @Override // o3.b.f
        public final boolean a(o3.g.k0 k0Var) {
            return false;
        }

        public final String toString() {
            return this.f29295a;
        }
    }

    public static class l implements f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f29296a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f29297b;

        public l(boolean z10, String str) {
            this.f29296a = z10;
            this.f29297b = str;
        }

        @Override // o3.b.f
        public final boolean a(o3.g.k0 k0Var) {
            int i10;
            boolean z10 = this.f29296a;
            String strO = this.f29297b;
            if (z10 && strO == null) {
                strO = k0Var.o();
            }
            o3.g.i0 i0Var = k0Var.f29468b;
            if (i0Var != null) {
                Iterator<o3.g.m0> it = i0Var.a().iterator();
                i10 = 0;
                while (it.hasNext()) {
                    o3.g.k0 k0Var2 = (o3.g.k0) it.next();
                    if (strO == null || k0Var2.o().equals(strO)) {
                        i10++;
                    }
                }
            } else {
                i10 = 1;
            }
            return i10 == 1;
        }

        public final String toString() {
            return this.f29296a ? a0.a.b("only-of-type <", this.f29297b, ">") : "only-child";
        }
    }

    public static class m implements f {
        @Override // o3.b.f
        public final boolean a(o3.g.k0 k0Var) {
            return k0Var.f29468b == null;
        }

        public final String toString() {
            return "root";
        }
    }

    public static class n implements f {
        @Override // o3.b.f
        public final boolean a(o3.g.k0 k0Var) {
            return false;
        }

        public final String toString() {
            return "target";
        }
    }

    public static class o {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public q f29298a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public o3.g.d0 f29299b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public s f29300c;

        public final String toString() {
            return String.valueOf(this.f29298a) + " {...} (src=" + this.f29300c + ")";
        }
    }

    public static class p {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public ArrayList f29301a = null;

        public final void a(o oVar) {
            if (this.f29301a == null) {
                this.f29301a = new ArrayList();
            }
            for (int i10 = 0; i10 < this.f29301a.size(); i10++) {
                if (((o) this.f29301a.get(i10)).f29298a.f29303b > oVar.f29298a.f29303b) {
                    this.f29301a.add(i10, oVar);
                    return;
                }
            }
            this.f29301a.add(oVar);
        }

        public final void b(p pVar) {
            if (pVar.f29301a == null) {
                return;
            }
            if (this.f29301a == null) {
                this.f29301a = new ArrayList(pVar.f29301a.size());
            }
            ArrayList arrayList = pVar.f29301a;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                a((o) obj);
            }
        }

        public final String toString() {
            if (this.f29301a == null) {
                return "";
            }
            StringBuilder sb2 = new StringBuilder();
            ArrayList arrayList = this.f29301a;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                sb2.append(((o) obj).toString());
                sb2.append('\n');
            }
            return sb2.toString();
        }
    }

    public static class q {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public ArrayList f29302a = null;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f29303b = 0;

        public final void a() {
            this.f29303b += 1000;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder();
            ArrayList arrayList = this.f29302a;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                sb2.append((r) obj);
                sb2.append(' ');
            }
            sb2.append('[');
            return y.f(sb2, this.f29303b, ']');
        }
    }

    public static class r {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d f29304a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f29305b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ArrayList f29306c = null;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public ArrayList f29307d = null;

        public r(d dVar, String str) {
            this.f29304a = null;
            this.f29305b = null;
            this.f29304a = dVar == null ? d.f29276a : dVar;
            this.f29305b = str;
        }

        public final void a(String str, EnumC0290b enumC0290b, String str2) {
            if (this.f29306c == null) {
                this.f29306c = new ArrayList();
            }
            this.f29306c.add(new a(str, enumC0290b, str2));
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder();
            d dVar = d.f29277b;
            d dVar2 = this.f29304a;
            if (dVar2 == dVar) {
                sb2.append("> ");
            } else if (dVar2 == d.f29278c) {
                sb2.append("+ ");
            }
            String str = this.f29305b;
            if (str == null) {
                str = "*";
            }
            sb2.append(str);
            ArrayList arrayList = this.f29306c;
            int i10 = 0;
            if (arrayList != null) {
                int size = arrayList.size();
                int i11 = 0;
                while (i11 < size) {
                    Object obj = arrayList.get(i11);
                    i11++;
                    a aVar = (a) obj;
                    sb2.append('[');
                    String str2 = aVar.f29266a;
                    String str3 = aVar.f29268c;
                    sb2.append(str2);
                    int iOrdinal = aVar.f29267b.ordinal();
                    if (iOrdinal == 1) {
                        sb2.append('=');
                        sb2.append(str3);
                    } else if (iOrdinal == 2) {
                        sb2.append("~=");
                        sb2.append(str3);
                    } else if (iOrdinal == 3) {
                        sb2.append("|=");
                        sb2.append(str3);
                    }
                    sb2.append(']');
                }
            }
            ArrayList arrayList2 = this.f29307d;
            if (arrayList2 != null) {
                int size2 = arrayList2.size();
                while (i10 < size2) {
                    Object obj2 = arrayList2.get(i10);
                    i10++;
                    sb2.append(':');
                    sb2.append((f) obj2);
                }
            }
            return sb2.toString();
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class s {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final s f29308a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final s f29309b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ s[] f29310c;

        static {
            s sVar = new s("Document", 0);
            f29308a = sVar;
            s sVar2 = new s("RenderOptions", 1);
            f29309b = sVar2;
            f29310c = new s[]{sVar, sVar2};
        }

        public s() {
            throw null;
        }

        public static s valueOf(String str) {
            return (s) Enum.valueOf(s.class, str);
        }

        public static s[] values() {
            return (s[]) f29310c.clone();
        }
    }

    public static int a(ArrayList arrayList, int i10, o3.g.k0 k0Var) {
        int i11 = 0;
        if (i10 < 0) {
            return 0;
        }
        Object obj = arrayList.get(i10);
        o3.g.i0 i0Var = k0Var.f29468b;
        if (obj != i0Var) {
            return -1;
        }
        Iterator<o3.g.m0> it = i0Var.a().iterator();
        while (it.hasNext()) {
            if (it.next() == k0Var) {
                return i11;
            }
            i11++;
        }
        return -1;
    }

    public static ArrayList c(c cVar) {
        ArrayList arrayList = new ArrayList();
        while (!cVar.f()) {
            String str = cVar.f29595a;
            String strSubstring = null;
            if (!cVar.f()) {
                int i10 = cVar.f29596b;
                char cCharAt = str.charAt(i10);
                if ((cCharAt < 'A' || cCharAt > 'Z') && (cCharAt < 'a' || cCharAt > 'z')) {
                    cVar.f29596b = i10;
                } else {
                    int iA = cVar.a();
                    while (true) {
                        if ((iA < 65 || iA > 90) && (iA < 97 || iA > 122)) {
                            break;
                        }
                        iA = cVar.a();
                    }
                    strSubstring = str.substring(i10, cVar.f29596b);
                }
            }
            if (strSubstring == null) {
                break;
            }
            try {
                arrayList.add(e.valueOf(strSubstring));
            } catch (IllegalArgumentException unused) {
            }
            if (!cVar.p()) {
                break;
            }
        }
        return arrayList;
    }

    public static boolean f(q qVar, int i10, ArrayList arrayList, int i11, o3.g.k0 k0Var) {
        r rVar = (r) qVar.f29302a.get(i10);
        if (!i(rVar, k0Var)) {
            return false;
        }
        d dVar = rVar.f29304a;
        if (dVar == d.f29276a) {
            if (i10 != 0) {
                while (i11 >= 0) {
                    if (!h(qVar, i10 - 1, arrayList, i11)) {
                        i11--;
                    }
                }
                return false;
            }
            return true;
        }
        if (dVar == d.f29277b) {
            return h(qVar, i10 - 1, arrayList, i11);
        }
        int iA = a(arrayList, i11, k0Var);
        if (iA <= 0) {
            return false;
        }
        return f(qVar, i10 - 1, arrayList, i11, (o3.g.k0) k0Var.f29468b.a().get(iA - 1));
    }

    public static boolean g(q qVar, o3.g.k0 k0Var) {
        ArrayList arrayList = new ArrayList();
        Object obj = k0Var.f29468b;
        while (true) {
            if (obj == null) {
                break;
            }
            arrayList.add(0, obj);
            obj = ((o3.g.m0) obj).f29468b;
        }
        int size = arrayList.size() - 1;
        ArrayList arrayList2 = qVar.f29302a;
        if ((arrayList2 == null ? 0 : arrayList2.size()) == 1) {
            return i((r) qVar.f29302a.get(0), k0Var);
        }
        ArrayList arrayList3 = qVar.f29302a;
        return f(qVar, (arrayList3 != null ? arrayList3.size() : 0) - 1, arrayList, size, k0Var);
    }

    public static boolean h(q qVar, int i10, ArrayList arrayList, int i11) {
        r rVar = (r) qVar.f29302a.get(i10);
        o3.g.k0 k0Var = (o3.g.k0) arrayList.get(i11);
        if (!i(rVar, k0Var)) {
            return false;
        }
        d dVar = rVar.f29304a;
        if (dVar == d.f29276a) {
            if (i10 != 0) {
                while (i11 > 0) {
                    i11--;
                    if (h(qVar, i10 - 1, arrayList, i11)) {
                    }
                }
                return false;
            }
            return true;
        }
        if (dVar == d.f29277b) {
            return h(qVar, i10 - 1, arrayList, i11 - 1);
        }
        int iA = a(arrayList, i11, k0Var);
        if (iA <= 0) {
            return false;
        }
        return f(qVar, i10 - 1, arrayList, i11, (o3.g.k0) k0Var.f29468b.a().get(iA - 1));
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0057  */
    /* JADX WARN: Code duplicated, block: B:29:0x005e  */
    /* JADX WARN: Code duplicated, block: B:32:0x006d A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x006c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:? A[LOOP:1: B:28:0x005c->B:46:?, LOOP_END, SYNTHETIC] */
    public static boolean i(r rVar, o3.g.k0 k0Var) {
        ArrayList arrayList;
        int size;
        int i10;
        Object obj;
        ArrayList arrayList2;
        String str = rVar.f29305b;
        if (str == null || str.equals(k0Var.o().toLowerCase(Locale.US))) {
            ArrayList arrayList3 = rVar.f29306c;
            if (arrayList3 == null) {
                arrayList = rVar.f29307d;
                if (arrayList != null) {
                    return true;
                }
                size = arrayList.size();
                i10 = 0;
                while (i10 < size) {
                    obj = arrayList.get(i10);
                    i10++;
                    if (!((f) obj).a(k0Var)) {
                    }
                }
                return true;
            }
            int size2 = arrayList3.size();
            int i11 = 0;
            while (true) {
                if (i11 >= size2) {
                    break;
                }
                Object obj2 = arrayList3.get(i11);
                i11++;
                a aVar = (a) obj2;
                String str2 = aVar.f29266a;
                String str3 = aVar.f29268c;
                if (str2.equals("id")) {
                    if (!str3.equals(k0Var.f29457c)) {
                    }
                } else if (str2.equals("class") && (arrayList2 = k0Var.f29461g) != null && arrayList2.contains(str3)) {
                }
            }
            arrayList = rVar.f29307d;
            if (arrayList != null) {
                return true;
            }
            size = arrayList.size();
            i10 = 0;
            while (i10 < size) {
                obj = arrayList.get(i10);
                i10++;
                if (!((f) obj).a(k0Var)) {
                }
            }
            return true;
        }
        return false;
    }

    public final void b(p pVar, c cVar) throws o3.a {
        int iIntValue;
        char cCharAt;
        int iR;
        String strT = cVar.t();
        cVar.q();
        if (strT == null) {
            throw new o3.a("Invalid '@' rule");
        }
        int i10 = 0;
        if (!this.f29265c && strT.equals("media")) {
            ArrayList arrayListC = c(cVar);
            if (!cVar.d('{')) {
                throw new o3.a("Invalid @media rule: missing rule set");
            }
            cVar.q();
            e eVar = this.f29263a;
            int size = arrayListC.size();
            int i11 = 0;
            while (true) {
                if (i11 >= size) {
                    e(cVar);
                    break;
                }
                Object obj = arrayListC.get(i11);
                i11++;
                e eVar2 = (e) obj;
                if (eVar2 == e.f29280a || eVar2 == eVar) {
                    this.f29265c = true;
                    pVar.b(e(cVar));
                    this.f29265c = false;
                    break;
                }
            }
            if (!cVar.f() && !cVar.d('}')) {
                throw new o3.a("Invalid @media rule: expected '}' at end of rule set");
            }
        } else if (this.f29265c || !strT.equals("import")) {
            Log.w("CSSParser", "Ignoring @" + strT + " rule");
            while (!cVar.f() && ((iIntValue = cVar.h().intValue()) != 59 || i10 != 0)) {
                if (iIntValue != 123) {
                    if (iIntValue == 125 && i10 > 0 && (i10 = i10 - 1) == 0) {
                        break;
                    }
                } else {
                    i10++;
                }
            }
        } else {
            String strS = null;
            if (!cVar.f()) {
                int i12 = cVar.f29596b;
                if (cVar.e("url(")) {
                    cVar.q();
                    String strS2 = cVar.s();
                    if (strS2 == null) {
                        String str = cVar.f29595a;
                        StringBuilder sb2 = new StringBuilder();
                        while (!cVar.f() && (cCharAt = str.charAt(cVar.f29596b)) != '\'' && cCharAt != '\"' && cCharAt != '(' && cCharAt != ')' && !o3.j.h.g(cCharAt) && !Character.isISOControl((int) cCharAt)) {
                            cVar.f29596b++;
                            if (cCharAt == '\\') {
                                if (!cVar.f()) {
                                    int i13 = cVar.f29596b;
                                    cVar.f29596b = i13 + 1;
                                    cCharAt = str.charAt(i13);
                                    if (cCharAt != '\n' && cCharAt != '\r' && cCharAt != '\f') {
                                        int iR2 = c.r(cCharAt);
                                        if (iR2 != -1) {
                                            for (int i14 = 1; i14 <= 5 && !cVar.f() && (iR = c.r(str.charAt(cVar.f29596b))) != -1; i14++) {
                                                cVar.f29596b++;
                                                iR2 = (iR2 * 16) + iR;
                                            }
                                            sb2.append((char) iR2);
                                        }
                                    }
                                }
                            }
                            sb2.append(cCharAt);
                        }
                        strS2 = sb2.length() == 0 ? null : sb2.toString();
                    }
                    if (strS2 == null) {
                        cVar.f29596b = i12;
                    } else {
                        cVar.q();
                        if (cVar.f() || cVar.e(")")) {
                            strS = strS2;
                        } else {
                            cVar.f29596b = i12;
                        }
                    }
                }
            }
            if (strS == null) {
                strS = cVar.s();
            }
            if (strS == null) {
                throw new o3.a("Invalid @import rule: expected string or url()");
            }
            cVar.q();
            c(cVar);
            if (!cVar.f() && !cVar.d(';')) {
                throw new o3.a("Invalid @media rule: expected '}' at end of rule set");
            }
        }
        cVar.q();
    }

    public final boolean d(p pVar, c cVar) throws o3.a {
        ArrayList arrayListU = cVar.u();
        int i10 = 0;
        if (arrayListU == null || arrayListU.isEmpty()) {
            return false;
        }
        if (!cVar.d('{')) {
            throw new o3.a("Malformed rule block: expected '{'");
        }
        cVar.q();
        o3.g.d0 d0Var = new o3.g.d0();
        do {
            String strT = cVar.t();
            cVar.q();
            if (!cVar.d(':')) {
                throw new o3.a("Expected ':'");
            }
            cVar.q();
            String str = cVar.f29595a;
            String strSubstring = null;
            if (!cVar.f()) {
                int i11 = cVar.f29596b;
                int iCharAt = str.charAt(i11);
                int i12 = i11;
                while (iCharAt != -1 && iCharAt != 59 && iCharAt != 125 && iCharAt != 33 && iCharAt != 10 && iCharAt != 13) {
                    if (!o3.j.h.g(iCharAt)) {
                        i12 = cVar.f29596b + 1;
                    }
                    iCharAt = cVar.a();
                }
                if (cVar.f29596b > i11) {
                    strSubstring = str.substring(i11, i12);
                } else {
                    cVar.f29596b = i11;
                }
            }
            if (strSubstring == null) {
                throw new o3.a("Expected property value");
            }
            cVar.q();
            if (cVar.d('!')) {
                cVar.q();
                if (!cVar.e("important")) {
                    throw new o3.a("Malformed rule set: found unexpected '!'");
                }
                cVar.q();
            }
            cVar.d(';');
            o3.j.E(d0Var, strT, strSubstring);
            cVar.q();
            if (cVar.f()) {
                break;
            }
        } while (!cVar.d('}'));
        cVar.q();
        int size = arrayListU.size();
        while (i10 < size) {
            Object obj = arrayListU.get(i10);
            i10++;
            s sVar = this.f29264b;
            o oVar = new o();
            oVar.f29298a = (q) obj;
            oVar.f29299b = d0Var;
            oVar.f29300c = sVar;
            pVar.a(oVar);
        }
        return true;
    }

    public final p e(c cVar) {
        p pVar = new p();
        while (!cVar.f()) {
            try {
                if (!cVar.e("<!--") && !cVar.e("-->")) {
                    if (!cVar.d('@')) {
                        if (!d(pVar, cVar)) {
                            break;
                        }
                    } else {
                        b(pVar, cVar);
                    }
                }
            } catch (o3.a e10) {
                Log.e("CSSParser", "CSS parser terminated early due to error: " + e10.getMessage());
                return pVar;
            }
        }
        return pVar;
    }
}
