package com.google.android.gms.internal.cast;

import com.google.android.gms.cast.AdBreakClipInfo;
import com.google.android.gms.cast.AdBreakInfo;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.framework.media.widget.CastSeekBar;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class j extends m7.a implements k7.d.InterfaceC0260d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CastSeekBar f11029b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f11030c = 1000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final bg.g f11031d;

    public j(CastSeekBar castSeekBar, bg.g gVar) {
        this.f11029b = castSeekBar;
        this.f11031d = gVar;
        h();
    }

    @Override // k7.d.InterfaceC0260d
    public final void a(long j) {
        g();
        f();
    }

    @Override // m7.a
    public final void b() {
        h();
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        k7.d dVar = this.f28250a;
        if (dVar != null) {
            dVar.b(this, this.f11030c);
        }
        h();
    }

    @Override // m7.a
    public final void e() {
        k7.d dVar = this.f28250a;
        if (dVar != null) {
            dVar.q(this);
        }
        this.f28250a = null;
        h();
    }

    public final void f() {
        k7.d dVar = this.f28250a;
        CastSeekBar castSeekBar = this.f11029b;
        if (dVar == null || !dVar.p()) {
            castSeekBar.f10598d = null;
            castSeekBar.postInvalidate();
            return;
        }
        int iC = (int) dVar.c();
        MediaStatus mediaStatusG = dVar.g();
        AdBreakClipInfo adBreakClipInfoF = mediaStatusG != null ? mediaStatusG.f() : null;
        int i10 = adBreakClipInfoF != null ? (int) adBreakClipInfoF.f10333c : iC;
        if (iC < 0) {
            iC = 0;
        }
        if (i10 < 0) {
            i10 = 1;
        }
        if (iC > i10) {
            i10 = iC;
        }
        castSeekBar.f10598d = new n7.b(iC, i10);
        castSeekBar.postInvalidate();
    }

    public final void g() {
        k7.d dVar = this.f28250a;
        CastSeekBar castSeekBar = this.f11029b;
        if (dVar == null || !dVar.j() || dVar.p()) {
            castSeekBar.setEnabled(false);
        } else {
            castSeekBar.setEnabled(true);
        }
        n7.c cVar = new n7.c();
        bg.g gVar = this.f11031d;
        cVar.f28912a = gVar.a();
        cVar.f28913b = gVar.b();
        cVar.f28914c = (int) (-gVar.g());
        k7.d dVar2 = this.f28250a;
        cVar.f28915d = (dVar2 != null && dVar2.j() && dVar2.y()) ? gVar.e() : gVar.a();
        k7.d dVar3 = this.f28250a;
        cVar.f28916e = (dVar3 != null && dVar3.j() && dVar3.y()) ? gVar.d() : gVar.a();
        k7.d dVar4 = this.f28250a;
        cVar.f28917f = dVar4 != null && dVar4.j() && dVar4.y();
        if (castSeekBar.f10596b) {
            return;
        }
        n7.c cVar2 = new n7.c();
        cVar2.f28912a = cVar.f28912a;
        cVar2.f28913b = cVar.f28913b;
        cVar2.f28914c = cVar.f28914c;
        cVar2.f28915d = cVar.f28915d;
        cVar2.f28916e = cVar.f28916e;
        cVar2.f28917f = cVar.f28917f;
        castSeekBar.f10595a = cVar2;
        castSeekBar.f10597c = null;
        cd.h0 h0Var = castSeekBar.f10600f;
        if (h0Var != null) {
            h0Var.a(castSeekBar.getProgress(), false);
        }
        castSeekBar.postInvalidate();
    }

    public final void h() {
        g();
        k7.d dVar = this.f28250a;
        ArrayList arrayList = null;
        CastSeekBar castSeekBar = this.f11029b;
        if (dVar == null) {
            castSeekBar.a(null);
        } else {
            MediaInfo mediaInfoF = dVar.f();
            if (!this.f28250a.j() || this.f28250a.m() || mediaInfoF == null) {
                castSeekBar.a(null);
            } else {
                List<AdBreakInfo> list = mediaInfoF.f10405i;
                List<AdBreakInfo> listUnmodifiableList = list == null ? null : DesugarCollections.unmodifiableList(list);
                if (listUnmodifiableList != null) {
                    arrayList = new ArrayList();
                    for (AdBreakInfo adBreakInfo : listUnmodifiableList) {
                        if (adBreakInfo != null) {
                            long j = adBreakInfo.f10343a;
                            bg.g gVar = this.f11031d;
                            int iB = j == -1000 ? gVar.b() : Math.min((int) (j - gVar.g()), gVar.b());
                            if (iB >= 0) {
                                arrayList.add(new n7.a(iB, (int) adBreakInfo.f10345c, adBreakInfo.f10349g));
                            }
                        }
                    }
                }
                castSeekBar.a(arrayList);
            }
        }
        f();
    }
}
