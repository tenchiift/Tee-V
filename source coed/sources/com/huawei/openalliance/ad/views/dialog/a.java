package com.huawei.openalliance.ad.views.dialog;

import android.content.Context;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.views.PPSBaseDialogContentView;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    public static final int B = 0;
    private static final String C = "PPSDialogUtil";
    public static final float Code = 16.0f;
    public static final int I = 16;
    public static final float V = 6.0f;
    protected static final int Z = 36;

    public static void Code(Context context, int i10, ImageView imageView, PPSBaseDialogContentView pPSBaseDialogContentView, int i11) {
        Code(context, i10, imageView, pPSBaseDialogContentView, i11, 0);
    }

    public static void Code(Context context, int i10, ImageView imageView, PPSBaseDialogContentView pPSBaseDialogContentView, int i11, int i12) {
        int viewWith;
        ex.V(C, "getRealOrientation orientation %s", Integer.valueOf(i10));
        if (context == null || pPSBaseDialogContentView == null || imageView == null) {
            ex.I(C, "param is invalid, return");
        }
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) pPSBaseDialogContentView.getLayoutParams();
        int iAbs = Math.abs((int) imageView.getX());
        int iV = w.V(context, 36.0f);
        int i13 = (iV >> 1) + iAbs;
        double d10 = ((double) iV) * 0.5d;
        int viewWidthPercent = (int) ((((double) ((1.0f - pPSBaseDialogContentView.getViewWidthPercent()) * i11)) * 0.5d) + ((double) w.V(context, 16.0f)) + d10);
        int viewWidthPercent2 = (int) (((((((double) pPSBaseDialogContentView.getViewWidthPercent()) * 0.5d) + 0.5d) * ((double) i11)) - ((double) w.V(context, 16.0f))) - d10);
        ex.Code(C, "locationX: %s, locationX2: %s", Integer.valueOf(viewWidthPercent), Integer.valueOf(viewWidthPercent2));
        ex.Code(C, "curImgX: %s, curImgWidth: %s, curImgCenter: %s", Integer.valueOf(iAbs), Integer.valueOf(iV), Integer.valueOf(i13));
        if (1 != i10 && 9 != i10) {
            layoutParams.removeRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
            if (i13 < i11 / 3) {
                viewWith = iAbs - w.V(context, 16.0f);
            } else {
                viewWith = i13 < (i11 * 2) / 3 ? i13 - (pPSBaseDialogContentView.getViewWith() >> 1) : (w.V(context, 16.0f) + (iAbs + iV)) - pPSBaseDialogContentView.getViewWith();
            }
            pPSBaseDialogContentView.setPaddingStart(viewWith - w.V(context, i12));
            return;
        }
        if (i13 < viewWidthPercent) {
            ex.Code(C, "curImgCenter < locationX");
            layoutParams.removeRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
            pPSBaseDialogContentView.setPaddingStart((iAbs - w.V(context, 16.0f)) - w.V(context, i12));
            return;
        }
        if (i13 <= viewWidthPercent2) {
            ex.Code(C, "locationX =< curImgCenter =< locationX2");
            layoutParams.addRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
        } else {
            ex.Code(C, "curImgCenter > locationX2");
            layoutParams.removeRule(14);
            pPSBaseDialogContentView.setLayoutParams(layoutParams);
            int iV2 = (w.V(context, 16.0f) + (iAbs + iV)) - pPSBaseDialogContentView.getViewWith();
            ex.Code(C, "paddingStart: %s", Integer.valueOf(iV2));
            pPSBaseDialogContentView.setPaddingStart(iV2 - w.V(context, i12));
        }
    }
}
