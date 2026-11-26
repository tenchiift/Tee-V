package com.huawei.openalliance.ad.ppskit.constant;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class bk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Map<String, String> f14435a;

    static {
        HashMap map = new HashMap();
        f14435a = map;
        map.put(bj.f14399a, "801");
        map.put("imp", "802");
        map.put("phyImp", "803");
        map.put("showstart", "804");
        map.put("click", "805");
        map.put(bj.f14415i, "806");
        map.put(bj.f14417l, "807");
        map.put(bj.f14418m, "808");
        map.put(bj.f14419n, "809");
        map.put(bj.f14420o, "810");
        map.put(bj.f14421p, "811");
        map.put("share", "812");
        map.put(bj.f14423r, "813");
        map.put(bj.f14424s, "814");
        map.put("playEnd", "815");
        map.put("playStart", "816");
        map.put("playPause", "817");
        map.put("playResume", "818");
        map.put("appOpen", "819");
        map.put("download", "820");
        map.put("install", "821");
        map.put(bj.G, "822");
        map.put(bj.H, "823");
        map.put(bj.I, "824");
        map.put(bj.J, "825");
        map.put(bj.K, "826");
        map.put(bj.L, "827");
        map.put(bj.M, "828");
        map.put(bj.N, "829");
        map.put("intentSuccess", "830");
        map.put("intentFail", "831");
        map.put(bj.S, "832");
        map.put(bj.T, "833");
        map.put(bj.U, "834");
        map.put(bj.f14404ae, "835");
        map.put(bj.f14405af, "836");
        map.put(bj.f14406ag, "837");
        map.put(bj.f14428x, "838");
        map.put(bj.f14426v, "839");
        map.put(bj.f14427w, "840");
        map.put(bj.f14407ah, "841");
        map.put(bj.ai, "842");
        map.put(bj.f14416k, "843");
        map.put(bj.ak, "844");
        map.put(bj.al, "845");
        map.put(bj.am, "846");
        map.put(bj.an, "847");
        map.put(bj.ao, "848");
        map.put("easterEggEnd", "849");
        map.put("easterEggClose", "850");
        map.put("easterEggImp", "851");
        map.put("faOpenSuccess", "852");
        map.put("faOpenFail", "853");
        map.put("interactEnd", "854");
        map.put("interactImp", "855");
        map.put(bj.f14408b, "856");
        map.put(bj.f14414h, "857");
        map.put(bj.W, "858");
        map.put(bj.X, "859");
        map.put(bj.Y, "860");
        map.put(bj.f14400aa, "861");
        map.put(bj.f14401ab, "862");
        map.put(bj.f14402ac, "863");
        map.put(bj.f14403ad, "864");
        map.put(bj.aj, "865");
    }

    public static String a(String str) {
        Map<String, String> map = f14435a;
        return !com.huawei.openalliance.ad.ppskit.utils.bv.a(map) ? map.get(str) : "";
    }
}
