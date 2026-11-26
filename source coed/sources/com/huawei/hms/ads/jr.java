package com.huawei.hms.ads;

import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.utils.d;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public class jr {
    public static int Code(MotionEvent motionEvent) {
        return motionEvent.getAction() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
    }

    public static MaterialClickInfo Code(View view, MotionEvent motionEvent) {
        if (view == null || motionEvent == null) {
            return null;
        }
        StringBuilder sb2 = new StringBuilder();
        int width = view.getWidth();
        int height = view.getHeight();
        float x2 = motionEvent.getX();
        float y8 = motionEvent.getY();
        if (view instanceof ImageView) {
            int[] iArrCode = Code(view);
            if (iArrCode == null) {
                return null;
            }
            int i10 = iArrCode[0];
            int i11 = iArrCode[1];
            x2 -= (width - i10) / 2;
            y8 -= (height - i11) / 2;
            height = i11;
            width = i10;
        }
        sb2.append(width);
        sb2.append("*");
        sb2.append(height);
        return new MaterialClickInfo(Integer.valueOf((int) x2), Integer.valueOf((int) y8), sb2.toString());
    }

    public static void Code(View view, MotionEvent motionEvent, Integer num, MaterialClickInfo materialClickInfo) {
        MaterialClickInfo materialClickInfoCode;
        if (materialClickInfo == null || view == null || motionEvent == null) {
            return;
        }
        materialClickInfo.Code(Float.valueOf(d.a(view.getContext())));
        if (num != null) {
            materialClickInfo.Code(num);
        }
        if (materialClickInfo.Z() == null) {
            materialClickInfo.Code(com.huawei.openalliance.ad.constant.w.cY);
        }
        if (materialClickInfo.Z() != com.huawei.openalliance.ad.constant.w.cY || (materialClickInfoCode = Code(view, motionEvent)) == null) {
            return;
        }
        materialClickInfo.V(materialClickInfoCode.Code());
        materialClickInfo.I(materialClickInfoCode.V());
    }

    private static int[] Code(View view) {
        if (!(view instanceof ImageView)) {
            return null;
        }
        ImageView imageView = (ImageView) view;
        if (imageView.getDrawable() == null) {
            return null;
        }
        int iWidth = imageView.getDrawable().getBounds().width();
        int iHeight = imageView.getDrawable().getBounds().height();
        float[] fArr = new float[10];
        imageView.getImageMatrix().getValues(fArr);
        return new int[]{(int) (iWidth * fArr[0]), (int) (iHeight * fArr[4])};
    }

    public static boolean V(View view, MotionEvent motionEvent) {
        int[] iArrCode;
        if (view == null || motionEvent == null) {
            return true;
        }
        if ((view instanceof ImageView) && (iArrCode = Code(view)) != null) {
            float x2 = motionEvent.getX();
            float y8 = motionEvent.getY();
            int width = view.getWidth();
            int height = view.getHeight();
            int i10 = iArrCode[0];
            int i11 = iArrCode[1];
            float fAbs = Math.abs((width / 2) - x2) - (i10 / 2);
            float fAbs2 = Math.abs((height / 2) - y8) - (i11 / 2);
            if (fAbs > 0.0f || fAbs2 > 0.0f) {
                return true;
            }
        }
        return false;
    }
}
