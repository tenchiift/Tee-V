package ih;

import ag.h0;
import android.content.SharedPreferences;
import dc.s;
import dc.u;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kg.g3;
import org.xmlpull.v1.XmlPullParser;
import studio.scillarium.ottnavigator.b;
import vh.z;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f24587a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedHashMap f24588b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f24589c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f24590d;

    /* JADX INFO: renamed from: ih.a$a, reason: collision with other inner class name */
    public static final class C0251a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f24591a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f24592b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f24593c;

        public C0251a() {
            this(0);
        }

        public C0251a(int i10) {
            this.f24591a = "";
            this.f24592b = null;
            this.f24593c = null;
        }
    }

    public a() {
        ArrayList arrayList = new ArrayList();
        this.f24587a = arrayList;
        this.f24588b = new LinkedHashMap();
        this.f24589c = new ArrayList();
        this.f24590d = new ArrayList();
        b bVar = b.f33462g;
        b bVarA = b.a.a();
        String language = z.f36032b;
        if (language == null) {
            SharedPreferences sharedPreferencesA = s1.a.a(bVarA == null ? b.a.a() : bVarA);
            language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
            language = language == null ? Locale.getDefault().getLanguage() : language;
            String strE = h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
            language = strE != null ? strE : language;
            z.f36032b = language;
        }
        arrayList.add(language);
        Iterator it = g3.s(g3.f26768w1, ',').iterator();
        while (it.hasNext()) {
            try {
                this.f24587a.add(new Locale(((String) it.next()).toLowerCase(Locale.ROOT)).getLanguage());
            } catch (Throwable unused) {
            }
        }
        this.f24587a.add("xx");
        this.f24587a.add("en");
    }

    public static String a(kh.b bVar) {
        String strE;
        XmlPullParser xmlPullParser = bVar.f27017a;
        String str = null;
        if (xmlPullParser.getAttributeCount() > 0 && (strE = h0.E(xmlPullParser.getAttributeValue(null, "lang"))) != null) {
            for (int i10 = 0; i10 < strE.length(); i10++) {
                char cCharAt = strE.charAt(i10);
                if ('a' > cCharAt || cCharAt >= '{') {
                    strE = strE.toLowerCase(Locale.ROOT);
                    break;
                }
            }
            str = strE;
        }
        return str == null ? "xx" : str;
    }

    public final C0251a b(String str) {
        C0251a c0251a;
        LinkedHashMap linkedHashMap = this.f24588b;
        Object obj = linkedHashMap.get(str);
        Object obj2 = obj;
        if (obj == null) {
            ArrayList arrayList = this.f24590d;
            if (arrayList.isEmpty()) {
                c0251a = new C0251a(0);
            } else {
                C0251a c0251a2 = (C0251a) arrayList.remove(arrayList.size() - 1);
                c0251a2.f24591a = "";
                c0251a2.f24592b = null;
                c0251a2.f24593c = null;
                c0251a = c0251a2;
            }
            linkedHashMap.put(str, c0251a);
            obj2 = c0251a;
        }
        return (C0251a) obj2;
    }

    public final List<C0251a> c() {
        ArrayList arrayList = this.f24589c;
        if (arrayList.isEmpty()) {
            LinkedHashMap linkedHashMap = this.f24588b;
            if (linkedHashMap.isEmpty()) {
                return u.f21755a;
            }
            if (linkedHashMap.size() == 1) {
                arrayList.add(((Map.Entry) s.a0(linkedHashMap.entrySet())).getValue());
                return arrayList;
            }
            ArrayList arrayList2 = this.f24587a;
            int size = arrayList2.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList2.get(i10);
                i10++;
                String str = (String) obj;
                if (linkedHashMap.containsKey(str)) {
                    arrayList.add(linkedHashMap.get(str));
                }
            }
            Iterator it = linkedHashMap.entrySet().iterator();
            while (it.hasNext()) {
                C0251a c0251a = (C0251a) ((Map.Entry) it.next()).getValue();
                if (!arrayList.contains(c0251a)) {
                    arrayList.add(c0251a);
                }
            }
        }
        return arrayList;
    }
}
