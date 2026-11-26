package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.renderscript.Allocation;
import android.renderscript.BaseObj;
import android.renderscript.Element;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class x {
    private static final String Code = "BlurUtil";

    /* JADX WARN: Code duplicated, block: B:33:0x0094 A[DONT_GENERATE] */
    private static Bitmap Code(Context context, Bitmap bitmap, float f10, float f11) {
        Allocation allocation;
        Bitmap bitmapCreateScaledBitmap;
        ScriptIntrinsicBlur scriptIntrinsicBlurCreate;
        Allocation allocationCreateFromBitmap;
        if (f10 <= 0.0f || f10 > 25.0f || f11 < 1.0f) {
            throw new IllegalArgumentException("ensure blurRadius in (0, 25] and scaleRatio >= 1");
        }
        RenderScript renderScript = null;
        Allocation allocationCreateTyped = null;
        try {
            bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, Math.round(bitmap.getWidth() / f11), Math.round(bitmap.getHeight() / f11), false);
            try {
                RenderScript renderScriptCreate = RenderScript.create(context);
                try {
                    scriptIntrinsicBlurCreate = ScriptIntrinsicBlur.create(renderScriptCreate, Element.U8_4(renderScriptCreate));
                    try {
                        allocationCreateFromBitmap = Allocation.createFromBitmap(renderScriptCreate, bitmapCreateScaledBitmap);
                        try {
                            allocationCreateTyped = Allocation.createTyped(renderScriptCreate, allocationCreateFromBitmap.getType());
                            scriptIntrinsicBlurCreate.setRadius(f10);
                            scriptIntrinsicBlurCreate.setInput(allocationCreateFromBitmap);
                            scriptIntrinsicBlurCreate.forEach(allocationCreateTyped);
                            allocationCreateTyped.copyTo(bitmapCreateScaledBitmap);
                            Code(allocationCreateFromBitmap);
                            Code(allocationCreateTyped);
                            Code(scriptIntrinsicBlurCreate);
                            if (renderScriptCreate != null) {
                                renderScriptCreate.destroy();
                            }
                            return bitmapCreateScaledBitmap;
                        } catch (Throwable th2) {
                            th = th2;
                            Allocation allocation2 = allocationCreateTyped;
                            renderScript = renderScriptCreate;
                            allocation = allocation2;
                            try {
                                ex.I(Code, "blur drawable exception".concat(th.getClass().getSimpleName()));
                                return bitmapCreateScaledBitmap;
                            } finally {
                                Code(allocationCreateFromBitmap);
                                Code(allocation);
                                Code(scriptIntrinsicBlurCreate);
                                if (renderScript != null) {
                                    renderScript.destroy();
                                }
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        allocationCreateFromBitmap = null;
                        renderScript = renderScriptCreate;
                        allocation = allocationCreateFromBitmap;
                        ex.I(Code, "blur drawable exception".concat(th.getClass().getSimpleName()));
                        return bitmapCreateScaledBitmap;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    scriptIntrinsicBlurCreate = null;
                    allocationCreateFromBitmap = null;
                }
            } catch (Throwable th5) {
                th = th5;
                allocation = null;
                scriptIntrinsicBlurCreate = null;
                allocationCreateFromBitmap = scriptIntrinsicBlurCreate;
                ex.I(Code, "blur drawable exception".concat(th.getClass().getSimpleName()));
                return bitmapCreateScaledBitmap;
            }
        } catch (Throwable th6) {
            th = th6;
            allocation = null;
            bitmapCreateScaledBitmap = null;
            scriptIntrinsicBlurCreate = null;
        }
    }

    private static Drawable Code(Context context, Bitmap bitmap) {
        return new BitmapDrawable(context.getResources(), bitmap);
    }

    public static Drawable Code(Context context, Drawable drawable, float f10, float f11) {
        Drawable drawableCode = null;
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            drawableCode = Code(context, Code(context, z.Code(drawable), f10, f11));
            ex.Code(Code, "blurDrawable: duration %s", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
            return drawableCode;
        } catch (OutOfMemoryError unused) {
            ex.I(Code, "OOM blur image");
            return drawableCode;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("blur drawable exception ", Code, th2);
            return drawableCode;
        }
    }

    private static void Code(BaseObj baseObj) {
        if (baseObj != null) {
            baseObj.destroy();
        }
    }
}
