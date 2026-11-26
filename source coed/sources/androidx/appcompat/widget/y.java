package androidx.appcompat.widget;

import android.content.ContentResolver;
import android.provider.Settings;
import android.telephony.CellSignalStrengthNr;
import androidx.recyclerview.widget.RecyclerView;
import com.applovin.impl.j5;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.google.android.material.carousel.MaskableFrameLayout;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class y implements com.applovin.impl.sdk.m.d, d7.o.a, p9.d, l9.k.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2176a;

    public /* synthetic */ y(int i10) {
        this.f2176a = i10;
    }

    public static /* bridge */ /* synthetic */ Class c() {
        return CellSignalStrengthNr.class;
    }

    public static String d(RecyclerView recyclerView, StringBuilder sb2) {
        sb2.append(recyclerView.C());
        return sb2.toString();
    }

    public static String e(String str, String str2) {
        return str + str2;
    }

    public static String f(StringBuilder sb2, int i10, char c10) {
        sb2.append(i10);
        sb2.append(c10);
        return sb2.toString();
    }

    public static JSONArray g(JSONObject jSONObject, String str) {
        return JsonUtils.getJSONArray(jSONObject, str, new JSONArray());
    }

    public static JSONObject h(j5 j5Var, String str) {
        return j5Var.a(str, new JSONObject());
    }

    public static void i(HashMap map, String str, Integer num, int i10, String str2) {
        map.put(str, num);
        map.put(str2, Integer.valueOf(i10));
    }

    @Override // com.applovin.impl.sdk.m.d
    public String a(ContentResolver contentResolver, String str) {
        return Settings.Global.getString(contentResolver, str);
    }

    @Override // l9.k.b
    public l9.d a(l9.d dVar) {
        int i10 = MaskableFrameLayout.f11537c;
        return dVar instanceof l9.a ? new l9.c(((l9.a) dVar).f27525a) : dVar;
    }

    @Override // p9.d
    public Object apply(Object obj) {
        return (s5.j) obj;
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f2176a) {
            case 8:
                bVar.Q();
                break;
            case 9:
                bVar.a();
                break;
            default:
                bVar.V();
                break;
        }
    }
}
