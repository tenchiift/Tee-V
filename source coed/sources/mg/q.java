package mg;

import android.util.Base64;
import java.util.LinkedHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28437a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ r f28438b;

    public /* synthetic */ q(int i10, r rVar) {
        this.f28437a = i10;
        this.f28438b = rVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws JSONException {
        String str = (String) obj2;
        String[] strArr = xa.k.f36809a;
        ah.a.f(476741369856L, strArr);
        ah.a.f(493921239040L, strArr);
        int iOrdinal = ((cg.l) obj).ordinal();
        if (iOrdinal != 10 && iOrdinal != 11) {
            return null;
        }
        int i10 = this.f28437a;
        r rVar = this.f28438b;
        if (i10 < 1) {
            rVar.getClass();
            JSONArray jSONArray = new JSONArray(new String(Base64.decode(str, 0), xc.a.f36811b));
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            int length = jSONArray.length();
            for (int i11 = 0; i11 < length; i11++) {
                String string = jSONArray.getString(i11);
                linkedHashMap.put(new JSONObject(string).getString(ah.a.f(287762808832L, strArr)), string);
            }
            return linkedHashMap;
        }
        rVar.getClass();
        JSONArray jSONArray2 = new JSONArray(str);
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        int length2 = jSONArray2.length();
        for (int i12 = 0; i12 < length2; i12++) {
            JSONArray jSONArray3 = jSONArray2.getJSONArray(i12);
            JSONObject jSONObject = jSONArray3.getJSONObject(jSONArray3.length() - 1);
            int length3 = jSONArray3.length() - 1;
            for (int i13 = 0; i13 < length3; i13++) {
                String string2 = jSONArray3.getString(i13);
                jSONObject.put(ah.a.f(300647710720L, strArr), string2);
                linkedHashMap2.put(string2, jSONObject.toString());
            }
        }
        return linkedHashMap2;
    }
}
