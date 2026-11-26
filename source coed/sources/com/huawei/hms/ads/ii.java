package com.huawei.hms.ads;

import android.content.Context;
import android.view.View;
import com.huawei.openalliance.ad.inter.d;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.utils.c;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ii extends fz implements iu {
    private com.huawei.openalliance.ad.inter.data.l B;
    private com.huawei.openalliance.ad.inter.listeners.a C;
    private Context Z;
    private boolean S = false;
    private boolean F = false;
    private boolean D = false;

    public ii(Context context, jx jxVar) {
        this.Z = context.getApplicationContext();
        Code(jxVar);
    }

    private void Code(com.huawei.openalliance.ad.uriaction.q qVar, int i10, MaterialClickInfo materialClickInfo) {
        jh.Code(this.Z, this.Code, 0, 0, qVar.I(), i10, materialClickInfo, com.huawei.openalliance.ad.utils.b.Code(I()), com.huawei.openalliance.ad.utils.bb.V(I()));
    }

    private void Code(Map<String, String> map) {
        com.huawei.openalliance.ad.inter.data.l lVar;
        if (map == null || map.isEmpty() || (lVar = this.B) == null || lVar.C() == null) {
            return;
        }
        int iL = this.B.C().L();
        if (Math.abs(this.B.C().I() - iL) < 1000) {
            iL = 0;
        }
        ex.V("PPSLinkedVideoViewPresenter", "buildLinkedAdConfig, duration: %s, set progress from LinkedSplash view:%s ", Integer.valueOf(this.B.C().I()), Integer.valueOf(iL));
        map.put("linked_custom_return_ad_direct", this.B.C().h() ? "true" : "false");
        map.put("linked_custom_mute_state", this.B.C().a());
        map.put("linked_custom_video_progress", String.valueOf(iL));
        map.put(com.huawei.openalliance.ad.constant.ba.f13246r, this.B.ab());
        map.put("linked_custom_show_id", this.B.p());
        map.put("linked_custom_linked_video_mode", String.valueOf(10));
    }

    private void Z(boolean z10) {
        this.S = z10;
    }

    private boolean a() {
        return this.S;
    }

    @Override // com.huawei.hms.ads.iu
    public void C() {
        jh.Code(this.Z, this.Code);
    }

    @Override // com.huawei.hms.ads.iu
    public void Code(long j, int i10) {
        jh.Code(this.Z, this.Code, j, i10);
    }

    @Override // com.huawei.hms.ads.iu
    public void Code(long j, long j10, long j11, long j12) {
        jh.Code(this.Z, this.Code, "playEnd", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf((int) j11), Integer.valueOf((int) j12));
    }

    @Override // com.huawei.hms.ads.iu
    public void Code(com.huawei.openalliance.ad.inter.listeners.a aVar) {
        this.C = aVar;
    }

    @Override // com.huawei.hms.ads.iu
    public void Code(Long l10, Integer num, Integer num2, boolean z10) {
        String splashViewSlotPosition;
        com.huawei.openalliance.ad.inter.data.l lVar = this.B;
        boolean zCode = c.Code(lVar != null ? lVar.b_() : null, num2);
        if (a() && (!zCode || Code())) {
            ex.I("PPSLinkedVideoViewPresenter", "show event already reported before, ignore this");
            return;
        }
        jg.a aVar = new jg.a();
        if (z10) {
            aVar.V(Long.valueOf(com.huawei.openalliance.ad.utils.w.Code()));
        }
        jx jxVarI = I();
        if (jxVarI != null) {
            splashViewSlotPosition = jxVarI.getSplashViewSlotPosition();
            com.huawei.openalliance.ad.inter.data.l lVar2 = this.B;
            if (lVar2 != null) {
                ex.Code("PPSLinkedVideoViewPresenter", "slotId: %s, contentId: %s, slot pos: %s", lVar2.n(), this.B.L(), splashViewSlotPosition);
            }
        } else {
            splashViewSlotPosition = "";
        }
        if (!com.huawei.openalliance.ad.utils.ax.Code(splashViewSlotPosition)) {
            aVar.I(splashViewSlotPosition);
        }
        aVar.Code(l10).Code(num).V(num2).Code(com.huawei.openalliance.ad.utils.b.Code(I()));
        jh.Code(this.Z, this.Code, aVar.Code());
        if (zCode) {
            Code(true);
        }
        if (a()) {
            return;
        }
        Z(true);
        com.huawei.openalliance.ad.inter.listeners.a aVar2 = this.C;
        if (aVar2 != null) {
            aVar2.Code();
        }
    }

    @Override // com.huawei.hms.ads.fz, com.huawei.hms.ads.iu
    public void Code(String str) {
        super.Code(str);
        Z(false);
        Code(false);
    }

    public void Code(boolean z10) {
        this.F = z10;
    }

    public boolean Code() {
        return this.F;
    }

    @Override // com.huawei.hms.ads.iu
    public boolean Code(int i10, MaterialClickInfo materialClickInfo) {
        com.huawei.openalliance.ad.inter.data.l lVar = this.B;
        if (lVar == null) {
            return false;
        }
        lVar.V(true);
        ex.V("PPSLinkedVideoViewPresenter", "begin to deal click");
        HashMap map = new HashMap();
        map.put("appId", this.B.am());
        map.put("thirdId", this.B.al());
        Code(map);
        com.huawei.openalliance.ad.inter.listeners.a aVar = this.C;
        if (aVar != null) {
            aVar.V();
        }
        com.huawei.openalliance.ad.uriaction.q qVarCode = com.huawei.openalliance.ad.uriaction.r.Code(I() instanceof View ? ((View) I()).getContext() : this.Z, this.Code, map);
        boolean zCode = qVarCode.Code();
        if (zCode) {
            Code(qVarCode, i10, materialClickInfo);
        }
        d.Code(this.Z).Code(false);
        return zCode;
    }

    @Override // com.huawei.hms.ads.iu
    public void D() {
        jh.Code(this.Z, this.Code, "playResume", (Long) null, (Long) null, (Integer) null, (Integer) null);
    }

    @Override // com.huawei.hms.ads.iu
    public void F() {
        jh.Code(this.Z, this.Code, "playStart", (Long) null, (Long) null, (Integer) null, (Integer) null);
    }

    @Override // com.huawei.hms.ads.fz, com.huawei.hms.ads.ga
    /* JADX INFO: renamed from: V, reason: merged with bridge method [inline-methods] */
    public jx I() {
        return (jx) super.I();
    }

    @Override // com.huawei.hms.ads.iu
    public void V(long j, long j10, long j11, long j12) {
        jh.Code(this.Z, this.Code, "playPause", Long.valueOf(j), Long.valueOf(j10), Integer.valueOf((int) j11), Integer.valueOf((int) j12));
    }

    @Override // com.huawei.hms.ads.iu
    public void V(boolean z10) {
        jh.Code(this.Z, this.Code, z10);
    }
}
