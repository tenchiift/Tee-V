package vg;

import ah.d5;
import android.net.Uri;
import android.util.JsonReader;
import android.util.JsonToken;
import com.applovin.sdk.AppLovinEventParameters;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes4.dex */
public final class a1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e1 f35511a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35512a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f35513b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f35514c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f35515d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f35516e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f35517f = 1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public Object f35518g = dc.u.f21755a;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f35519h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f35520i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f35521k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public String f35522l;
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f35523a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f35524b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Integer f35525c;

        public b() {
            this(null, 15);
        }

        public b(Integer num, int i10) {
            boolean z10 = (i10 & 1) == 0;
            boolean z11 = (i10 & 2) == 0;
            num = (i10 & 4) != 0 ? null : num;
            this.f35523a = z10;
            this.f35524b = z11;
            this.f35525c = num;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35526a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f35527b;
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35528a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f35529b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f35530c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f35531d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f35532e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f35533f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f35534g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f35535h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Integer f35536i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f35537k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Double f35538l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public ArrayList f35539m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public String f35540n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public String f35541o;
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35542a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f35543b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f35544c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f35545d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f35546e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f35547f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public ArrayList f35548g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f35549h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Integer f35550i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f35551k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public String f35552l;
    }

    public static final class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35553a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f35554b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f35555c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f35556d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f35557e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f35558f = "mp4";

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f35559g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Double f35560h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f35561i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f35562k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public String f35563l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public String f35564m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Integer f35565n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public String f35566o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public String f35567p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public String f35568q;
    }

    public static final /* synthetic */ class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f35569a;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.STRING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[JsonToken.BEGIN_ARRAY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            f35569a = iArr;
        }
    }

    public a1(e1 e1Var) {
        this.f35511a = e1Var;
    }

    public static ArrayList b(JsonReader jsonReader) throws IOException {
        Object objSingletonList;
        String strE;
        JsonToken jsonTokenPeek = jsonReader.peek();
        int i10 = jsonTokenPeek == null ? -1 : g.f35569a[jsonTokenPeek.ordinal()];
        if (i10 != 1) {
            dc.u uVar = dc.u.f21755a;
            if (i10 != 2) {
                jsonReader.skipValue();
                objSingletonList = uVar;
            } else {
                cc.n nVar = ag.k.f605a;
                try {
                    jsonReader.peek();
                    ArrayList arrayList = new ArrayList();
                    jsonReader.beginArray();
                    while (jsonReader.hasNext()) {
                        JsonToken jsonTokenPeek2 = jsonReader.peek();
                        if ((jsonTokenPeek2 == null ? -1 : g.f35569a[jsonTokenPeek2.ordinal()]) == 1) {
                            strE = ag.h0.E(jsonReader.nextString());
                        } else {
                            jsonReader.skipValue();
                            strE = null;
                        }
                        arrayList.add(strE);
                    }
                    jsonReader.endArray();
                    objSingletonList = arrayList;
                } catch (EOFException unused) {
                    cc.n nVar2 = ag.g0.f588c;
                    objSingletonList = uVar;
                }
            }
        } else {
            objSingletonList = Collections.singletonList(ag.h0.E(jsonReader.nextString()));
        }
        ArrayList arrayListZ = dc.s.Z((Iterable) objSingletonList);
        if (arrayListZ.isEmpty()) {
            return null;
        }
        return arrayListZ;
    }

    public static List c(a1 a1Var, d5.a aVar, int i10) {
        String str;
        String str2;
        ConcurrentLinkedQueue concurrentLinkedQueue;
        boolean z10 = (i10 & 1) == 0;
        boolean z11 = (i10 & 2) == 0;
        boolean z12 = (i10 & 4) == 0;
        if ((i10 & 8) != 0) {
            aVar = null;
        }
        e1 e1Var = a1Var.f35511a;
        ArrayList arrayList = new ArrayList();
        try {
            if (z10) {
                str = (String) vh.f1.f35862r.getValue();
            } else {
                if (!z11) {
                    if (z12) {
                        str = (String) vh.f1.f35864t.getValue();
                    }
                    return dc.u.f21755a;
                }
                str = (String) vh.f1.f35863s.getValue();
            }
            Uri uriP = e1Var.P();
            if (uriP == null) {
                return dc.u.f21755a;
            }
            bg.f.p(uriP.buildUpon().appendPath((String) vh.f1.j.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, e1Var.U()).appendQueryParameter("password", e1Var.Q()).appendQueryParameter("action", str2).toString(), null, false, null, null, null, new ag.g(2, arrayList, str2), 62);
            return arrayList;
        } catch (Exception e10) {
            if (aVar != null && (concurrentLinkedQueue = aVar.f748a) != null) {
                og.a0.a aVar2 = e1Var.f30064a;
                if (aVar2 == null) {
                    aVar2 = null;
                }
                concurrentLinkedQueue.add(androidx.appcompat.app.s.f(aVar2.f29889d, ": ", str2, ": error ", e10.getMessage()));
            }
            ag.g0.b(e10, null);
            return arrayList;
        }
        str2 = str;
    }

    public final e a(String str) {
        String string;
        e1 e1Var = this.f35511a;
        try {
            Uri uriP = e1Var.P();
            if (uriP != null && (string = uriP.toString()) != null) {
                ag.c0 c0VarA = ag.c0.a.a(6, string, null);
                ag.c0.c(c0VarA, (String) vh.f1.j.getValue());
                c0VarA.a(e1Var.U(), AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER);
                c0VarA.a(e1Var.Q(), "password");
                c0VarA.a(vh.f1.u.getValue(), "action");
                c0VarA.a(str, "vod_id");
                String string2 = c0VarA.f570a.toString();
                e eVar = new e();
                bg.f.p(string2, null, false, null, null, null, new ag.f(4, eVar, this), 62);
                return eVar;
            }
        } catch (IllegalStateException unused) {
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        return null;
    }
}
