package com.google.android.gms.internal.cast;

import android.util.JsonReader;
import android.util.SparseArray;
import com.google.android.gms.cast.SessionState;
import com.google.android.gms.tasks.OnSuccessListener;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements OnSuccessListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f11011a;

    public h(int i10) {
        switch (i10) {
            case 3:
                this.f11011a = new SparseArray();
                break;
            default:
                this.f11011a = new HashMap();
                break;
        }
    }

    public List a(ArrayList arrayList) {
        HashMap map = (HashMap) this.f11011a;
        if (arrayList.isEmpty()) {
            return null;
        }
        if (arrayList.size() == 1) {
            String str = (String) arrayList.iterator().next();
            Object objX0 = map.get(str);
            if (objX0 == null) {
                objX0 = dc.s.x0(arrayList);
                map.put(str, objX0);
            }
            return (List) objX0;
        }
        Object objX1 = dc.s.x0(arrayList);
        String strH0 = dc.s.h0((Iterable) objX1, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62);
        Object obj = map.get(strH0);
        if (obj == null) {
            map.put(strH0, objX1);
        } else {
            objX1 = obj;
        }
        return (List) objX1;
    }

    public ArrayList b(JsonReader jsonReader) throws IOException {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        cc.n nVar = ag.k.f605a;
        ag.k.g(jsonReader, new jh.h(jsonReader, arrayList, arrayList2, this, 0));
        return arrayList;
    }

    @Override // com.google.android.gms.tasks.OnSuccessListener
    public void onSuccess(Object obj) {
        i iVar = (i) this.f11011a;
        SessionState sessionState = (SessionState) obj;
        if (sessionState == null) {
            return;
        }
        iVar.f11021e = sessionState;
        l5<Void> l5Var = iVar.f11020d;
        if (l5Var != null) {
            l5Var.h();
        }
    }
}
