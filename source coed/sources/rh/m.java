package rh;

import ag.g0;
import android.annotation.SuppressLint;
import android.os.Handler;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.lang.ref.WeakReference;
import kg.g3;
import kg.v0;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class m {
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:24:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:32:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:35:0x0178  */
    /* JADX WARN: Code duplicated, block: B:37:0x0184  */
    /* JADX WARN: Multi-variable type inference failed */
    public static void a(int i10, int i11, int i12, int i13, double d10, double d11, double d12, int i14, com.unity3d.services.core.configuration.b bVar, View view, FrameLayout frameLayout) {
        double dDoubleValue;
        double dDoubleValue2;
        long jLongValue;
        l lVar;
        if (i10 <= 1 || i11 <= 1) {
            return;
        }
        dc.v vVar = v0.a.f26942e;
        vVar.getClass();
        vVar.getClass();
        vVar.getClass();
        vVar.getClass();
        double d13 = 0;
        double d14 = (d11 - d13) - d13;
        double d15 = (d12 - d13) - d13;
        double d16 = d14 / d15;
        cc.n nVar = g0.f588c;
        boolean z10 = m1.f35931a;
        int iM = m1.m((int) g3.f26763v1.t(true));
        Integer numValueOf = Integer.valueOf(iM);
        if (iM == 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iIntValue = numValueOf.intValue();
            if (iIntValue < 0) {
                double d17 = ((double) (iIntValue + 100)) / 100.0d;
                d14 *= d17;
                d15 *= d17;
            } else {
                double d18 = iIntValue * 2;
                d14 -= d18;
                d15 -= d18;
            }
        }
        switch (i14) {
            case 1:
                if (d16 < d10) {
                    dDoubleValue2 = d14 / d10;
                    dDoubleValue = d14;
                } else {
                    dDoubleValue = d15 * d10;
                    dDoubleValue2 = d15;
                }
                if (bVar != null) {
                    cc.j jVar = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                layoutParams.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams2.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams2.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams2.leftMargin = 0;
                layoutParams2.topMargin = 0;
                layoutParams2.rightMargin = 0;
                layoutParams2.bottomMargin = 0;
                layoutParams2.gravity = 17;
                Integer num = -1;
                jLongValue = num.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams2, view, layoutParams);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            case 2:
                dDoubleValue = d14;
                dDoubleValue2 = d15;
                if (bVar != null) {
                    cc.j jVar2 = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar2.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar2.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
                layoutParams3.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams3.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams4.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams4.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams4.leftMargin = 0;
                layoutParams4.topMargin = 0;
                layoutParams4.rightMargin = 0;
                layoutParams4.bottomMargin = 0;
                layoutParams4.gravity = 17;
                Integer num2 = -1;
                jLongValue = num2.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams4, view, layoutParams3);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            case 3:
                dDoubleValue2 = d14 / d10;
                dDoubleValue = d14;
                if (bVar != null) {
                    cc.j jVar3 = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar3.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar3.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams5 = view.getLayoutParams();
                layoutParams5.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams5.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams6 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams6.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams6.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams6.leftMargin = 0;
                layoutParams6.topMargin = 0;
                layoutParams6.rightMargin = 0;
                layoutParams6.bottomMargin = 0;
                layoutParams6.gravity = 17;
                Integer num3 = -1;
                jLongValue = num3.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams6, view, layoutParams5);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            case 4:
                dDoubleValue = d14 * 1.2d;
                dDoubleValue2 = (d14 / d10) * 1.2d;
                if (bVar != null) {
                    cc.j jVar4 = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar4.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar4.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams7 = view.getLayoutParams();
                layoutParams7.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams7.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams8 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams8.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams8.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams8.leftMargin = 0;
                layoutParams8.topMargin = 0;
                layoutParams8.rightMargin = 0;
                layoutParams8.bottomMargin = 0;
                layoutParams8.gravity = 17;
                Integer num4 = -1;
                jLongValue = num4.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams8, view, layoutParams7);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            case 5:
                double d19 = (d14 / ((double) 1920)) * 280.0d;
                dDoubleValue = d14 + d19;
                dDoubleValue2 = (d19 / d10) + (d14 / d10);
                if (bVar != null) {
                    cc.j jVar5 = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar5.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar5.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams9 = view.getLayoutParams();
                layoutParams9.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams9.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams10 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams10.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams10.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams10.leftMargin = 0;
                layoutParams10.topMargin = 0;
                layoutParams10.rightMargin = 0;
                layoutParams10.bottomMargin = 0;
                layoutParams10.gravity = 17;
                Integer num5 = -1;
                jLongValue = num5.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams10, view, layoutParams9);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            case 6:
                double d20 = (d15 / ((double) 1080)) * 340.0d;
                dDoubleValue = ((d20 / ((double) 3)) * d10) + d14;
                dDoubleValue2 = d15 + d20;
                if (bVar != null) {
                    cc.j jVar6 = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar6.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar6.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams11 = view.getLayoutParams();
                layoutParams11.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams11.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams12 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams12.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams12.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams12.leftMargin = 0;
                layoutParams12.topMargin = 0;
                layoutParams12.rightMargin = 0;
                layoutParams12.bottomMargin = 0;
                layoutParams12.gravity = 17;
                Integer num6 = -1;
                jLongValue = num6.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams12, view, layoutParams11);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            case 7:
                dDoubleValue = ((d14 / ((double) 1920)) * ((double) ct.f14579i)) + d14;
                dDoubleValue2 = ((d15 / ((double) 1080)) * ((double) 120)) + d15;
                if (bVar != null) {
                    cc.j jVar7 = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar7.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar7.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams13 = view.getLayoutParams();
                layoutParams13.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams13.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams14 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams14.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams14.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams14.leftMargin = 0;
                layoutParams14.topMargin = 0;
                layoutParams14.rightMargin = 0;
                layoutParams14.bottomMargin = 0;
                layoutParams14.gravity = 17;
                Integer num7 = -1;
                jLongValue = num7.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams14, view, layoutParams13);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            case 8:
                dDoubleValue = d14 * 0.8d;
                dDoubleValue2 = 0.8d * d15;
                if (bVar != null) {
                    cc.j jVar8 = (cc.j) bVar.invoke(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
                    dDoubleValue = ((Number) jVar8.f5588a).doubleValue();
                    dDoubleValue2 = ((Number) jVar8.f5589b).doubleValue();
                }
                ViewGroup.LayoutParams layoutParams15 = view.getLayoutParams();
                layoutParams15.width = (int) Math.ceil((((double) i10) * dDoubleValue) / ((double) i12));
                layoutParams15.height = (int) Math.ceil((((double) i11) * dDoubleValue2) / ((double) i13));
                FrameLayout.LayoutParams layoutParams16 = (FrameLayout.LayoutParams) frameLayout.getLayoutParams();
                layoutParams16.width = (int) Math.floor(Math.min(d14, dDoubleValue));
                layoutParams16.height = ((int) Math.floor(Math.min(d15, dDoubleValue2 - Math.ceil(((double) Math.abs(i11 - i13)) * d10)))) - ((int) g3.f26731p4.t(true));
                layoutParams16.leftMargin = 0;
                layoutParams16.topMargin = 0;
                layoutParams16.rightMargin = 0;
                layoutParams16.bottomMargin = 0;
                layoutParams16.gravity = 17;
                Integer num8 = -1;
                jLongValue = num8.longValue();
                lVar = new l(new WeakReference(view), frameLayout, layoutParams16, view, layoutParams15);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(lVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                    return;
                }
            default:
                throw new IllegalArgumentException(v8.c(i14, " is unsupported as scaling mode"));
        }
    }

    @SuppressLint({"RtlHardcoded"})
    public static void b(TextView textView, int i10) {
        if (i10 == 0) {
            textView.setVisibility(8);
            return;
        }
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) textView.getLayoutParams();
        switch (i10) {
            case 1:
                layoutParams.gravity = 53;
                break;
            case 2:
                layoutParams.gravity = 85;
                break;
            case 3:
                layoutParams.gravity = 83;
                break;
            case 4:
                layoutParams.gravity = 51;
                break;
            case 5:
                layoutParams.gravity = 49;
                break;
            case 6:
                layoutParams.gravity = 81;
                break;
        }
        textView.setLayoutParams(layoutParams);
        if (g3.f26748s3.l(true)) {
            boolean z10 = m1.f35931a;
            textView.setTextSize(0, m1.d(R.attr.font_huge, textView.getContext()));
        } else {
            boolean z11 = m1.f35931a;
            textView.setTextSize(0, m1.d(R.attr.font_large, textView.getContext()));
        }
    }
}
