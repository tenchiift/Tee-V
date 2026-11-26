package com.huawei.openalliance.ad.ppskit.utils;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f18828a = 5;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final boolean f18829b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final boolean f18830c = false;

    public static int a(MotionEvent motionEvent) {
        return motionEvent.getAction() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
    }

    public static MaterialClickInfo a(View view, MotionEvent motionEvent) {
        if (view == null || motionEvent == null) {
            return null;
        }
        StringBuilder sb2 = new StringBuilder();
        int width = view.getWidth();
        int height = view.getHeight();
        float x2 = motionEvent.getX();
        float y8 = motionEvent.getY();
        if (view instanceof ImageView) {
            int[] iArrB = b(view);
            if (iArrB == null) {
                return null;
            }
            int i10 = iArrB[0];
            int i11 = iArrB[1];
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

    public static void a(View view, MotionEvent motionEvent, Integer num, MaterialClickInfo materialClickInfo) {
        a(view, motionEvent, num, materialClickInfo, false);
    }

    private static void a(View view, MotionEvent motionEvent, Integer num, MaterialClickInfo materialClickInfo, boolean z10) {
        if (materialClickInfo == null || view == null || motionEvent == null) {
            return;
        }
        materialClickInfo.a(Float.valueOf(f.b(view.getContext())));
        if (num != null) {
            materialClickInfo.a(num);
        }
        if (materialClickInfo.a() == null) {
            materialClickInfo.a(com.huawei.openalliance.ad.ppskit.constant.aw.kG);
        }
        if (materialClickInfo.a() == com.huawei.openalliance.ad.ppskit.constant.aw.kG) {
            MaterialClickInfo materialClickInfoB = z10 ? b(view, motionEvent) : a(view, motionEvent);
            if (materialClickInfoB != null) {
                materialClickInfo.b(materialClickInfoB.e());
                materialClickInfo.c(materialClickInfoB.f());
            }
        }
    }

    private static boolean a(View view) {
        ViewParent parent = view.getParent();
        for (int i10 = 0; i10 < 5 && parent != null; i10++) {
            if ((parent instanceof PPSInterstitialView) || (parent instanceof PPSRewardView)) {
                return true;
            }
            parent = parent.getParent();
        }
        return false;
    }

    public static MaterialClickInfo b(View view, MotionEvent motionEvent) {
        if (view == null || motionEvent == null) {
            return null;
        }
        StringBuilder sb2 = new StringBuilder();
        int width = view.getWidth();
        int height = view.getHeight();
        if (a(view)) {
            return d(view, motionEvent);
        }
        float x2 = motionEvent.getX();
        float y8 = motionEvent.getY();
        sb2.append(width);
        sb2.append("*");
        sb2.append(height);
        return new MaterialClickInfo(Integer.valueOf((int) x2), Integer.valueOf((int) y8), sb2.toString());
    }

    public static void b(View view, MotionEvent motionEvent, Integer num, MaterialClickInfo materialClickInfo) {
        a(view, motionEvent, num, materialClickInfo, true);
    }

    private static int[] b(View view) {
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

    public static boolean c(View view, MotionEvent motionEvent) {
        int[] iArrB;
        if (view == null || motionEvent == null) {
            return true;
        }
        if ((view instanceof ImageView) && (iArrB = b(view)) != null) {
            float x2 = motionEvent.getX();
            float y8 = motionEvent.getY();
            int width = view.getWidth();
            int height = view.getHeight();
            int i10 = iArrB[0];
            int i11 = iArrB[1];
            float fAbs = Math.abs((width / 2) - x2) - (i10 / 2);
            float fAbs2 = Math.abs((height / 2) - y8) - (i11 / 2);
            if (fAbs > 0.0f || fAbs2 > 0.0f) {
                return true;
            }
        }
        return false;
    }

    private static MaterialClickInfo d(View view, MotionEvent motionEvent) {
        float x2 = motionEvent.getX() + view.getLeft();
        float y8 = motionEvent.getY() + view.getTop();
        StringBuilder sb2 = new StringBuilder();
        ViewParent parent = view.getParent();
        for (int i10 = 0; i10 < 5 && parent != null; i10++) {
            if (parent instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) parent;
                x2 += viewGroup.getLeft();
                y8 += viewGroup.getTop();
            }
            if ((parent instanceof PPSInterstitialView) || (parent instanceof PPSRewardView)) {
                ViewGroup viewGroup2 = (ViewGroup) parent;
                int width = viewGroup2.getWidth();
                int height = viewGroup2.getHeight();
                sb2.append(width);
                sb2.append("*");
                sb2.append(height);
                return new MaterialClickInfo(Integer.valueOf((int) x2), Integer.valueOf((int) y8), sb2.toString());
            }
            parent = parent.getParent();
        }
        return null;
    }
}
