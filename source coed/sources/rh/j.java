package rh;

import ag.g0;
import android.view.GestureDetector;
import android.view.MotionEvent;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import kg.e3;

/* JADX INFO: loaded from: classes4.dex */
public final class j extends GestureDetector.SimpleOnGestureListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ pc.a<Boolean> f32213a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.j<Integer, Integer>> f32214b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.l<String, Boolean> f32215c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.l<e3, Boolean> f32216d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f32217e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ pc.l<String, Boolean> f32218f;

    /* JADX WARN: Multi-variable type inference failed */
    public j(pc.a<Boolean> aVar, pc.a<cc.j<Integer, Integer>> aVar2, pc.l<? super String, Boolean> lVar, pc.l<? super e3, Boolean> lVar2, pc.a<cc.r> aVar3, pc.l<? super String, Boolean> lVar3) {
        this.f32213a = aVar;
        this.f32214b = aVar2;
        this.f32215c = lVar;
        this.f32216d = lVar2;
        this.f32217e = aVar3;
        this.f32218f = lVar3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public final boolean onDoubleTap(MotionEvent motionEvent) {
        cc.j jVar = (cc.j) this.f32214b.invoke();
        int iIntValue = ((Number) jVar.f5588a).intValue();
        int iIntValue2 = ((Number) jVar.f5589b).intValue();
        int i10 = k.f32219a;
        String strC = k.c(Float.valueOf(motionEvent.getX()), Float.valueOf(motionEvent.getY()), iIntValue, iIntValue2);
        pc.l<String, Boolean> lVar = this.f32218f;
        if (lVar != null) {
            return ((Boolean) lVar.invoke(strC)).booleanValue();
        }
        e3 e3VarB = k.b(strC);
        if (e3VarB == null) {
            return false;
        }
        return ((Boolean) this.f32216d.invoke(e3VarB)).booleanValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public final boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f10, float f11) {
        if (motionEvent != null) {
            cc.j jVar = (cc.j) this.f32214b.invoke();
            int iIntValue = ((Number) jVar.f5588a).intValue();
            int iIntValue2 = ((Number) jVar.f5589b).intValue();
            int i10 = k.f32219a;
            String strC = k.c(Float.valueOf(motionEvent.getX()), Float.valueOf(motionEvent.getY()), iIntValue, iIntValue2);
            String strC2 = k.c(Float.valueOf(motionEvent2.getX()), Float.valueOf(motionEvent2.getY()), iIntValue, iIntValue2);
            if (!strC.equals(strC2)) {
                boolean z10 = strC.equals("tl") || strC.equals("l") || strC.equals("bl");
                boolean z11 = strC2.equals("tl") || strC2.equals("l") || strC2.equals("bl");
                if (z10 && z11) {
                    strC2 = "l";
                    strC = strC2;
                }
                boolean z12 = strC.equals(cz.f14672a) || strC.equals(AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ) || strC.equals("br");
                boolean z13 = strC2.equals(cz.f14672a) || strC2.equals(AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ) || strC2.equals("br");
                if (z12 && z13) {
                    strC2 = AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ;
                    strC = strC2;
                }
            }
            if (!strC.equals(strC2)) {
                cc.n nVar = g0.f588c;
                return false;
            }
            float fAbs = Math.abs(motionEvent.getX() - motionEvent2.getX());
            float fAbs2 = Math.abs(motionEvent.getY() - motionEvent2.getY());
            float fMax = Math.max(motionEvent.getX(), motionEvent2.getX());
            float fMax2 = Math.max(motionEvent.getY(), motionEvent2.getY());
            float f12 = 10;
            if (fAbs < fMax / f12 && fAbs2 < fMax2 / f12) {
                cc.n nVar2 = g0.f588c;
                return false;
            }
            float f13 = fAbs / f12;
            float f14 = fAbs2 / f12;
            pc.l<e3, Boolean> lVar = this.f32216d;
            if (f13 > f14) {
                if (Math.abs(f10) < ((double) k.f32219a) * 0.8d) {
                    cc.n nVar3 = g0.f588c;
                    return false;
                }
                e3 e3VarD = k.d(strC, true, f10 > 0.0f);
                if (e3VarD != null) {
                    cc.n nVar4 = g0.f588c;
                    return ((Boolean) lVar.invoke(e3VarD)).booleanValue();
                }
            } else if (f14 > f13) {
                if (Math.abs(f11) < ((double) k.f32219a) * 0.8d) {
                    cc.n nVar5 = g0.f588c;
                    return false;
                }
                e3 e3VarD2 = k.d(strC, false, f11 > 0.0f);
                if (e3VarD2 != null) {
                    cc.n nVar6 = g0.f588c;
                    return ((Boolean) lVar.invoke(e3VarD2)).booleanValue();
                }
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public final boolean onSingleTapConfirmed(MotionEvent motionEvent) {
        pc.a<Boolean> aVar = this.f32213a;
        if (aVar == null || !((Boolean) aVar.invoke()).booleanValue()) {
            cc.j jVar = (cc.j) this.f32214b.invoke();
            int iIntValue = ((Number) jVar.f5588a).intValue();
            int iIntValue2 = ((Number) jVar.f5589b).intValue();
            int i10 = k.f32219a;
            String strC = k.c(Float.valueOf(motionEvent.getX()), Float.valueOf(motionEvent.getY()), iIntValue, iIntValue2);
            pc.l<String, Boolean> lVar = this.f32215c;
            if (lVar != null) {
                return ((Boolean) lVar.invoke(strC)).booleanValue();
            }
            e3 e3VarE = k.e(strC);
            if (e3VarE == null || !((Boolean) this.f32216d.invoke(e3VarE)).booleanValue()) {
                this.f32217e.invoke();
                return true;
            }
        }
        return true;
    }
}
