package kg;

import ah.v4;
import android.app.Activity;
import com.ctc.wstx.cfg.InputConfigFlags;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public class z0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f26987a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.l<k, String> f26988b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.l<k, CharSequence> f26989c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final pc.l<k, CharSequence> f26990d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.l<k, Object> f26991e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final pc.l<k, Integer> f26992f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final pc.l<k, gg.a> f26993g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final g3 f26994h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final cg.z f26995i;
    public final pc.l<k, Map<String, String>> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final pc.l<k, List<String>> f26996k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final pc.l<k, List<String>> f26997l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final pc.l<k, Boolean> f26998m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final List<z0> f26999n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final pc.l<k, cc.r> f27000o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final pc.l<k, cc.r> f27001p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final boolean f27002q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final pc.l<k, cc.r> f27003r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f27004s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f27005t;
    public final boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final boolean f27006v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final Integer f27007w;

    public z0() {
        this(false, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, false, null, false, false, false, false, 8388607);
    }

    public z0(boolean z10, pc.l lVar, pc.l lVar2, pc.l lVar3, pc.l lVar4, pc.l lVar5, pc.l lVar6, g3 g3Var, cg.z zVar, pc.l lVar7, pc.l lVar8, pc.l lVar9, pc.l lVar10, List list, pc.l lVar11, pc.l lVar12, boolean z11, pc.l lVar13, boolean z12, boolean z13, boolean z14, boolean z15, int i10) {
        boolean z16 = (i10 & 1) != 0 ? false : z10;
        pc.l lVar14 = (i10 & 2) != 0 ? null : lVar;
        pc.l lVar15 = (i10 & 4) != 0 ? null : lVar2;
        pc.l lVar16 = (i10 & 8) != 0 ? null : lVar3;
        pc.l lVar17 = (i10 & 16) != 0 ? null : lVar4;
        pc.l lVar18 = (i10 & 32) != 0 ? null : lVar5;
        pc.l lVar19 = (i10 & 64) != 0 ? null : lVar6;
        g3 g3Var2 = (i10 & 128) != 0 ? null : g3Var;
        cg.z zVar2 = (i10 & 256) != 0 ? null : zVar;
        pc.l lVar20 = (i10 & 512) != 0 ? null : lVar7;
        pc.l lVar21 = (i10 & 1024) != 0 ? null : lVar8;
        pc.l lVar22 = (i10 & 2048) != 0 ? null : lVar9;
        pc.l v4Var = (i10 & 4096) != 0 ? new v4(14) : lVar10;
        List list2 = (i10 & 8192) != 0 ? null : list;
        pc.l lVar23 = (i10 & 16384) != 0 ? null : lVar11;
        pc.l lVar24 = (i10 & 32768) != 0 ? null : lVar12;
        boolean z17 = (i10 & 65536) != 0 ? false : z11;
        pc.l lVar25 = (i10 & InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID) != 0 ? null : lVar13;
        boolean z18 = (i10 & InputConfigFlags.CFG_LAZY_PARSING) != 0 ? false : z12;
        boolean z19 = (i10 & 524288) != 0 ? false : z13;
        boolean z20 = (i10 & 1048576) != 0 ? false : z14;
        boolean z21 = (i10 & InputConfigFlags.CFG_XMLID_TYPING) != 0 ? true : z15;
        Integer num = (i10 & InputConfigFlags.CFG_XMLID_UNIQ_CHECKS) != 0 ? null : 1;
        this.f26987a = z16;
        this.f26988b = lVar14;
        this.f26989c = lVar15;
        this.f26990d = lVar16;
        this.f26991e = lVar17;
        this.f26992f = lVar18;
        this.f26993g = lVar19;
        this.f26994h = g3Var2;
        this.f26995i = zVar2;
        this.j = lVar20;
        this.f26996k = lVar21;
        this.f26997l = lVar22;
        this.f26998m = v4Var;
        this.f26999n = list2;
        this.f27000o = lVar23;
        this.f27001p = lVar24;
        this.f27002q = z17;
        this.f27003r = lVar25;
        this.f27004s = z18;
        this.f27005t = z19;
        this.u = z20;
        this.f27006v = z21;
        this.f27007w = num;
    }

    public final void a(Activity activity, z0 z0Var) {
        k kVar = new k(activity);
        kVar.f26835k = z0Var;
        v0.f(kVar, this, null, null, 12);
    }
}
