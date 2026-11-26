package o7;

import android.app.UiModeManager;
import android.content.Context;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import android.view.View;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t implements com.google.android.gms.common.api.internal.l, u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f29727a;

    public /* synthetic */ t(Object obj) {
        this.f29727a = obj;
    }

    public t(String str) {
        str.getClass();
        this.f29727a = str;
    }

    public /* synthetic */ t(z zVar, String[] strArr) {
        this.f29727a = strArr;
    }

    public JSONObject a(View view) {
        int currentModeType;
        JSONObject jSONObjectA = ta.a.a(0, 0, 0, 0);
        UiModeManager uiModeManager = b5.i.f4488b;
        try {
            jSONObjectA.put("noOutputDevice", ta.a.C0364a.f34415a[((uiModeManager == null || (currentModeType = uiModeManager.getCurrentModeType()) == 1 || currentModeType != 4) ? oa.h.f29780b : ta.c.f34416a).ordinal()] == 1);
            return jSONObjectA;
        } catch (JSONException e10) {
            Log.e("OMIDLIB", "Error with setting output device status", e10);
            return jSONObjectA;
        }
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) throws RemoteException {
        String[] strArr = (String[]) this.f29727a;
        w wVar = new w((TaskCompletionSource) obj2);
        h hVar = (h) ((a0) obj).v();
        Parcel parcelU0 = hVar.U0();
        com.google.android.gms.internal.cast.c0.c(parcelU0, wVar);
        parcelU0.writeStringArray(strArr);
        hVar.u1(parcelU0, 5);
    }

    public String b(List list) {
        Iterator it = list.iterator();
        StringBuilder sb2 = new StringBuilder();
        try {
            if (it.hasNext()) {
                Object next = it.next();
                next.getClass();
                sb2.append(next instanceof CharSequence ? (CharSequence) next : next.toString());
                while (it.hasNext()) {
                    sb2.append((CharSequence) this.f29727a);
                    Object next2 = it.next();
                    next2.getClass();
                    sb2.append(next2 instanceof CharSequence ? (CharSequence) next2 : next2.toString());
                }
            }
            return sb2.toString();
        } catch (IOException e10) {
            throw new AssertionError(e10);
        }
    }

    public void c() {
        try {
            ((pc.a) this.f29727a).invoke();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // bc.a
    public Object get() {
        return new t3.h((Context) ((u3.c) this.f29727a).f34620a, new a4.c(), new a4.b());
    }
}
