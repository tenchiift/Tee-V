package pg;

import ah.m1;
import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.util.SparseBooleanArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import c5.d1;
import c5.f1;
import c5.g1;
import c5.i0;
import c5.n1;
import c5.q1;
import c5.t0;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.trackselection.DefaultTrackSelector;
import com.google.android.exoplayer2.ui.TrackSelectionView;
import com.huawei.hms.framework.common.NetworkUtil;
import d7.j0;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import kg.g3;
import studio.scillarium.ottnavigator.R;
import vh.h0;

/* JADX INFO: loaded from: classes4.dex */
public final class e {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final n1 f31012a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pg.d f31013b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final pg.c f31014c;

        public a(n1 n1Var, pg.d dVar, pg.c cVar) {
            this.f31012a = n1Var;
            this.f31013b = dVar;
            this.f31014c = cVar;
        }
    }

    public static class b implements g1.b {
        @Override // c5.g1.b
        public /* synthetic */ void C(TrackGroupArray trackGroupArray, b7.g gVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void E(int i10) {
        }

        @Override // c5.g1.b
        public final void H(d1 d1Var) {
            boolean z10 = d1Var instanceof c5.m;
            Exception exc = d1Var;
            if (z10) {
                c5.m mVar = (c5.m) d1Var;
                int i10 = mVar.f5092c;
                if (i10 == 0) {
                    d7.a.d(i10 == 0);
                    Throwable cause = mVar.getCause();
                    cause.getClass();
                    exc = (IOException) cause;
                } else if (i10 == 1) {
                    d7.a.d(i10 == 1);
                    Throwable cause2 = mVar.getCause();
                    cause2.getClass();
                    exc = (Exception) cause2;
                } else {
                    if (i10 != 2) {
                        return;
                    }
                    d7.a.d(i10 == 2);
                    Throwable cause3 = mVar.getCause();
                    cause3.getClass();
                    exc = (RuntimeException) cause3;
                }
            }
            a(exc, exc.getCause());
        }

        @Override // c5.g1.b
        public final /* synthetic */ void J(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void L(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void P(int i10, g1.e eVar, g1.e eVar2) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void R(t0 t0Var, int i10) {
        }

        @Override // c5.g1.b
        public /* synthetic */ void S(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void V(d1 d1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void Z(boolean z10) {
        }

        public void a(Exception exc, Throwable th2) {
            throw null;
        }

        @Override // c5.g1.b
        public final /* synthetic */ void f() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void g(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void h(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void i(g1 g1Var, g1.c cVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void j(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void k(u0 u0Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void m(f1 f1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void n(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void p(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void t(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void w(g1.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void x(q1 q1Var, int i10) {
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final TrackGroupArray f31015a;

        public c(TrackGroupArray trackGroupArray) {
            this.f31015a = trackGroupArray;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final DefaultTrackSelector f31016a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f31017b;

        public d(DefaultTrackSelector defaultTrackSelector, int i10) {
            this.f31016a = defaultTrackSelector;
            this.f31017b = i10;
        }

        public final void a(final Activity activity, pc.l lVar) {
            int i10;
            DefaultTrackSelector defaultTrackSelector = this.f31016a;
            com.google.android.exoplayer2.trackselection.c.a aVar = defaultTrackSelector.f10094c;
            aVar.getClass();
            DefaultTrackSelector.Parameters parameters = defaultTrackSelector.f9994e.get();
            int i11 = aVar.f10095a;
            int i12 = 0;
            while (i12 < i11) {
                TrackGroupArray trackGroupArray = aVar.f10097c[i12];
                if (trackGroupArray.f9692a != 0 && (i10 = aVar.f10096b[i12]) == this.f31017b && (i10 == 1 || i10 == 2 || i10 == 3)) {
                    boolean z10 = parameters.I.get(i12);
                    Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride> map = parameters.H.get(i12);
                    DefaultTrackSelector.SelectionOverride selectionOverride = map != null ? map.get(trackGroupArray) : null;
                    List listSingletonList = selectionOverride != null ? Collections.singletonList(selectionOverride) : dc.u.f21755a;
                    androidx.appcompat.app.g.a aVar2 = new androidx.appcompat.app.g.a(activity);
                    View viewInflate = LayoutInflater.from(activity).inflate(R.layout.exo_track_selection_dialog, (ViewGroup) null);
                    aVar2.setNegativeButton(android.R.string.cancel, new DialogInterface.OnClickListener() { // from class: pg.f
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i13) {
                            if (activity.isFinishing()) {
                                return;
                            }
                            dialogInterface.cancel();
                        }
                    });
                    aVar2.setView(viewInflate);
                    androidx.appcompat.app.g gVarCreate = aVar2.create();
                    TrackSelectionView trackSelectionView = (TrackSelectionView) viewInflate.findViewById(R.id.exo_track_selection_view);
                    trackSelectionView.setShowDisableOption(true);
                    trackSelectionView.setAllowMultipleOverrides(false);
                    trackSelectionView.setAllowAdaptiveSelections(true);
                    g gVar = new g(parameters, i12, lVar, aVar, this, gVarCreate);
                    trackSelectionView.f10172k = aVar;
                    trackSelectionView.f10173l = i12;
                    trackSelectionView.f10175n = z10;
                    trackSelectionView.f10176o = gVar;
                    int size = trackSelectionView.f10170h ? listSingletonList.size() : Math.min(listSingletonList.size(), 1);
                    for (int i13 = 0; i13 < size; i13++) {
                        DefaultTrackSelector.SelectionOverride selectionOverride2 = (DefaultTrackSelector.SelectionOverride) listSingletonList.get(i13);
                        trackSelectionView.f10168f.put(selectionOverride2.f9999a, selectionOverride2);
                    }
                    trackSelectionView.c();
                    gVarCreate.show();
                    return;
                }
                i12++;
                lVar = lVar;
            }
        }

        public final boolean b() {
            int i10;
            com.google.android.exoplayer2.trackselection.c.a aVar = this.f31016a.f10094c;
            if (aVar != null) {
                int i11 = aVar.f10095a;
                for (int i12 = 0; i12 < i11; i12++) {
                    if (aVar.f10097c[i12].f9692a != 0 && (i10 = aVar.f10096b[i12]) == this.f31017b && (i10 == 1 || i10 == 2 || i10 == 3)) {
                        return true;
                    }
                }
            }
            return false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:63:0x0142  */
    /* JADX WARN: Type inference failed for: r3v17, types: [java.lang.Object, java.util.Map] */
    public static a a(Context context, ng.e eVar, boolean z10, String str, boolean z11, int i10) {
        char c10;
        Integer numValueOf;
        pg.c cVar;
        int i11;
        m1 m1VarQ;
        String strA;
        Integer numN;
        m1 m1VarQ2;
        boolean z12 = (i10 & 4) != 0 ? false : z10;
        boolean z13 = (i10 & 8) == 0;
        String str2 = (i10 & 16) != 0 ? null : str;
        boolean z14 = (i10 & 32) != 0 ? false : z11;
        d7.p.f21544a = NetworkUtil.UNAVAILABLE;
        d7.p.f21545b = false;
        pg.d dVar = new pg.d(context, new com.google.android.exoplayer2.trackselection.a.b());
        dc.w wVar = dc.w.f21757a;
        dVar.f31009k = wVar;
        dVar.f31010l = wVar;
        dVar.f31011m = wVar;
        DefaultTrackSelector.c cVar2 = new DefaultTrackSelector.c(context);
        cVar2.a(new String[0]);
        String[] strArrK = h0.k(4);
        cVar2.c((String[]) Arrays.copyOf(strArrK, strArrK.length));
        cVar2.C = true;
        cVar2.B = true;
        cVar2.A = true;
        cVar2.f10020y = true;
        cVar2.f10021z = true;
        cVar2.f10018w = true;
        cVar2.E = true;
        cVar2.G = true;
        if (((int) g3.P3.t(true)) == -1) {
            SparseBooleanArray sparseBooleanArray = cVar2.I;
            if (!sparseBooleanArray.get(3)) {
                sparseBooleanArray.put(3, true);
            }
            c10 = 0;
        } else {
            String[] strArrK2 = h0.k(2);
            String[] strArr = (String[]) Arrays.copyOf(strArrK2, strArrK2.length);
            q9.r.b bVar = q9.r.f31581b;
            q9.r.a aVar = new q9.r.a();
            strArr.getClass();
            for (String str3 : strArr) {
                str3.getClass();
                aVar.b(j0.F(str3));
            }
            c10 = 0;
            cVar2.f10074r = aVar.c();
        }
        int iT = (int) g3.f26710m0.t(true);
        if (iT == -1) {
            cVar2.u = true;
        } else if (iT == 1) {
            cVar2.f10077v = true;
        }
        if (eVar == null || (m1VarQ2 = eVar.q()) == null) {
            numValueOf = null;
        } else {
            Integer num = (Integer) m1VarQ2.u.get("tun");
            numValueOf = Integer.valueOf(num != null ? num.intValue() : 0);
        }
        int iT2 = (int) g3.f26727p0.t(true);
        Integer numValueOf2 = Integer.valueOf(iT2);
        if (iT2 == 0) {
            numValueOf2 = null;
        }
        Integer[] numArr = new Integer[2];
        numArr[c10] = numValueOf;
        numArr[1] = numValueOf2;
        ArrayList arrayListV = dc.k.v(numArr);
        int size = arrayListV.size();
        int i12 = 0;
        while (i12 < size) {
            Object obj = arrayListV.get(i12);
            i12++;
            int iIntValue = ((Number) obj).intValue();
            if (iIntValue == 1 || iIntValue == -1) {
                cVar2.F = iIntValue == 1;
                break;
            }
        }
        dVar.j(new DefaultTrackSelector.Parameters(cVar2));
        if (z14) {
            cVar = new pg.c();
            e5.g.a aVar2 = e5.g.a.f22197e;
            cVar.f31006i = e5.g.f22196a;
            cVar.f31007k = new byte[0];
        } else {
            cVar = null;
        }
        h hVar = new h(context, z13, cVar);
        if (z12 || g3.o0.l(true)) {
            i11 = 2;
        } else if ((eVar == null || (m1VarQ = eVar.q()) == null) ? false : kotlin.jvm.internal.l.a(m1VarQ.f902k, Boolean.TRUE)) {
            i11 = 2;
        } else {
            i11 = 1;
        }
        hVar.f5087b = i11;
        hVar.f5088c = true;
        c7.m mVar = new c7.m();
        int[] iArr = qg.b.f31812a;
        int i13 = qg.b.f31812a[qg.b.a(uc.j.q(qg.b.b(eVar == null), 0, 4), eVar, str2)];
        int i14 = qg.b.f31813b[qg.b.a(uc.j.q(qg.b.b(eVar == null), 0, 4), eVar, str2)];
        c5.j.a(i14, "bufferForPlaybackMs", 0, "0");
        c5.j.a(i14, "bufferForPlaybackAfterRebufferMs", 0, "0");
        c5.j.a(i13, "minBufferMs", i14, "bufferForPlaybackMs");
        c5.j.a(i13, "minBufferMs", i14, "bufferForPlaybackAfterRebufferMs");
        c5.j.a(i13, "maxBufferMs", i13, "minBufferMs");
        c5.j jVar = new c5.j(mVar, i13, i13, i14, i14);
        c7.o.a aVar3 = new c7.o.a(context);
        HashMap map = aVar3.f5459b;
        for (Integer num2 : map.keySet()) {
            num2.getClass();
            map.put(num2, 2147483647L);
        }
        c7.o oVar = new c7.o(aVar3.f5458a, aVar3.f5459b, aVar3.f5460c, aVar3.f5461d, aVar3.f5462e);
        n1.a aVar4 = new n1.a(context, hVar);
        d7.a.d(!aVar4.f5188s);
        aVar4.f5174d = dVar;
        d7.a.d(!aVar4.f5188s);
        aVar4.f5176f = jVar;
        d7.a.d(!aVar4.f5188s);
        aVar4.f5177g = oVar;
        d7.a.d(!aVar4.f5188s);
        aVar4.f5188s = true;
        n1 n1Var = new n1(aVar4);
        c5.m1 m1Var = new c5.m1(3000000L, 3000000L);
        n1Var.i0();
        i0 i0Var = n1Var.f5150d;
        if (!i0Var.A.equals(m1Var)) {
            i0Var.A = m1Var;
            i0Var.f5043h.f5105g.d(5, m1Var).b();
        }
        dVar.f31008i = n1Var;
        if (eVar != null && (strA = eVar.a("vt")) != null && (numN = xc.k.n(10, strA)) != null) {
            dVar.j = Integer.valueOf(numN.intValue() - 1);
        }
        cc.n nVar = p.f31064a;
        p.f31066c = 0.0d;
        return new a(n1Var, dVar, cVar);
    }

    public static List b(n1 n1Var, DefaultTrackSelector defaultTrackSelector, int i10) {
        c cVar;
        com.google.android.exoplayer2.trackselection.c.a aVar;
        if (defaultTrackSelector == null || (aVar = defaultTrackSelector.f10094c) == null) {
            cVar = null;
            break;
        }
        int i11 = aVar.f10095a;
        int i12 = 0;
        while (true) {
            if (i12 >= i11) {
                cVar = null;
                break;
            }
            TrackGroupArray trackGroupArray = aVar.f10097c[i12];
            if (trackGroupArray.f9692a != 0 && n1Var != null && n1Var.V(i12) == i10) {
                cVar = new c(trackGroupArray);
                break;
            }
            i12++;
        }
        if (cVar == null) {
            return dc.u.f21755a;
        }
        TrackGroupArray trackGroupArray2 = cVar.f31015a;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        com.google.android.exoplayer2.ui.b bVar2 = new com.google.android.exoplayer2.ui.b(studio.scillarium.ottnavigator.b.a.a().getResources());
        ArrayList arrayList = new ArrayList();
        int i13 = trackGroupArray2.f9692a;
        for (int i14 = 0; i14 < i13; i14++) {
            TrackGroup trackGroup = trackGroupArray2.f9693b[i14];
            int i15 = trackGroup.f9688a;
            if (i15 != 0) {
                for (int i16 = 0; i16 < i15; i16++) {
                    Format format = trackGroup.f9689b[i16];
                    qg.d dVar = new qg.d(bVar2.j(format), (i14 * 100) + i16, format.f9417c, format.f9416b);
                    if (i10 == 1) {
                        dVar.f31821f = new cc.j(Integer.valueOf(format.f9437y), Integer.valueOf(format.f9438z));
                    } else if (i10 == 2) {
                        dVar.f31820e = new cc.o(Integer.valueOf(format.f9430q), Integer.valueOf(format.f9431r), Float.valueOf(format.f9432s));
                    }
                    arrayList.add(dVar);
                }
            }
        }
        return arrayList;
    }
}
