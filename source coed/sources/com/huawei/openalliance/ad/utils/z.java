package com.huawei.openalliance.ad.utils;

import android.content.ContentResolver;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.dt;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.constant.bx;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.io.Closeable;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class z {
    private static final String Code = "ImageUtil";
    private static final byte[] V = new byte[0];
    private static final Map<String, Set<am>> I = new HashMap();

    private static Set<am> B(String str) {
        return I.get(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void C(String str) {
        synchronized (V) {
            try {
                Set<am> setB = B(str);
                if (setB != null) {
                    Iterator<am> it = setB.iterator();
                    while (it.hasNext()) {
                        it.next().Code();
                    }
                }
                Z(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private static int Code(InputStream inputStream) {
        try {
            String strCode = q.Code(inputStream);
            if ("47494638".equals(strCode)) {
                return 4;
            }
            return strCode != null ? 2 : 100;
        } catch (Resources.NotFoundException unused) {
            ex.Z(Code, "resId is not found");
            return 100;
        }
    }

    public static Bitmap Code(Drawable drawable) {
        if (drawable == null) {
            return null;
        }
        if (drawable instanceof BitmapDrawable) {
            ex.V(Code, "BitmapDrawable");
            return ((BitmapDrawable) drawable).getBitmap();
        }
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicHeight <= 0) {
            intrinsicHeight = 1;
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(intrinsicWidth > 0 ? intrinsicWidth : 1, intrinsicHeight, Bitmap.Config.ARGB_8888);
        Code(drawable, bitmapCreateBitmap);
        return bitmapCreateBitmap;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r5v0 */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v18 */
    /* JADX WARN: Type inference failed for: r7v19 */
    /* JADX WARN: Type inference failed for: r7v20 */
    /* JADX WARN: Type inference failed for: r7v21 */
    /* JADX WARN: Type inference failed for: r7v4 */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v8 */
    private static Pair<Drawable, String> Code(Context context, String str) {
        ?? bitmapDrawable;
        Object obj;
        BitmapFactory.Options options = new BitmapFactory.Options();
        ?? r10 = 0;
        String str2 = null;
        ?? r11 = 0;
        try {
            options.inJustDecodeBounds = false;
            try {
                if (str.startsWith(bx.RES.toString())) {
                    Pair<Drawable, String> pairI = I(options, str, context);
                    Drawable drawable = (Drawable) pairI.first;
                    obj = pairI.second;
                    str = drawable;
                } else {
                    if (!str.startsWith(bx.ASSET.toString())) {
                        if (str.startsWith(bx.CONTENT.toString())) {
                            Pair<Drawable, String> pairCode = Code(options, (String) str, context);
                            Drawable drawable2 = (Drawable) pairCode.first;
                            obj = pairCode.second;
                            str = drawable2;
                        } else {
                            Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(str, options);
                            if (bitmapDecodeFile == null) {
                                ex.V(Code, "Image decode fail");
                                ap.Code(context).V((Integer) 0);
                            }
                            bitmapDrawable = new BitmapDrawable(context.getResources(), bitmapDecodeFile);
                        }
                        return new Pair<>(bitmapDrawable, str2);
                    }
                    Pair<Drawable, String> pairV = V(options, str, context);
                    Drawable drawable3 = (Drawable) pairV.first;
                    obj = pairV.second;
                    str = drawable3;
                }
                str2 = (String) obj;
                bitmapDrawable = str;
            } catch (OutOfMemoryError unused) {
                r11 = str;
                ex.I(Code, "OOM read image");
                bitmapDrawable = r11;
                str2 = "OOM read image";
            } catch (Throwable th2) {
                th = th2;
                r10 = str;
                String strConcat = "loadImageFromDisk ".concat(th.getClass().getSimpleName());
                androidx.appcompat.widget.x.g("loadImageFromDisk ", Code, th);
                ?? r12 = r10;
                str2 = strConcat;
                bitmapDrawable = r12;
            }
        } catch (OutOfMemoryError unused2) {
        } catch (Throwable th3) {
            th = th3;
        }
        return new Pair<>(bitmapDrawable, str2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v14 */
    /* JADX WARN: Type inference failed for: r10v4, types: [java.io.Closeable] */
    private static Pair<Drawable, String> Code(BitmapFactory.Options options, String str, Context context) throws Throwable {
        ?? r10;
        InputStream inputStreamOpenInputStream;
        InputStream inputStreamOpenInputStream2;
        String strConcat;
        String strConcat2;
        InputStream inputStream = null;
        try {
            try {
                Uri uri = Uri.parse(str);
                ContentResolver contentResolver = context.getContentResolver();
                inputStreamOpenInputStream2 = contentResolver.openInputStream(uri);
                try {
                    if (Code(inputStreamOpenInputStream2) == 4) {
                        Pair<Drawable, String> pair = new Pair<>(new dt(context, str), null);
                        aw.Code((Closeable) inputStreamOpenInputStream2);
                        aw.Code((Closeable) null);
                        return pair;
                    }
                    inputStreamOpenInputStream = contentResolver.openInputStream(uri);
                    try {
                        Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                        if (bitmapDecodeStream == null) {
                            ex.V(Code, "Image decode fail");
                            ap.Code(context).V((Integer) 0);
                        }
                        Pair<Drawable, String> pair2 = new Pair<>(new BitmapDrawable(context.getResources(), bitmapDecodeStream), null);
                        aw.Code((Closeable) inputStreamOpenInputStream2);
                        aw.Code((Closeable) inputStreamOpenInputStream);
                        return pair2;
                    } catch (FileNotFoundException e10) {
                        e = e10;
                        strConcat = "loadFromProvider FileNotFoundException";
                        strConcat2 = "lfP ".concat(e.getClass().getSimpleName());
                        ex.I(Code, strConcat2);
                        aw.Code((Closeable) inputStreamOpenInputStream2);
                        aw.Code((Closeable) inputStreamOpenInputStream);
                        return new Pair<>(null, strConcat);
                    } catch (Exception e11) {
                        e = e11;
                        strConcat = "loadFromProvider ".concat(e.getClass().getSimpleName());
                        strConcat2 = "lfP ".concat(e.getClass().getSimpleName());
                        ex.I(Code, strConcat2);
                        aw.Code((Closeable) inputStreamOpenInputStream2);
                        aw.Code((Closeable) inputStreamOpenInputStream);
                        return new Pair<>(null, strConcat);
                    }
                } catch (FileNotFoundException e12) {
                    e = e12;
                    inputStreamOpenInputStream = null;
                } catch (Exception e13) {
                    e = e13;
                    inputStreamOpenInputStream = null;
                } catch (Throwable th2) {
                    th = th2;
                    str = null;
                    inputStream = inputStreamOpenInputStream2;
                    r10 = str;
                    aw.Code((Closeable) inputStream);
                    aw.Code((Closeable) r10);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (FileNotFoundException e14) {
            e = e14;
            inputStreamOpenInputStream = null;
            inputStreamOpenInputStream2 = null;
        } catch (Exception e15) {
            e = e15;
            inputStreamOpenInputStream = null;
            inputStreamOpenInputStream2 = null;
        } catch (Throwable th4) {
            th = th4;
            r10 = 0;
            aw.Code((Closeable) inputStream);
            aw.Code((Closeable) r10);
            throw th;
        }
    }

    public static void Code(Context context, SourceParam sourceParam, am amVar) {
        Code(context.getApplicationContext(), sourceParam, null, null, amVar);
    }

    public static void Code(Context context, final SourceParam sourceParam, final String str, final String str2, final am amVar) {
        if (context != null) {
            context = context.getApplicationContext();
        }
        final Context context2 = context;
        if (sourceParam == null || sourceParam.B() == null) {
            amVar.Code();
            V(context2, 1, sourceParam, "url is null");
        } else {
            ex.V(Code, "load: " + bf.Code(sourceParam.B()));
            g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.z.1
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (z.V) {
                        try {
                            String strB = sourceParam.B();
                            if (z.I(strB)) {
                                z.V(strB, amVar);
                                return;
                            }
                            z.V(strB, amVar);
                            if (z.V(context2, sourceParam.B(), sourceParam.B(), sourceParam)) {
                                return;
                            }
                            g.V(new Runnable() { // from class: com.huawei.openalliance.ad.utils.z.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                                    z.V(context2, sourceParam, str, str2);
                                }
                            });
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
            });
        }
    }

    private static void Code(Drawable drawable, Bitmap bitmap) {
        Canvas canvas = new Canvas(bitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
    }

    private static void Code(String str, Drawable drawable) {
        synchronized (V) {
            try {
                Set<am> setB = B(str);
                if (setB != null) {
                    Iterator<am> it = setB.iterator();
                    while (it.hasNext()) {
                        it.next().Code(str, drawable);
                    }
                }
                Z(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private static Pair<Drawable, String> I(BitmapFactory.Options options, String str, Context context) {
        String str2;
        BitmapDrawable bitmapDrawable = null;
        try {
            Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(context.getResources(), Integer.parseInt(str.substring(bx.RES.toString().length())), options);
            if (bitmapDecodeResource == null) {
                ex.V(Code, "Image decode fail");
                ap.Code(context).V((Integer) 0);
            }
            BitmapDrawable bitmapDrawable2 = new BitmapDrawable(context.getResources(), bitmapDecodeResource);
            str2 = null;
            bitmapDrawable = bitmapDrawable2;
        } catch (Resources.NotFoundException e10) {
            ex.I(Code, "loadImage ".concat(e10.getClass().getSimpleName()));
            str2 = "loadResImg Resources.NotFoundException";
        } catch (NumberFormatException e11) {
            ex.I(Code, "loadImage ".concat(e11.getClass().getSimpleName()));
            str2 = "loadResImg NumberFormatException";
        }
        return new Pair<>(bitmapDrawable, str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean I(String str) {
        boolean zContainsKey;
        synchronized (V) {
            zContainsKey = I.containsKey(str);
        }
        return zContainsKey;
    }

    private static Drawable S(String str) {
        return y.Code().Code(at.Code(str));
    }

    public static Bitmap V(Drawable drawable) {
        Bitmap bitmapCode;
        if (drawable == null || (bitmapCode = Code(drawable)) == null) {
            return null;
        }
        Matrix matrix = new Matrix();
        matrix.postScale(-1.0f, 1.0f);
        return Bitmap.createBitmap(bitmapCode, 0, 0, bitmapCode.getWidth(), bitmapCode.getHeight(), matrix, false);
    }

    private static Pair<Drawable, String> V(BitmapFactory.Options options, String str, Context context) throws Throwable {
        InputStream inputStreamOpen;
        String strConcat;
        InputStream inputStream = null;
        BitmapDrawable bitmapDrawable = null;
        try {
            inputStreamOpen = context.getAssets().open(str.substring(bx.ASSET.toString().length()));
            try {
                try {
                    Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen, null, options);
                    if (bitmapDecodeStream == null) {
                        ex.V(Code, "Image decode fail");
                        ap.Code(context).V((Integer) 0);
                    }
                    BitmapDrawable bitmapDrawable2 = new BitmapDrawable(context.getResources(), bitmapDecodeStream);
                    aw.Code((Closeable) inputStreamOpen);
                    strConcat = null;
                    bitmapDrawable = bitmapDrawable2;
                } catch (IOException e10) {
                    e = e10;
                    strConcat = "loadAssetImg ".concat(e.getClass().getSimpleName());
                    ex.I(Code, "lAI ".concat(e.getClass().getSimpleName()));
                    aw.Code((Closeable) inputStreamOpen);
                }
            } catch (Throwable th2) {
                th = th2;
                inputStream = inputStreamOpen;
                aw.Code((Closeable) inputStream);
                throw th;
            }
        } catch (IOException e11) {
            e = e11;
            inputStreamOpen = null;
        } catch (Throwable th3) {
            th = th3;
            aw.Code((Closeable) inputStream);
            throw th;
        }
        return new Pair<>(bitmapDrawable, strConcat);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(Context context, int i10, SourceParam sourceParam, String str) {
        if (sourceParam == null || sourceParam.F() == null) {
            return;
        }
        cz.Code(context, i10, str, sourceParam.F());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(final Context context, final SourceParam sourceParam, String str, String str2) {
        if (!ax.B(sourceParam.B())) {
            C(sourceParam.B());
            V(context, 2, sourceParam, "fromNet url is not http | " + sourceParam.D());
            return;
        }
        ex.V(Code, "loadImageFromNet");
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content_id", str);
            jSONObject.put("slotid", str2);
            jSONObject.put("content", aa.V(sourceParam));
            com.huawei.openalliance.ad.ipc.g.V(context).Code("downSourceFetcher", jSONObject.toString(), new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.utils.z.2
                @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                public void onRemoteCallResult(String str3, CallResult<String> callResult) {
                    Context applicationContext;
                    SourceParam sourceParam2;
                    String str4;
                    int i10;
                    String data = callResult.getData();
                    ex.V(z.Code, "get drawable from net, errorCode: %s filePath: %s", Integer.valueOf(callResult.getCode()), bf.Code(data));
                    if (data == null) {
                        z.C(sourceParam.B());
                        applicationContext = context.getApplicationContext();
                        sourceParam2 = sourceParam;
                        str4 = "filepath is null";
                        i10 = 3;
                    } else {
                        if (z.V(context.getApplicationContext(), sourceParam.B(), data, sourceParam)) {
                            return;
                        }
                        z.C(sourceParam.B());
                        applicationContext = context.getApplicationContext();
                        sourceParam2 = sourceParam;
                        str4 = "image not download";
                        i10 = 4;
                    }
                    z.V(applicationContext, i10, sourceParam2, str4);
                }
            }, String.class);
        } catch (JSONException unused) {
            ex.I(Code, "loadImageInfo jsonex");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(String str, am amVar) {
        if (amVar == null || TextUtils.isEmpty(str)) {
            return;
        }
        synchronized (V) {
            try {
                Map<String, Set<am>> map = I;
                Set<am> hashSet = map.get(str);
                if (hashSet == null) {
                    hashSet = new HashSet<>();
                    map.put(str, hashSet);
                }
                hashSet.add(amVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean V(Context context, String str, String str2, SourceParam sourceParam) {
        Integer numC = ap.Code(context).c();
        if (numC != null) {
            sourceParam.V(numC.intValue());
        }
        Drawable drawableS = S(str);
        if (drawableS != null) {
            ex.V(Code, "get drawable from cache");
            Code(str, drawableS);
            return true;
        }
        if (ax.B(str2)) {
            return false;
        }
        Pair<Drawable, String> pairCode = Code(context, str2);
        Drawable drawable = (Drawable) pairCode.first;
        sourceParam.Z((String) pairCode.second);
        if (drawable == null) {
            return false;
        }
        ex.V(Code, "get drawable from disk");
        y.Code().Code(at.Code(str), drawable);
        Code(str, drawable);
        return true;
    }

    private static void Z(String str) {
        synchronized (V) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    I.remove(str);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
