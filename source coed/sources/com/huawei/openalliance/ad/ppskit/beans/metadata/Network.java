package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.content.Context;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class Network {

    @a
    private List<CellInfo> cellInfo;
    private int type;

    public Network() {
        this.type = 0;
        this.cellInfo = new ArrayList(4);
    }

    public Network(Context context, boolean z10) {
        Pair<Integer, Pair<String, String>> pairF;
        this.type = 0;
        this.cellInfo = new ArrayList(4);
        this.type = cf.d(context);
        if (!z10 || (pairF = cf.f(context)) == null) {
            return;
        }
        CellInfo cellInfo = new CellInfo();
        cellInfo.a(pairF);
        this.cellInfo.add(cellInfo);
    }

    public int a() {
        return this.type;
    }

    public void a(int i10) {
        this.type = i10;
    }

    public void a(List<CellInfo> list) {
        this.cellInfo = list;
    }

    public List<CellInfo> b() {
        return this.cellInfo;
    }
}
