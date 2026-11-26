package ah;

import android.net.Uri;
import com.ctc.wstx.cfg.XmlConsts;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f1033a = "auto";

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f1034a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final File f1035b;

        public a() {
            this(null, null, 7);
        }

        public a(Uri uri, File file, int i10) {
            uri = (i10 & 1) != 0 ? null : uri;
            file = (i10 & 2) != 0 ? null : file;
            this.f1034a = uri;
            this.f1035b = file;
        }

        public final int hashCode() {
            Uri uri = this.f1034a;
            int iHashCode = (uri != null ? uri.hashCode() : 0) * 31;
            File file = this.f1035b;
            return (iHashCode + (file != null ? file.hashCode() : 0)) * 31;
        }
    }

    public static vh.y.a a(ng.e eVar, LinkedHashMap linkedHashMap, ArrayList arrayList) {
        Object next;
        if (eVar.q().f903l != null) {
            Iterator it = linkedHashMap.values().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!kotlin.jvm.internal.l.a(((vh.y.a) next).f36021a, eVar.q().f903l));
            vh.y.a aVar = (vh.y.a) next;
            if (aVar != null) {
                return aVar;
            }
        }
        String lowerCase = eVar.f29045c;
        if (lowerCase.length() != 0) {
            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
        }
        vh.y.a aVar2 = (vh.y.a) linkedHashMap.get(lowerCase);
        if (aVar2 != null) {
            return aVar2;
        }
        String lowerCase2 = eVar.f29046d;
        if (lowerCase2 == null) {
            lowerCase2 = null;
        } else if (lowerCase2.length() != 0) {
            lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
        }
        vh.y.a aVar3 = (vh.y.a) linkedHashMap.get(lowerCase2);
        if (aVar3 != null) {
            return aVar3;
        }
        vh.y.a aVar4 = (vh.y.a) linkedHashMap.get(eVar.f29050h);
        if (aVar4 != null) {
            return aVar4;
        }
        String lowerCase3 = eVar.f29045c;
        String lowerCase4 = eVar.f29046d;
        if (lowerCase3.length() != 0) {
            lowerCase3 = lowerCase3.toLowerCase(Locale.getDefault());
        }
        if (lowerCase4 == null) {
            lowerCase4 = null;
        } else if (lowerCase4.length() != 0) {
            lowerCase4 = lowerCase4.toLowerCase(Locale.getDefault());
        }
        ArrayList arrayListV = dc.k.v(new String[]{lowerCase3, lowerCase4});
        int size = arrayListV.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListV.get(i10);
            i10++;
            List listW = xc.n.W((String) obj, new char[]{' ', '+', '/', '_', '-', ':', '@', '&', '\\'}, 6);
            ArrayList arrayList2 = new ArrayList();
            Iterator it2 = listW.iterator();
            while (it2.hasNext()) {
                String strE = ag.h0.E((String) it2.next());
                if (strE != null) {
                    arrayList2.add(strE);
                }
            }
            vh.y.a aVarB = b(arrayList2, linkedHashMap, true);
            if (aVarB != null) {
                return aVarB;
            }
            ArrayList arrayList3 = new ArrayList();
            int size2 = arrayList2.size();
            int i11 = 0;
            while (i11 < size2) {
                Object obj2 = arrayList2.get(i11);
                i11++;
                if (!arrayList.contains((String) obj2)) {
                    arrayList3.add(obj2);
                }
            }
            vh.y.a aVarB2 = b(arrayList3, linkedHashMap, false);
            if (aVarB2 != null) {
                return aVarB2;
            }
        }
        return null;
    }

    public static vh.y.a b(ArrayList arrayList, LinkedHashMap linkedHashMap, boolean z10) {
        if (arrayList.isEmpty()) {
            return null;
        }
        for (int size = arrayList.size(); size > 0; size--) {
            List listS0 = dc.s.s0(arrayList, size);
            String strH0 = dc.s.h0(listS0, " ", null, null, null, 62);
            vh.y.a aVar = (vh.y.a) linkedHashMap.get(strH0);
            if (aVar != null) {
                return aVar;
            }
            String strH1 = dc.s.h0(listS0, "", null, null, null, 62);
            vh.y.a aVar2 = (vh.y.a) linkedHashMap.get(strH1);
            if (aVar2 != null) {
                return aVar2;
            }
            if (z10) {
                for (String str : (List) gh.l.j.getValue()) {
                    vh.y.a aVar3 = (vh.y.a) linkedHashMap.get(strH0 + str);
                    if (aVar3 != null) {
                        return aVar3;
                    }
                    vh.y.a aVar4 = (vh.y.a) linkedHashMap.get(strH1 + xc.n.l0(str).toString());
                    if (aVar4 != null) {
                        return aVar4;
                    }
                }
            }
        }
        return null;
    }

    public static a c(int i10, ng.e eVar) {
        File file;
        Uri uri;
        a aVarC;
        int i11 = 0;
        boolean z10 = (i10 & 2) == 0;
        boolean z11 = (i10 & 4) != 0;
        try {
            if (jg.d.f25667a) {
                uc.f fVar = lh.b0.f27903a;
                return new a(lh.b0.c(eVar.f29056o % lh.b0.f27903a.f34757b), null, 6);
            }
            if (kotlin.jvm.internal.l.a(f1033a, XmlConsts.XML_SA_NO)) {
                return new a(null, null, 7);
            }
            String strA = eVar.a("if");
            String str = eVar.f29047e;
            String strA2 = eVar.a("ie");
            Uri uri2 = (str == null || !xc.n.y(str, "://", false)) ? null : Uri.parse(str);
            Uri uri3 = strA2 != null ? Uri.parse(strA2) : null;
            if (strA == null) {
                uri = null;
                file = null;
            } else if (xc.l.w(strA, "content://", false)) {
                uri = Uri.parse(strA);
                file = null;
            } else {
                file = new File(strA);
                if (!file.exists()) {
                    file = null;
                }
                uri = null;
            }
            if (z10) {
                if (uri2 == null) {
                    uri2 = uri == null ? uri3 : uri;
                }
                return new a(uri2, file, 4);
            }
            String str2 = f1033a;
            if (str2 != null) {
                int iHashCode = str2.hashCode();
                if (iHashCode != 100636) {
                    if (iHashCode != 3143036) {
                        if (iHashCode == 3449705 && str2.equals("prov") && uri2 != null) {
                            return new a(uri2, null, 6);
                        }
                    } else if (str2.equals("file")) {
                        if (file != null) {
                            return new a(null, file, 5);
                        }
                        if (uri != null) {
                            return new a(uri, null, 6);
                        }
                    }
                } else if (str2.equals("epg") && uri3 != null) {
                    return new a(uri3, null, 6);
                }
            }
            if (file != null) {
                return new a(null, file, 5);
            }
            if (uri != null) {
                return new a(uri, null, 6);
            }
            if (uri2 != null) {
                return new a(uri2, null, 6);
            }
            if (uri3 != null) {
                return new a(uri3, null, 6);
            }
            if (z11) {
                r0.b bVar = r0.f995a;
                List listC = r0.c(eVar);
                if (listC != null) {
                    ArrayList arrayList = new ArrayList();
                    for (Object obj : listC) {
                        if (!kotlin.jvm.internal.l.a((ng.e) obj, eVar)) {
                            arrayList.add(obj);
                        }
                    }
                    int size = arrayList.size();
                    do {
                        if (i11 >= size) {
                            aVarC = null;
                            break;
                        }
                        Object obj2 = arrayList.get(i11);
                        i11++;
                        aVarC = c(2, (ng.e) obj2);
                        if (aVarC.f1034a != null) {
                            break;
                        }
                    } while (aVarC.f1035b == null);
                    if (aVarC != null) {
                        return aVarC;
                    }
                }
            }
            return new a(null, null, 7);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return new a(null, null, 4);
        }
    }
}
