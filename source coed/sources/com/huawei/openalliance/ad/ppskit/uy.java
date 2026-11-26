package com.huawei.openalliance.ad.ppskit;

import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public interface uy {
    Pair<String, Map<Integer, AdContentRsp>> a(String str, String str2, String str3, long j, Set<Integer> set);

    AdContentRsp a(String str, AdSlotParam adSlotParam, int i10);

    AdContentRsp a(String str, AdSlotParam adSlotParam, int i10, int i11);

    AdContentRsp a(String str, AdSlotParam adSlotParam, String str2);

    AdContentRsp a(String str, AdSlotParam adSlotParam, String str2, int i10, List<String> list);

    AdContentRsp a(String str, AdSlotParam adSlotParam, boolean z10);

    void a(String str, AdContentRsp adContentRsp, AdSlotParam adSlotParam, vl vlVar, ux uxVar, long j, boolean z10);

    void a(String str, AdContentRsp adContentRsp, AdSlotParam adSlotParam, vl vlVar, ux uxVar, long j, boolean z10, int i10);

    void a(String str, AdContentRsp adContentRsp, tj tjVar, long j);

    void a(String str, AdContentRsp adContentRsp, vl vlVar, int i10, long j, boolean z10);

    AdContentReq b(String str, AdSlotParam adSlotParam, int i10);

    AdContentRsp b(String str, AdSlotParam adSlotParam, boolean z10);

    void b(String str);
}
