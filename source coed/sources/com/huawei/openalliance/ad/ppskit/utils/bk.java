package com.huawei.openalliance.ad.ppskit.utils;

import android.content.ContentResolver;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.jk;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.le;
import com.huawei.openalliance.ad.ppskit.lf;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import java.io.Closeable;
import java.io.File;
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
public class bk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18427a = "ImageUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static String f18428b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18429c = "__source__";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18430d = "heif";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18431e = "webp";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f18432f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final Map<String, Set<ch>> f18433g = new HashMap();

    private static int a(InputStream inputStream) {
        try {
            String strA = ao.a(inputStream);
            if ("47494638".equals(strA)) {
                return 4;
            }
            return strA != null ? 2 : 100;
        } catch (Resources.NotFoundException unused) {
            lw.d(f18427a, "resId is not found");
            return 100;
        }
    }

    public static Bitmap a(Drawable drawable) {
        if (drawable == null) {
            return null;
        }
        if (drawable instanceof BitmapDrawable) {
            lw.b(f18427a, "BitmapDrawable");
            return ((BitmapDrawable) drawable).getBitmap();
        }
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicHeight <= 0) {
            intrinsicHeight = 1;
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(intrinsicWidth > 0 ? intrinsicWidth : 1, intrinsicHeight, Bitmap.Config.ARGB_8888);
        a(drawable, bitmapCreateBitmap);
        return bitmapCreateBitmap;
    }

    public static Rect a(String str) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(str, options);
        return new Rect(0, 0, options.outWidth, options.outHeight);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v17 */
    /* JADX WARN: Type inference failed for: r5v18 */
    /* JADX WARN: Type inference failed for: r5v19 */
    /* JADX WARN: Type inference failed for: r5v20 */
    /* JADX WARN: Type inference failed for: r5v21 */
    /* JADX WARN: Type inference failed for: r5v4 */
    /* JADX WARN: Type inference failed for: r5v5, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v7 */
    public static Pair<Drawable, String> a(Context context, String str, String str2) {
        String str3;
        ?? r10;
        ?? r11;
        Object obj;
        BitmapFactory.Options options = new BitmapFactory.Options();
        ?? r12 = 0;
        ?? r13 = 0;
        try {
            options.inJustDecodeBounds = false;
            try {
                if (str.startsWith(et.f14876f)) {
                    Pair<Drawable, String> pairC = c(options, str, context);
                    Drawable drawable = (Drawable) pairC.first;
                    obj = pairC.second;
                    str = drawable;
                } else if (str.startsWith(et.f14875e)) {
                    Pair<Drawable, String> pairB = b(options, str, context);
                    Drawable drawable2 = (Drawable) pairB.first;
                    obj = pairB.second;
                    str = drawable2;
                } else if (str.startsWith("content://")) {
                    Pair<Drawable, String> pairA = a(options, (String) str, context);
                    Drawable drawable3 = (Drawable) pairA.first;
                    obj = pairA.second;
                    str = drawable3;
                } else {
                    Pair<Drawable, String> pairA2 = a(options, (String) str, context, str2);
                    Drawable drawable4 = (Drawable) pairA2.first;
                    obj = pairA2.second;
                    str = drawable4;
                }
                str3 = (String) obj;
                r11 = str;
            } catch (OutOfMemoryError unused) {
                r13 = str;
                str3 = "OOM read image";
                lw.c(f18427a, "OOM read image");
                r10 = r13;
                r11 = r10;
            } catch (Throwable th2) {
                th = th2;
                r12 = str;
                String strConcat = "loadImageFromDisk ".concat(th.getClass().getSimpleName());
                androidx.appcompat.widget.q.e("loadImageFromDisk ", f18427a, th);
                str3 = strConcat;
                r10 = r12;
                r11 = r10;
            }
        } catch (OutOfMemoryError unused2) {
        } catch (Throwable th3) {
            th = th3;
        }
        return new Pair<>(r11, str3);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v14 */
    /* JADX WARN: Type inference failed for: r10v4, types: [java.io.Closeable] */
    private static Pair<Drawable, String> a(BitmapFactory.Options options, String str, Context context) throws Throwable {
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
                    if (b(inputStreamOpenInputStream2) == 4) {
                        Pair<Drawable, String> pair = new Pair<>(new jk(context, str), null);
                        dd.a((Closeable) inputStreamOpenInputStream2);
                        dd.a((Closeable) null);
                        return pair;
                    }
                    inputStreamOpenInputStream = contentResolver.openInputStream(uri);
                    try {
                        Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                        if (bitmapDecodeStream == null) {
                            lw.b(f18427a, "Image decode fail");
                            com.huawei.openalliance.ad.ppskit.handlers.af.a(context).l(context.getPackageName(), 0);
                        }
                        Pair<Drawable, String> pair2 = new Pair<>(new BitmapDrawable(context.getResources(), bitmapDecodeStream), null);
                        dd.a((Closeable) inputStreamOpenInputStream2);
                        dd.a((Closeable) inputStreamOpenInputStream);
                        return pair2;
                    } catch (FileNotFoundException e10) {
                        e = e10;
                        strConcat = "loadFromProvider FileNotFoundException";
                        strConcat2 = "lfP ".concat(e.getClass().getSimpleName());
                        lw.c(f18427a, strConcat2);
                        dd.a((Closeable) inputStreamOpenInputStream2);
                        dd.a((Closeable) inputStreamOpenInputStream);
                        return new Pair<>(null, strConcat);
                    } catch (Exception e11) {
                        e = e11;
                        strConcat = "loadFromProvider ".concat(e.getClass().getSimpleName());
                        strConcat2 = "lfP ".concat(e.getClass().getSimpleName());
                        lw.c(f18427a, strConcat2);
                        dd.a((Closeable) inputStreamOpenInputStream2);
                        dd.a((Closeable) inputStreamOpenInputStream);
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
                    dd.a((Closeable) inputStream);
                    dd.a((Closeable) r10);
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
            dd.a((Closeable) inputStream);
            dd.a((Closeable) r10);
            throw th;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r9v16 */
    /* JADX WARN: Type inference failed for: r9v17 */
    /* JADX WARN: Type inference failed for: r9v3, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r9v5, types: [java.io.Closeable] */
    private static Pair<Drawable, String> a(BitmapFactory.Options options, String str, Context context, String str2) {
        InputStream inputStream;
        InputStream inputStreamOpenInputStream;
        InputStream inputStream2;
        String strConcat;
        String strConcat2;
        Pair<Drawable, String> pair;
        try {
            try {
                File fileB = ao.b(context, str, str2);
                if (fileB == null) {
                    pair = new Pair<>(null, "File is null");
                    dd.a((Closeable) null);
                } else {
                    Uri uriFromFile = Uri.fromFile(fileB);
                    ContentResolver contentResolver = context.getContentResolver();
                    inputStreamOpenInputStream = contentResolver.openInputStream(uriFromFile);
                    try {
                        if (a(inputStreamOpenInputStream) != 4) {
                            InputStream inputStreamOpenInputStream2 = contentResolver.openInputStream(uriFromFile);
                            try {
                                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpenInputStream2, null, options);
                                if (bitmapDecodeStream == null) {
                                    lw.b(f18427a, "Image decode fail");
                                    com.huawei.openalliance.ad.ppskit.handlers.af.a(context).l(context.getPackageName(), 0);
                                }
                                Pair<Drawable, String> pair2 = new Pair<>(new BitmapDrawable(context.getResources(), bitmapDecodeStream), null);
                                dd.a((Closeable) inputStreamOpenInputStream);
                                dd.a((Closeable) inputStreamOpenInputStream2);
                                return pair2;
                            } catch (FileNotFoundException e10) {
                                e = e10;
                                inputStream2 = inputStreamOpenInputStream2;
                                strConcat = "loadDiskImg FileNotFoundException";
                                strConcat2 = "lfP ".concat(e.getClass().getSimpleName());
                                str = inputStream2;
                                lw.c(f18427a, strConcat2);
                                dd.a((Closeable) inputStreamOpenInputStream);
                                dd.a((Closeable) str);
                                return new Pair<>(null, strConcat);
                            } catch (Throwable th2) {
                                th = th2;
                                inputStream = inputStreamOpenInputStream2;
                                strConcat = "loadDiskImg ".concat(th.getClass().getSimpleName());
                                strConcat2 = "lfP ".concat(th.getClass().getSimpleName());
                                str = inputStream;
                                lw.c(f18427a, strConcat2);
                                dd.a((Closeable) inputStreamOpenInputStream);
                                dd.a((Closeable) str);
                                return new Pair<>(null, strConcat);
                            }
                        }
                        pair = new Pair<>(new jk(context, fileB.getCanonicalPath()), null);
                        dd.a((Closeable) inputStreamOpenInputStream);
                    } catch (FileNotFoundException e11) {
                        e = e11;
                        inputStream2 = null;
                    } catch (Throwable th3) {
                        th = th3;
                        inputStream = null;
                    }
                }
                dd.a((Closeable) null);
                return pair;
            } catch (Throwable th4) {
                dd.a((Closeable) inputStreamOpenInputStream);
                dd.a((Closeable) str);
                throw th4;
            }
        } catch (FileNotFoundException e12) {
            e = e12;
            inputStream2 = null;
            inputStreamOpenInputStream = null;
        } catch (Throwable th5) {
            th = th5;
            inputStream = null;
            inputStreamOpenInputStream = null;
        }
    }

    public static String a(Context context, SourceParam sourceParam) {
        String str;
        String strE = sourceParam.e();
        if (TextUtils.isEmpty(strE) || !strE.contains(f18429c)) {
            str = "do not need dealUri";
        } else {
            f18428b = (Build.VERSION.SDK_INT < 28 || (com.huawei.openalliance.ad.ppskit.handlers.af.a(context).bZ(context.getPackageName()) & sourceParam.s()) != 1) ? f18431e : f18430d;
            if (!TextUtils.isEmpty(f18428b)) {
                lw.b(f18427a, "dealUri replaceAll by replacedImageType %s", f18428b);
                return strE.replaceAll(f18429c, f18428b);
            }
            str = "replacedImageType is null, return original url";
        }
        lw.b(f18427a, str);
        return strE;
    }

    public static void a(Context context, SourceParam sourceParam, ch chVar) {
        a(context, sourceParam, (String) null, (String) null, chVar);
    }

    public static void a(final Context context, final SourceParam sourceParam, final String str, final String str2, final ch chVar) {
        if (sourceParam == null || sourceParam.e() == null) {
            if (chVar != null) {
                chVar.a();
            }
            b(context, 1, sourceParam, "url is null", (String) null);
        } else {
            lw.b(f18427a, "load: " + dp.a(sourceParam.e()));
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bk.1
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (bk.f18432f) {
                        try {
                            String strE = sourceParam.e();
                            if (bk.e(strE)) {
                                bk.b(strE, chVar);
                                return;
                            }
                            bk.b(strE, chVar);
                            if (bk.b(context, sourceParam.e(), sourceParam.e(), sourceParam.n(), sourceParam)) {
                                return;
                            }
                            r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bk.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                                    bk.b(context, sourceParam, str, str2);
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

    public static void a(final Context context, final String str, final String str2, final ch chVar) {
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bk.3
            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (lw.a()) {
                        lw.a(bk.f18427a, "load image, filePath:%s", dp.a(str));
                    }
                    Drawable drawableI = bk.i(str);
                    if (drawableI == null) {
                        drawableI = (Drawable) bk.a(context, str, str2).first;
                    }
                    ch chVar2 = chVar;
                    if (chVar2 != null) {
                        if (drawableI == null) {
                            chVar2.a();
                        } else {
                            chVar2.a("", drawableI);
                        }
                    }
                } catch (Throwable unused) {
                    lw.d(bk.f18427a, "loadImage from filePath error");
                }
            }
        });
    }

    private static void a(Drawable drawable, Bitmap bitmap) {
        Canvas canvas = new Canvas(bitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
    }

    public static void a(SourceParam sourceParam) {
        if (sourceParam == null) {
            return;
        }
        bj.a().b(sourceParam.e());
    }

    private static void a(String str, Drawable drawable) {
        synchronized (f18432f) {
            try {
                Set<ch> setG = g(str);
                if (setG != null) {
                    Iterator<ch> it = setG.iterator();
                    while (it.hasNext()) {
                        it.next().a(str, drawable);
                    }
                }
                f(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private static int b(InputStream inputStream) {
        try {
            String strA = ao.a(inputStream);
            if ("47494638".equals(strA)) {
                return 4;
            }
            return strA != null ? 2 : 100;
        } catch (Resources.NotFoundException unused) {
            lw.d(f18427a, "resId is not found");
            return 100;
        }
    }

    public static Bitmap b(Drawable drawable) {
        Bitmap bitmapA;
        if (drawable == null || (bitmapA = a(drawable)) == null) {
            return null;
        }
        Matrix matrix = new Matrix();
        matrix.postScale(-1.0f, 1.0f);
        return Bitmap.createBitmap(bitmapA, 0, 0, bitmapA.getWidth(), bitmapA.getHeight(), matrix, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r3v2 */
    private static Pair<Drawable, String> b(BitmapFactory.Options options, String str, Context context) throws Throwable {
        InputStream inputStreamOpen;
        String strSubstring = str.substring(8);
        ?? r10 = 0;
        try {
            try {
                inputStreamOpen = context.getAssets().open(strSubstring);
                try {
                    if (a(inputStreamOpen) == 4) {
                        Pair<Drawable, String> pair = new Pair<>(new jk(context, str), null);
                        dd.a((Closeable) inputStreamOpen);
                        return pair;
                    }
                    Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen, null, options);
                    if (bitmapDecodeStream == null) {
                        lw.b(f18427a, "Image decode fail");
                        com.huawei.openalliance.ad.ppskit.handlers.af.a(context).l(context.getPackageName(), 0);
                    }
                    Pair<Drawable, String> pair2 = new Pair<>(new BitmapDrawable(context.getResources(), bitmapDecodeStream), null);
                    dd.a((Closeable) inputStreamOpen);
                    return pair2;
                } catch (IOException unused) {
                    lw.c(f18427a, "loadAssetImg IOException");
                    dd.a((Closeable) inputStreamOpen);
                    return new Pair<>(null, "loadAssetImg IOException");
                }
            } catch (Throwable th2) {
                th = th2;
                r10 = strSubstring;
                dd.a((Closeable) r10);
                throw th;
            }
        } catch (IOException unused2) {
            inputStreamOpen = null;
        } catch (Throwable th3) {
            th = th3;
            dd.a((Closeable) r10);
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context, int i10, SourceParam sourceParam, String str, String str2) {
        if (sourceParam == null || sourceParam.h() == null) {
            return;
        }
        new com.huawei.openalliance.ad.ppskit.ao(context).a(i10, str, sourceParam.h(), true, str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(final Context context, final SourceParam sourceParam, String str, String str2) {
        if (!de.i(sourceParam.e())) {
            boolean zD = de.a(sourceParam.e()) ? false : ao.d(context, sourceParam.e(), com.huawei.openalliance.ad.ppskit.constant.aw.hr);
            h(sourceParam.e());
            b(context, 2, sourceParam, "fromNet url is not http | " + sourceParam.r(), String.valueOf(zD));
            return;
        }
        lw.b(f18427a, "loadImageFromNet");
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content_id", str);
            jSONObject.put("slotid", str2);
            jSONObject.put("content", bq.b(sourceParam));
            le.b(context).a("downSourceFetcher", jSONObject.toString(), new lf<String>() { // from class: com.huawei.openalliance.ad.ppskit.utils.bk.2
                @Override // com.huawei.openalliance.ad.ppskit.lf
                public void a(String str3, lb<String> lbVar) {
                    Context context2;
                    SourceParam sourceParam2;
                    String str4;
                    int i10;
                    String str5 = (String) lbVar.a();
                    lw.b(bk.f18427a, "get drawable from net, errorCode: %s filePath: %s", Integer.valueOf(lbVar.b()), dp.a(str5));
                    if (str5 == null) {
                        bk.h(sourceParam.e());
                        context2 = context;
                        sourceParam2 = sourceParam;
                        str4 = "filepath is null";
                        i10 = 3;
                    } else {
                        if (bk.b(context, sourceParam.e(), str5, sourceParam.n(), sourceParam)) {
                            return;
                        }
                        bk.h(sourceParam.e());
                        context2 = context;
                        sourceParam2 = sourceParam;
                        str4 = "image not download";
                        i10 = 4;
                    }
                    bk.b(context2, i10, sourceParam2, str4, (String) null);
                }
            }, String.class);
        } catch (JSONException unused) {
            lw.c(f18427a, "loadImageInfo jsonex");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(String str, ch chVar) {
        if (chVar == null || TextUtils.isEmpty(str)) {
            return;
        }
        synchronized (f18432f) {
            try {
                Map<String, Set<ch>> map = f18433g;
                Set<ch> hashSet = map.get(str);
                if (hashSet == null) {
                    hashSet = new HashSet<>();
                    map.put(str, hashSet);
                }
                hashSet.add(chVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean b(Context context, String str, String str2, String str3, SourceParam sourceParam) {
        Drawable drawableI = i(str);
        if (drawableI != null) {
            lw.b(f18427a, "get drawable from cache");
            a(str, drawableI);
            return true;
        }
        if (de.i(str2)) {
            return false;
        }
        if (TextUtils.isEmpty(str3)) {
            str3 = com.huawei.openalliance.ad.ppskit.constant.aw.hr;
        }
        Pair<Drawable, String> pairA = a(context, str2, str3);
        Drawable drawable = (Drawable) pairA.first;
        sourceParam.f((String) pairA.second);
        if (drawable == null) {
            return false;
        }
        lw.b(f18427a, "get drawable from disk");
        bj.a().a(da.a(str), drawable);
        a(str, drawable);
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r4v2 */
    private static Pair<Drawable, String> c(BitmapFactory.Options options, String str, Context context) throws Throwable {
        InputStream inputStreamOpenRawResource;
        String str2 = "loadImage NumberFormatException";
        Resources resources = context.getResources();
        ?? r10 = 0;
        try {
            try {
                int i10 = Integer.parseInt(str.substring(6));
                inputStreamOpenRawResource = resources.openRawResource(i10);
                try {
                    if (a(inputStreamOpenRawResource) == 4) {
                        Pair<Drawable, String> pair = new Pair<>(new jk(context, str), null);
                        dd.a((Closeable) inputStreamOpenRawResource);
                        return pair;
                    }
                    Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(context.getResources(), i10, options);
                    if (bitmapDecodeResource == null) {
                        lw.b(f18427a, "Image decode fail");
                        com.huawei.openalliance.ad.ppskit.handlers.af.a(context).l(context.getPackageName(), 0);
                    }
                    Pair<Drawable, String> pair2 = new Pair<>(new BitmapDrawable(context.getResources(), bitmapDecodeResource), null);
                    dd.a((Closeable) inputStreamOpenRawResource);
                    return pair2;
                } catch (Resources.NotFoundException unused) {
                    str2 = "loadImage Resources.NotFoundException";
                    lw.c(f18427a, "loadImage NotFoundException");
                    dd.a((Closeable) inputStreamOpenRawResource);
                    return new Pair<>(null, str2);
                } catch (NumberFormatException unused2) {
                    lw.c(f18427a, "loadImage NumberFormatException");
                    dd.a((Closeable) inputStreamOpenRawResource);
                    return new Pair<>(null, str2);
                }
            } catch (Throwable th2) {
                th = th2;
                r10 = resources;
                dd.a((Closeable) r10);
                throw th;
            }
        } catch (Resources.NotFoundException unused3) {
            inputStreamOpenRawResource = null;
        } catch (NumberFormatException unused4) {
            inputStreamOpenRawResource = null;
        } catch (Throwable th3) {
            th = th3;
            dd.a((Closeable) r10);
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean e(String str) {
        boolean zContainsKey;
        synchronized (f18432f) {
            zContainsKey = f18433g.containsKey(str);
        }
        return zContainsKey;
    }

    private static void f(String str) {
        synchronized (f18432f) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    f18433g.remove(str);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private static Set<ch> g(String str) {
        return f18433g.get(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void h(String str) {
        synchronized (f18432f) {
            try {
                Set<ch> setG = g(str);
                if (setG != null) {
                    Iterator<ch> it = setG.iterator();
                    while (it.hasNext()) {
                        it.next().a();
                    }
                }
                f(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Drawable i(String str) {
        return bj.a().a(da.a(str));
    }
}
