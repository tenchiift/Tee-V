package com.huawei.openalliance.ad.ppskit.views.dialog;

import android.content.Context;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f19611a = 36;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f19612b = 16;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final float f19613c = 16.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f19614d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f19615e = "PPSDialogUtil";

    public static void a(Context context, int i10, ImageView imageView, PPSBaseDialogContentView pPSBaseDialogContentView, int i11) {
        a(context, i10, imageView, pPSBaseDialogContentView, i11, 0);
    }

    public static void a(Context context, int i10, ImageView imageView, PPSBaseDialogContentView pPSBaseDialogContentView, int i11, int i12) {
        int viewWith;
        lw.b(f19615e, "getRealOrientation orientation %s", Integer.valueOf(i10));
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) pPSBaseDialogContentView.getLayoutParams();
        int iAbs = Math.abs((int) imageView.getX());
        int iA = ay.a(context, 36.0f);
        int i13 = (iA >> 1) + iAbs;
        double d10 = ((double) iA) * 0.5d;
        int viewWidthPercent = (int) ((((double) ((1.0f - pPSBaseDialogContentView.getViewWidthPercent()) * i11)) * 0.5d) + ((double) ay.a(context, 16.0f)) + d10);
        int viewWidthPercent2 = (int) (((((((double) pPSBaseDialogContentView.getViewWidthPercent()) * 0.5d) + 0.5d) * ((double) i11)) - ((double) ay.a(context, 16.0f))) - d10);
        lw.a(f19615e, "locationX: %s, locationX2: %s", Integer.valueOf(viewWidthPercent), Integer.valueOf(viewWidthPercent2));
        lw.a(f19615e, "curImgX: %s, curImgWidth: %s, curImgCenter: %s", Integer.valueOf(iAbs), Integer.valueOf(iA), Integer.valueOf(i13));
        if (1 != i10 && 9 != i10) {
            layoutParams.removeRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
            if (i13 < i11 / 3) {
                viewWith = iAbs - ay.a(context, 16.0f);
            } else {
                viewWith = i13 < (i11 * 2) / 3 ? i13 - (pPSBaseDialogContentView.getViewWith() >> 1) : (ay.a(context, 16.0f) + (iAbs + iA)) - pPSBaseDialogContentView.getViewWith();
            }
            pPSBaseDialogContentView.setPaddingStart(viewWith - ay.a(context, i12));
            return;
        }
        if (i13 < viewWidthPercent) {
            lw.a(f19615e, "curImgCenter < locationX");
            layoutParams.removeRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
            pPSBaseDialogContentView.setPaddingStart((iAbs - ay.a(context, 16.0f)) - ay.a(context, i12));
            return;
        }
        if (i13 <= viewWidthPercent2) {
            lw.a(f19615e, "locationX =< curImgCenter =< locationX2");
            layoutParams.addRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
        } else {
            lw.a(f19615e, "curImgCenter > locationX2");
            layoutParams.removeRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
            int iA2 = (ay.a(context, 16.0f) + (iAbs + iA)) - pPSBaseDialogContentView.getViewWith();
            lw.a(f19615e, "paddingStart: %s", Integer.valueOf(iA2));
            pPSBaseDialogContentView.setPaddingStart(iA2 - ay.a(context, i12));
        }
    }
}
