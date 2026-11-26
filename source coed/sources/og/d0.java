package og;

import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kg.g3;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f29914a = new cc.n(new gh.j(10));

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f29915a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f29916b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f29917c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final double f29918d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f29919e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final List<String> f29920f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final List<String> f29921g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final List<String> f29922h;

        public a(String str, String str2, String str3, double d10, int i10, List<String> list, List<String> list2, List<String> list3) {
            this.f29915a = str;
            this.f29916b = str2;
            this.f29917c = str3;
            this.f29918d = d10;
            this.f29919e = i10;
            this.f29920f = list;
            this.f29921g = list2;
            this.f29922h = list3;
        }

        public static a a(String str, a aVar) {
            return new a(str, aVar.f29916b, aVar.f29917c, aVar.f29918d, aVar.f29919e, aVar.f29920f, aVar.f29921g, aVar.f29922h);
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return kotlin.jvm.internal.l.a(this.f29915a, aVar.f29915a) && kotlin.jvm.internal.l.a(this.f29916b, aVar.f29916b) && kotlin.jvm.internal.l.a(this.f29917c, aVar.f29917c) && Double.compare(this.f29918d, aVar.f29918d) == 0 && this.f29919e == aVar.f29919e && kotlin.jvm.internal.l.a(this.f29920f, aVar.f29920f) && kotlin.jvm.internal.l.a(this.f29921g, aVar.f29921g) && kotlin.jvm.internal.l.a(this.f29922h, aVar.f29922h);
        }

        public final int hashCode() {
            String str = this.f29915a;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            String str2 = this.f29916b;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.f29917c;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            long jDoubleToLongBits = Double.doubleToLongBits(this.f29918d);
            int i10 = (((iHashCode3 + ((int) (jDoubleToLongBits ^ (jDoubleToLongBits >>> 32)))) * 31) + this.f29919e) * 31;
            List<String> list = this.f29920f;
            int iHashCode4 = (i10 + (list == null ? 0 : list.hashCode())) * 31;
            List<String> list2 = this.f29921g;
            int iHashCode5 = (iHashCode4 + (list2 == null ? 0 : list2.hashCode())) * 31;
            List<String> list3 = this.f29922h;
            return iHashCode5 + (list3 != null ? list3.hashCode() : 0);
        }

        public final String toString() {
            StringBuilder sbF = a0.g.f("TmdbData(overview=", this.f29915a, ", posterPath=", this.f29916b, ", backdropPath=");
            sbF.append(this.f29917c);
            sbF.append(", rating=");
            sbF.append(this.f29918d);
            sbF.append(", year=");
            sbF.append(this.f29919e);
            sbF.append(", actors=");
            sbF.append(this.f29920f);
            sbF.append(", directors=");
            sbF.append(this.f29921g);
            sbF.append(", genres=");
            sbF.append(this.f29922h);
            sbF.append(")");
            return sbF.toString();
        }
    }

    public static boolean a(fg.c cVar, a aVar) {
        boolean z10;
        List<String> list;
        List<String> list2;
        List<String> list3;
        int i10;
        List<String> list4 = aVar.f29922h;
        List<String> list5 = aVar.f29921g;
        List<String> list6 = aVar.f29920f;
        String str = aVar.f29916b;
        String str2 = aVar.f29915a;
        String strI = cVar.i();
        boolean z11 = true;
        if ((strI != null && !xc.n.J(strI)) || str2 == null || xc.n.J(str2)) {
            z10 = false;
        } else {
            cVar.f22869b = str2;
            z10 = true;
        }
        String str3 = cVar.f22882p;
        if ((str3 == null || xc.n.J(str3)) && str != null && !xc.n.J(str)) {
            cVar.f22882p = androidx.appcompat.widget.y.e("https://image.tmdb.org/t/p/w500", str);
            z10 = true;
        }
        if (cVar.f22883q < 1.0d) {
            double d10 = aVar.f29918d;
            if (d10 > 0.0d) {
                cVar.f22883q = d10;
                z10 = true;
            }
        }
        if (cVar.f22873f < 1900 && (i10 = aVar.f29919e) > 1900) {
            cVar.f22873f = i10;
            z10 = true;
        }
        List<String> listF = cVar.f();
        if ((listF == null || listF.isEmpty()) && (list = list6) != null && !list.isEmpty()) {
            cVar.f22871d = list6;
            z10 = true;
        }
        List<String> listJ = cVar.j();
        if ((listJ == null || listJ.isEmpty()) && (list2 = list5) != null && !list2.isEmpty()) {
            cVar.f22872e = list5;
            z10 = true;
        }
        List<String> listG = cVar.g();
        if ((listG != null && !listG.isEmpty()) || (list3 = list4) == null || list3.isEmpty()) {
            z11 = z10;
        } else {
            cVar.f22870c = list4;
        }
        if (z11) {
            cc.n nVar = ag.g0.f588c;
        }
        return z11;
    }

    public static void b(String str, a aVar) {
        try {
            JSONObject jSONObject = new JSONObject();
            String str2 = aVar.f29915a;
            String str3 = "";
            if (str2 == null) {
                str2 = "";
            }
            jSONObject.put("overview", str2);
            String str4 = aVar.f29916b;
            if (str4 == null) {
                str4 = "";
            }
            jSONObject.put("posterPath", str4);
            String str5 = aVar.f29917c;
            if (str5 != null) {
                str3 = str5;
            }
            jSONObject.put("backdropPath", str3);
            jSONObject.put("rating", aVar.f29918d);
            jSONObject.put("year", aVar.f29919e);
            List<String> list = aVar.f29920f;
            if (list != null) {
                jSONObject.put("actors", new JSONArray((Collection) list));
            }
            List<String> list2 = aVar.f29921g;
            if (list2 != null) {
                jSONObject.put("directors", new JSONArray((Collection) list2));
            }
            List<String> list3 = aVar.f29922h;
            if (list3 != null) {
                jSONObject.put("genres", new JSONArray((Collection) list3));
            }
            cc.n nVar = f29914a;
            File file = new File((File) nVar.getValue(), str + ".zst");
            File file2 = new File((File) nVar.getValue(), str + ".zst.tmp");
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                ag.w.l(ag.v.f619a, fileOutputStream, new ch.g(jSONObject, 3));
                cc.r rVar = cc.r.f5602a;
                fileOutputStream.close();
                file2.renameTo(file);
                cc.n nVar2 = ag.g0.f588c;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(fileOutputStream, th2);
                    throw th3;
                }
            }
        } catch (Exception unused) {
            cc.n nVar3 = ag.g0.f588c;
        }
    }

    /* JADX WARN: Code duplicated, block: B:59:0x0092  */
    public static void c(final fg.c cVar, final pc.a aVar) {
        boolean zA;
        String strI;
        String str;
        String str2;
        String str3;
        String str4 = cVar.f22885s;
        final String strE = str4 != null ? ag.h0.E(str4) : null;
        String str5 = cVar.f22886t;
        final String strE2 = str5 != null ? ag.h0.E(str5) : null;
        final int i10 = cVar.j;
        final int i11 = cVar.f22877k;
        if ((strE == null || xc.n.J(strE)) && (strE2 == null || xc.n.J(strE2))) {
            return;
        }
        String strI2 = cVar.i();
        if (strI2 != null && !xc.n.J(strI2) && (str3 = cVar.f22882p) != null && !xc.n.J(str3) && cVar.f22883q > 0.0d) {
            cc.n nVar = ag.g0.f588c;
            return;
        }
        String str6 = cVar.f22885s;
        String strE3 = str6 != null ? ag.h0.E(str6) : null;
        String str7 = cVar.f22886t;
        String strE4 = str7 != null ? ag.h0.E(str7) : null;
        if (((strE3 == null || xc.n.J(strE3)) && (strE4 == null || xc.n.J(strE4))) || !((strI = cVar.i()) == null || xc.n.J(strI) || (str2 = cVar.f22882p) == null || xc.n.J(str2) || cVar.f22883q <= 0.0d)) {
            zA = false;
        } else {
            String strD = d(cVar.j, cVar.f22877k);
            if (strE3 != null && !xc.n.J(strE3)) {
                str = "tmdb_";
            } else if (strE4 == null || xc.n.J(strE4)) {
                zA = false;
            } else {
                strE3 = k(strE4);
                str = "imdb_";
            }
            a aVarJ = j(a0.a.b(str, strE3, strD));
            if (aVarJ == null) {
                zA = false;
            } else {
                zA = a(cVar, aVarJ);
            }
        }
        if (zA) {
            cc.n nVar2 = ag.g0.f588c;
            aVar.invoke();
        } else {
            final String strE5 = ag.h0.E(g3.B4.y(true));
            if (strE5 == null || xc.n.J(strE5)) {
                return;
            }
            ag.g0.d(new pc.a() { // from class: og.c0
                /* JADX WARN: Code duplicated, block: B:17:0x002f  */
                @Override // pc.a
                public final Object invoke() {
                    d0.a aVarF;
                    String str8;
                    fg.c cVar2 = cVar;
                    pc.a aVar2 = aVar;
                    cc.n nVar3 = d0.f29914a;
                    String str9 = strE;
                    String str10 = strE5;
                    int i12 = i10;
                    int i13 = i11;
                    if (str9 != null) {
                        try {
                            if (xc.n.J(str9)) {
                                str8 = strE2;
                                if (str8 != null || xc.n.J(str8)) {
                                    aVarF = null;
                                } else {
                                    aVarF = d0.e(i12, str10, i13, str8);
                                }
                            } else {
                                aVarF = d0.f(i12, str10, i13, str9);
                            }
                            if (aVarF != null && d0.a(cVar2, aVarF)) {
                                aVar2.invoke();
                            }
                        } catch (Exception e10) {
                            ag.g0.b(e10, null);
                        }
                    } else {
                        str8 = strE2;
                        if (str8 != null) {
                            aVarF = null;
                        } else {
                            aVarF = null;
                        }
                        if (aVarF != null) {
                            aVar2.invoke();
                        }
                    }
                    return cc.r.f5602a;
                }
            });
        }
    }

    public static String d(int i10, int i11) {
        return (i10 <= 0 || i11 <= 0) ? "" : androidx.appcompat.widget.p.a(i10, "_s", i11, "e");
    }

    public static a e(int i10, String str, int i11, String str2) {
        a aVarF;
        String strK = k(str2);
        if (strK.length() >= 3) {
            String strSubstring = strK.substring(2);
            for (int i12 = 0; i12 < strSubstring.length(); i12++) {
                if (Character.isDigit(strSubstring.charAt(i12))) {
                }
            }
            String strB = a0.a.b("imdb_", strK, d(i10, i11));
            a aVarJ = j(strB);
            if (aVarJ != null) {
                return aVarJ;
            }
            String strE = vh.z.f36032b;
            if (strE == null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
                String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
                if (language == null) {
                    language = Locale.getDefault().getLanguage();
                }
                strE = ag.h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
                if (strE == null) {
                    strE = language;
                }
                vh.z.f36032b = strE;
            }
            try {
                String strA = bg.f.a(a0.a.c(a0.g.f("https://api.themoviedb.org/3/find/", strK, "?api_key=", str, aw.dr), strE, "&external_source=imdb_id"), null, null, 62);
                if (strA != null) {
                    JSONObject jSONObject = new JSONObject(strA);
                    JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("movie_results");
                    if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
                        JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("tv_results");
                        if (jSONArrayOptJSONArray2 != null && jSONArrayOptJSONArray2.length() > 0 && (aVarF = f(i10, str, i11, String.valueOf(jSONArrayOptJSONArray2.getJSONObject(0).optInt("id")))) != null) {
                            b(strB, aVarF);
                            return aVarF;
                        }
                    } else {
                        a aVarF2 = f(i10, str, i11, String.valueOf(jSONArrayOptJSONArray.getJSONObject(0).optInt("id")));
                        if (aVarF2 != null) {
                            b(strB, aVarF2);
                            return aVarF2;
                        }
                    }
                }
                return null;
            } catch (Exception unused) {
                cc.n nVar = ag.g0.f588c;
                return null;
            }
        }
        cc.n nVar2 = ag.g0.f588c;
        return null;
    }

    public static a f(int i10, String str, int i11, String str2) {
        a aVarH;
        String str3;
        String str4;
        if (!xc.n.J(str2)) {
            for (int i12 = 0; i12 < str2.length(); i12++) {
                if (Character.isDigit(str2.charAt(i12))) {
                }
            }
            String strB = a0.a.b("tmdb_", str2, d(i10, i11));
            a aVarJ = j(strB);
            if (aVarJ != null) {
                return aVarJ;
            }
            String strE = vh.z.f36032b;
            if (strE == null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
                String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
                if (language == null) {
                    language = Locale.getDefault().getLanguage();
                }
                strE = ag.h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
                if (strE == null) {
                    strE = language;
                }
                vh.z.f36032b = strE;
            }
            if (i10 <= 0 || i11 <= 0) {
                aVarH = h(str, "/movie/".concat(str2), strE);
                if (aVarH == null) {
                    aVarH = h(str, "/tv/".concat(str2), strE);
                }
            } else {
                String str5 = "/tv/" + str2 + "/season/" + i10 + "/episode/" + i11;
                aVarH = g(str, str5, strE);
                if (aVarH != null && (((str3 = aVarH.f29915a) == null || xc.n.J(str3)) && !kotlin.jvm.internal.l.a(strE, "en"))) {
                    cc.n nVar = ag.g0.f588c;
                    a aVarG = g(str, str5, "en");
                    if (aVarG != null && (str4 = aVarG.f29915a) != null && !xc.n.J(str4)) {
                        aVarH = a.a(str4, aVarH);
                    }
                }
            }
            if (aVarH != null) {
                b(strB, aVarH);
            }
            return aVarH;
        }
        cc.n nVar2 = ag.g0.f588c;
        return null;
    }

    public static a g(String str, String str2, String str3) {
        StringBuilder sbF = a0.g.f("https://api.themoviedb.org/3", str2, "?api_key=", str, aw.dr);
        sbF.append(str3);
        try {
            String strA = bg.f.a(sbF.toString(), null, null, 62);
            if (strA == null) {
                return null;
            }
            return l(strA);
        } catch (Exception unused) {
            cc.n nVar = ag.g0.f588c;
            return null;
        }
    }

    public static a h(String str, String str2, String str3) {
        String str4;
        String str5;
        a aVarI = i(str, str2, str3);
        if (aVarI != null && (((str4 = aVarI.f29915a) == null || xc.n.J(str4)) && !kotlin.jvm.internal.l.a(str3, "en"))) {
            cc.n nVar = ag.g0.f588c;
            a aVarI2 = i(str, str2, "en");
            if (aVarI2 != null && (str5 = aVarI2.f29915a) != null && !xc.n.J(str5)) {
                return a.a(str5, aVarI);
            }
        }
        return aVarI;
    }

    public static a i(String str, String str2, String str3) {
        try {
            String strA = bg.f.a(a0.a.c(a0.g.f("https://api.themoviedb.org/3", str2, "?api_key=", str, aw.dr), str3, "&append_to_response=credits"), null, null, 62);
            if (strA == null) {
                return null;
            }
            return m(strA);
        } catch (Exception unused) {
            cc.n nVar = ag.g0.f588c;
            return null;
        }
    }

    public static a j(String str) {
        String strC;
        ArrayList arrayList;
        ArrayList arrayList2;
        ArrayList arrayList3;
        File file = new File((File) f29914a.getValue(), a9.a.d(str, ".zst"));
        if (file.exists()) {
            try {
                FileInputStream fileInputStream = new FileInputStream(file);
                try {
                    BufferedInputStream bufferedInputStream = new BufferedInputStream(fileInputStream);
                    try {
                        InputStream inputStreamW = ag.w.w(bufferedInputStream);
                        if (inputStreamW != null) {
                            try {
                                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStreamW, xc.a.f36811b), 8192);
                                try {
                                    strC = nc.f.c(bufferedReader);
                                    bufferedReader.close();
                                    inputStreamW.close();
                                } catch (Throwable th2) {
                                    try {
                                        throw th2;
                                    } catch (Throwable th3) {
                                        jd.a.c(bufferedReader, th2);
                                        throw th3;
                                    }
                                }
                            } catch (Throwable th4) {
                                try {
                                    throw th4;
                                } catch (Throwable th5) {
                                    jd.a.c(inputStreamW, th4);
                                    throw th5;
                                }
                            }
                        } else {
                            strC = null;
                        }
                        bufferedInputStream.close();
                        fileInputStream.close();
                        if (strC != null) {
                            JSONObject jSONObject = new JSONObject(strC);
                            String strE = ag.h0.E(jSONObject.optString("overview"));
                            String strE2 = ag.h0.E(jSONObject.optString("posterPath"));
                            String strE3 = ag.h0.E(jSONObject.optString("backdropPath"));
                            double dOptDouble = jSONObject.optDouble("rating", 0.0d);
                            int iOptInt = jSONObject.optInt("year", 0);
                            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("actors");
                            if (jSONArrayOptJSONArray != null) {
                                uc.f fVarW = uc.j.w(0, jSONArrayOptJSONArray.length());
                                ArrayList arrayList4 = new ArrayList(dc.m.O(fVarW));
                                Iterator it = fVarW.iterator();
                                while (((uc.e) it).f34761c) {
                                    arrayList4.add(jSONArrayOptJSONArray.getString(((uc.e) it).nextInt()));
                                }
                                arrayList = arrayList4;
                            } else {
                                arrayList = null;
                            }
                            JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("directors");
                            if (jSONArrayOptJSONArray2 != null) {
                                uc.f fVarW2 = uc.j.w(0, jSONArrayOptJSONArray2.length());
                                ArrayList arrayList5 = new ArrayList(dc.m.O(fVarW2));
                                Iterator it2 = fVarW2.iterator();
                                while (((uc.e) it2).f34761c) {
                                    arrayList5.add(jSONArrayOptJSONArray2.getString(((uc.e) it2).nextInt()));
                                }
                                arrayList2 = arrayList5;
                            } else {
                                arrayList2 = null;
                            }
                            JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("genres");
                            if (jSONArrayOptJSONArray3 != null) {
                                uc.f fVarW3 = uc.j.w(0, jSONArrayOptJSONArray3.length());
                                ArrayList arrayList6 = new ArrayList(dc.m.O(fVarW3));
                                Iterator it3 = fVarW3.iterator();
                                while (((uc.e) it3).f34761c) {
                                    arrayList6.add(jSONArrayOptJSONArray3.getString(((uc.e) it3).nextInt()));
                                }
                                arrayList3 = arrayList6;
                            } else {
                                arrayList3 = null;
                            }
                            a aVar = new a(strE, strE2, strE3, dOptDouble, iOptInt, arrayList, arrayList2, arrayList3);
                            cc.n nVar = ag.g0.f588c;
                            file.setLastModified(System.currentTimeMillis() + ag.g0.f586a);
                            return aVar;
                        }
                    } catch (Throwable th6) {
                        try {
                            throw th6;
                        } catch (Throwable th7) {
                            jd.a.c(bufferedInputStream, th6);
                            throw th7;
                        }
                    }
                } catch (Throwable th8) {
                    try {
                        throw th8;
                    } catch (Throwable th9) {
                        jd.a.c(fileInputStream, th8);
                        throw th9;
                    }
                }
            } catch (Exception unused) {
                cc.n nVar2 = ag.g0.f588c;
                return null;
            }
        }
        return null;
    }

    public static String k(String str) {
        if (xc.n.y(str, "/", false)) {
            str = xc.n.g0(str, "/");
        }
        return xc.l.w(str, "tt", false) ? str : "tt".concat(str);
    }

    public static a l(String str) {
        ArrayList arrayList;
        ArrayList arrayList2;
        Integer numN;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("status_code") && jSONObject.optInt("status_code") != 0) {
                cc.n nVar = ag.g0.f588c;
                return null;
            }
            String strE = ag.h0.E(jSONObject.optString("still_path"));
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("guest_stars");
            if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
                arrayList = null;
            } else {
                uc.f fVarW = uc.j.w(0, Math.min(jSONArrayOptJSONArray.length(), 10));
                ArrayList arrayList3 = new ArrayList(dc.m.O(fVarW));
                Iterator it = fVarW.iterator();
                while (((uc.e) it).f34761c) {
                    arrayList3.add(jSONArrayOptJSONArray.getJSONObject(((uc.e) it).nextInt()).optString("name"));
                }
                ArrayList arrayList4 = new ArrayList();
                int size = arrayList3.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList3.get(i10);
                    i10++;
                    if (!xc.n.J((String) obj)) {
                        arrayList4.add(obj);
                    }
                }
                arrayList = arrayList4;
            }
            JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("crew");
            if (jSONArrayOptJSONArray2 != null) {
                uc.f fVarW2 = uc.j.w(0, jSONArrayOptJSONArray2.length());
                ArrayList arrayList5 = new ArrayList(dc.m.O(fVarW2));
                Iterator it2 = fVarW2.iterator();
                while (((uc.e) it2).f34761c) {
                    arrayList5.add(jSONArrayOptJSONArray2.getJSONObject(((uc.e) it2).nextInt()));
                }
                ArrayList arrayList6 = new ArrayList();
                int size2 = arrayList5.size();
                int i11 = 0;
                while (i11 < size2) {
                    Object obj2 = arrayList5.get(i11);
                    i11++;
                    if (kotlin.jvm.internal.l.a(((JSONObject) obj2).optString("job"), "Director")) {
                        arrayList6.add(obj2);
                    }
                }
                ArrayList arrayList7 = new ArrayList(dc.m.O(arrayList6));
                int size3 = arrayList6.size();
                int i12 = 0;
                while (i12 < size3) {
                    Object obj3 = arrayList6.get(i12);
                    i12++;
                    arrayList7.add(((JSONObject) obj3).optString("name"));
                }
                ArrayList arrayList8 = new ArrayList();
                int size4 = arrayList7.size();
                int i13 = 0;
                while (i13 < size4) {
                    Object obj4 = arrayList7.get(i13);
                    i13++;
                    if (!xc.n.J((String) obj4)) {
                        arrayList8.add(obj4);
                    }
                }
                arrayList2 = arrayList8;
            } else {
                arrayList2 = null;
            }
            String strE2 = ag.h0.E(jSONObject.optString("air_date"));
            return new a(ag.h0.E(jSONObject.optString("overview")), strE, strE, jSONObject.optDouble("vote_average", 0.0d), (strE2 == null || (numN = xc.k.n(10, xc.o.r0(4, strE2))) == null) ? 0 : numN.intValue(), arrayList, arrayList2, null);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return null;
        }
    }

    public static a m(String str) {
        ArrayList arrayList;
        ArrayList arrayList2;
        ArrayList arrayList3;
        Integer numN;
        ArrayList arrayList4;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("status_code") && jSONObject.optInt("status_code") != 0) {
                cc.n nVar = ag.g0.f588c;
                return null;
            }
            String strE = ag.h0.E(jSONObject.optString("poster_path"));
            String strE2 = ag.h0.E(jSONObject.optString("backdrop_path"));
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("credits");
            if (jSONObjectOptJSONObject != null) {
                JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("cast");
                if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
                    arrayList4 = null;
                } else {
                    uc.f fVarW = uc.j.w(0, Math.min(jSONArrayOptJSONArray.length(), 10));
                    ArrayList arrayList5 = new ArrayList(dc.m.O(fVarW));
                    Iterator it = fVarW.iterator();
                    while (((uc.e) it).f34761c) {
                        arrayList5.add(jSONArrayOptJSONArray.getJSONObject(((uc.e) it).nextInt()).optString("name"));
                    }
                    arrayList4 = new ArrayList();
                    int size = arrayList5.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayList5.get(i10);
                        i10++;
                        if (!xc.n.J((String) obj)) {
                            arrayList4.add(obj);
                        }
                    }
                }
                JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("crew");
                if (jSONArrayOptJSONArray2 != null) {
                    uc.f fVarW2 = uc.j.w(0, jSONArrayOptJSONArray2.length());
                    ArrayList arrayList6 = new ArrayList(dc.m.O(fVarW2));
                    Iterator it2 = fVarW2.iterator();
                    while (((uc.e) it2).f34761c) {
                        arrayList6.add(jSONArrayOptJSONArray2.getJSONObject(((uc.e) it2).nextInt()));
                    }
                    ArrayList arrayList7 = new ArrayList();
                    int size2 = arrayList6.size();
                    int i11 = 0;
                    while (i11 < size2) {
                        Object obj2 = arrayList6.get(i11);
                        i11++;
                        if (kotlin.jvm.internal.l.a(((JSONObject) obj2).optString("job"), "Director")) {
                            arrayList7.add(obj2);
                        }
                    }
                    ArrayList arrayList8 = new ArrayList(dc.m.O(arrayList7));
                    int size3 = arrayList7.size();
                    int i12 = 0;
                    while (i12 < size3) {
                        Object obj3 = arrayList7.get(i12);
                        i12++;
                        arrayList8.add(((JSONObject) obj3).optString("name"));
                    }
                    ArrayList arrayList9 = new ArrayList();
                    int size4 = arrayList8.size();
                    int i13 = 0;
                    while (i13 < size4) {
                        Object obj4 = arrayList8.get(i13);
                        i13++;
                        if (!xc.n.J((String) obj4)) {
                            arrayList9.add(obj4);
                        }
                    }
                    arrayList2 = arrayList9;
                } else {
                    arrayList2 = null;
                }
                arrayList = arrayList4;
            } else {
                arrayList = null;
                arrayList2 = null;
            }
            JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("genres");
            if (jSONArrayOptJSONArray3 == null || jSONArrayOptJSONArray3.length() <= 0) {
                arrayList3 = null;
            } else {
                uc.f fVarW3 = uc.j.w(0, jSONArrayOptJSONArray3.length());
                ArrayList arrayList10 = new ArrayList(dc.m.O(fVarW3));
                Iterator it3 = fVarW3.iterator();
                while (((uc.e) it3).f34761c) {
                    arrayList10.add(jSONArrayOptJSONArray3.getJSONObject(((uc.e) it3).nextInt()).optString("name"));
                }
                ArrayList arrayList11 = new ArrayList();
                int size5 = arrayList10.size();
                int i14 = 0;
                while (i14 < size5) {
                    Object obj5 = arrayList10.get(i14);
                    i14++;
                    if (!xc.n.J((String) obj5)) {
                        arrayList11.add(obj5);
                    }
                }
                arrayList3 = arrayList11;
            }
            String strE3 = ag.h0.E(jSONObject.optString("overview"));
            double dOptDouble = jSONObject.optDouble("vote_average", 0.0d);
            String strE4 = ag.h0.E(jSONObject.optString("release_date"));
            if (strE4 == null) {
                strE4 = ag.h0.E(jSONObject.optString("first_air_date"));
            }
            return new a(strE3, strE, strE2, dOptDouble, (strE4 == null || (numN = xc.k.n(10, xc.o.r0(4, strE4))) == null) ? 0 : numN.intValue(), arrayList, arrayList2, arrayList3);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return null;
        }
    }
}
