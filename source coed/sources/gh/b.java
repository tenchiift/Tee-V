package gh;

import android.util.JsonReader;
import cc.r;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.y;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import vg.m0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23535a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23536b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f23537c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Serializable f23538d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f23539e;

    public /* synthetic */ b(Object obj, Object obj2, Serializable serializable, Object obj3, int i10) {
        this.f23535a = i10;
        this.f23536b = obj;
        this.f23537c = obj2;
        this.f23538d = serializable;
        this.f23539e = obj3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws JSONException {
        int i10 = this.f23535a;
        Object obj2 = this.f23539e;
        Serializable serializable = this.f23538d;
        Object obj3 = this.f23537c;
        Object obj4 = this.f23536b;
        switch (i10) {
            case 0:
                cc.n nVar = ag.k.f605a;
                ((HashMap) obj4).put((String) obj, ag.k.b((JsonReader) obj3, (String) serializable, ((d) obj2).f23547b));
                return r.f5602a;
            default:
                m0 m0Var = (m0) obj4;
                List<? extends ng.c> list = (List) obj3;
                ArrayList<ng.e> arrayList = (ArrayList) serializable;
                y yVar = (y) obj2;
                JSONArray jSONArray = (JSONArray) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(77532749627392L, strArr);
                int length = jSONArray.length();
                for (int i11 = 0; i11 < length; i11++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i11);
                    HashMap map = new HashMap();
                    Iterator<String> itKeys = jSONObject.keys();
                    ah.a.f(77549929496576L, strArr);
                    while (itKeys.hasNext()) {
                        String next = itKeys.next();
                        map.put(next, jSONObject.optString(next));
                    }
                    m0Var.N(map, list, arrayList, true);
                    yVar.f27029a++;
                }
                return Boolean.TRUE;
        }
    }
}
