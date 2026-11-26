package androidx.core.graphics.drawable;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Shader;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Build;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import androidx.versionedparcelable.CustomVersionedParcelable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
public class IconCompat extends CustomVersionedParcelable {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final PorterDuff.Mode f2572k = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2573a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f2574b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public byte[] f2575c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Parcelable f2576d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2577e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2578f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ColorStateList f2579g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PorterDuff.Mode f2580h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f2581i;
    public String j;

    public static class a {
        public static Icon a(IconCompat iconCompat, Context context) {
            Icon iconCreateWithBitmap;
            String strB;
            int i10;
            InputStream inputStreamOpenInputStream;
            switch (iconCompat.f2573a) {
                case -1:
                    return (Icon) iconCompat.f2574b;
                case 0:
                default:
                    throw new IllegalArgumentException("Unknown type");
                case 1:
                    iconCreateWithBitmap = Icon.createWithBitmap((Bitmap) iconCompat.f2574b);
                    break;
                case 2:
                    int i11 = iconCompat.f2573a;
                    if (i11 == -1 && (i10 = Build.VERSION.SDK_INT) >= 23) {
                        Object obj = iconCompat.f2574b;
                        if (i10 >= 28) {
                            strB = c.b(obj);
                        } else {
                            try {
                                strB = (String) obj.getClass().getMethod("getResPackage", null).invoke(obj, null);
                            } catch (IllegalAccessException e10) {
                                Log.e("IconCompat", "Unable to get icon package", e10);
                                strB = null;
                            } catch (NoSuchMethodException e11) {
                                Log.e("IconCompat", "Unable to get icon package", e11);
                                strB = null;
                            } catch (InvocationTargetException e12) {
                                Log.e("IconCompat", "Unable to get icon package", e12);
                                strB = null;
                            }
                        }
                    } else {
                        if (i11 != 2) {
                            throw new IllegalStateException("called getResPackage() on " + iconCompat);
                        }
                        String str = iconCompat.j;
                        strB = (str == null || TextUtils.isEmpty(str)) ? ((String) iconCompat.f2574b).split(":", -1)[0] : iconCompat.j;
                    }
                    iconCreateWithBitmap = Icon.createWithResource(strB, iconCompat.f2577e);
                    break;
                case 3:
                    iconCreateWithBitmap = Icon.createWithData((byte[]) iconCompat.f2574b, iconCompat.f2577e, iconCompat.f2578f);
                    break;
                case 4:
                    iconCreateWithBitmap = Icon.createWithContentUri((String) iconCompat.f2574b);
                    break;
                case 5:
                    iconCreateWithBitmap = Build.VERSION.SDK_INT < 26 ? Icon.createWithBitmap(IconCompat.a((Bitmap) iconCompat.f2574b, false)) : b.a((Bitmap) iconCompat.f2574b);
                    break;
                case 6:
                    int i12 = Build.VERSION.SDK_INT;
                    if (i12 >= 30) {
                        iconCreateWithBitmap = d.a(iconCompat.d());
                    } else {
                        if (context == null) {
                            throw new IllegalArgumentException("Context is required to resolve the file uri of the icon: " + iconCompat.d());
                        }
                        Uri uriD = iconCompat.d();
                        String scheme = uriD.getScheme();
                        if ("content".equals(scheme) || "file".equals(scheme)) {
                            try {
                                inputStreamOpenInputStream = context.getContentResolver().openInputStream(uriD);
                            } catch (Exception e13) {
                                Log.w("IconCompat", "Unable to load image from URI: " + uriD, e13);
                                inputStreamOpenInputStream = null;
                            }
                        } else {
                            try {
                                inputStreamOpenInputStream = new FileInputStream(new File((String) iconCompat.f2574b));
                            } catch (FileNotFoundException e14) {
                                Log.w("IconCompat", "Unable to load image from path: " + uriD, e14);
                                inputStreamOpenInputStream = null;
                            }
                        }
                        if (inputStreamOpenInputStream == null) {
                            throw new IllegalStateException("Cannot load adaptive icon from uri: " + iconCompat.d());
                        }
                        if (i12 < 26) {
                            iconCreateWithBitmap = Icon.createWithBitmap(IconCompat.a(BitmapFactory.decodeStream(inputStreamOpenInputStream), false));
                        } else {
                            iconCreateWithBitmap = b.a(BitmapFactory.decodeStream(inputStreamOpenInputStream));
                        }
                    }
                    break;
            }
            ColorStateList colorStateList = iconCompat.f2579g;
            if (colorStateList != null) {
                iconCreateWithBitmap.setTintList(colorStateList);
            }
            PorterDuff.Mode mode = iconCompat.f2580h;
            if (mode != IconCompat.f2572k) {
                iconCreateWithBitmap.setTintMode(mode);
            }
            return iconCreateWithBitmap;
        }
    }

    public static class b {
        public static Icon a(Bitmap bitmap) {
            return Icon.createWithAdaptiveBitmap(bitmap);
        }
    }

    public static class c {
        public static int a(Object obj) {
            return ((Icon) obj).getResId();
        }

        public static String b(Object obj) {
            return ((Icon) obj).getResPackage();
        }

        public static int c(Object obj) {
            return ((Icon) obj).getType();
        }

        public static Uri d(Object obj) {
            return ((Icon) obj).getUri();
        }
    }

    public static class d {
        public static Icon a(Uri uri) {
            return Icon.createWithAdaptiveBitmapContentUri(uri);
        }
    }

    public IconCompat() {
        this.f2573a = -1;
        this.f2575c = null;
        this.f2576d = null;
        this.f2577e = 0;
        this.f2578f = 0;
        this.f2579g = null;
        this.f2580h = f2572k;
        this.f2581i = null;
    }

    public IconCompat(int i10) {
        this.f2575c = null;
        this.f2576d = null;
        this.f2577e = 0;
        this.f2578f = 0;
        this.f2579g = null;
        this.f2580h = f2572k;
        this.f2581i = null;
        this.f2573a = i10;
    }

    public static Bitmap a(Bitmap bitmap, boolean z10) {
        int iMin = (int) (Math.min(bitmap.getWidth(), bitmap.getHeight()) * 0.6666667f);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iMin, iMin, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint(3);
        float f10 = iMin;
        float f11 = 0.5f * f10;
        float f12 = 0.9166667f * f11;
        if (z10) {
            float f13 = 0.010416667f * f10;
            paint.setColor(0);
            paint.setShadowLayer(f13, 0.0f, f10 * 0.020833334f, 1023410176);
            canvas.drawCircle(f11, f11, f12, paint);
            paint.setShadowLayer(f13, 0.0f, 0.0f, 503316480);
            canvas.drawCircle(f11, f11, f12, paint);
            paint.clearShadowLayer();
        }
        paint.setColor(-16777216);
        Shader.TileMode tileMode = Shader.TileMode.CLAMP;
        BitmapShader bitmapShader = new BitmapShader(bitmap, tileMode, tileMode);
        Matrix matrix = new Matrix();
        matrix.setTranslate((-(bitmap.getWidth() - iMin)) / 2.0f, (-(bitmap.getHeight() - iMin)) / 2.0f);
        bitmapShader.setLocalMatrix(matrix);
        paint.setShader(bitmapShader);
        canvas.drawCircle(f11, f11, f12, paint);
        canvas.setBitmap(null);
        return bitmapCreateBitmap;
    }

    public static IconCompat b(Resources resources, String str, int i10) {
        str.getClass();
        if (i10 == 0) {
            throw new IllegalArgumentException("Drawable resource ID must not be 0");
        }
        IconCompat iconCompat = new IconCompat(2);
        iconCompat.f2577e = i10;
        if (resources != null) {
            try {
                iconCompat.f2574b = resources.getResourceName(i10);
            } catch (Resources.NotFoundException unused) {
                throw new IllegalArgumentException("Icon resource cannot be found");
            }
        } else {
            iconCompat.f2574b = str;
        }
        iconCompat.j = str;
        return iconCompat;
    }

    public final int c() {
        int i10;
        int i11 = this.f2573a;
        if (i11 != -1 || (i10 = Build.VERSION.SDK_INT) < 23) {
            if (i11 == 2) {
                return this.f2577e;
            }
            throw new IllegalStateException("called getResId() on " + this);
        }
        Object obj = this.f2574b;
        if (i10 >= 28) {
            return c.a(obj);
        }
        try {
            return ((Integer) obj.getClass().getMethod("getResId", null).invoke(obj, null)).intValue();
        } catch (IllegalAccessException e10) {
            Log.e("IconCompat", "Unable to get icon resource", e10);
            return 0;
        } catch (NoSuchMethodException e11) {
            Log.e("IconCompat", "Unable to get icon resource", e11);
            return 0;
        } catch (InvocationTargetException e12) {
            Log.e("IconCompat", "Unable to get icon resource", e12);
            return 0;
        }
    }

    public final Uri d() {
        int i10;
        int i11 = this.f2573a;
        if (i11 != -1 || (i10 = Build.VERSION.SDK_INT) < 23) {
            if (i11 == 4 || i11 == 6) {
                return Uri.parse((String) this.f2574b);
            }
            throw new IllegalStateException("called getUri() on " + this);
        }
        Object obj = this.f2574b;
        if (i10 >= 28) {
            return c.d(obj);
        }
        try {
            return (Uri) obj.getClass().getMethod("getUri", null).invoke(obj, null);
        } catch (IllegalAccessException e10) {
            Log.e("IconCompat", "Unable to get icon uri", e10);
            return null;
        } catch (NoSuchMethodException e11) {
            Log.e("IconCompat", "Unable to get icon uri", e11);
            return null;
        } catch (InvocationTargetException e12) {
            Log.e("IconCompat", "Unable to get icon uri", e12);
            return null;
        }
    }

    public final Icon e(Context context) {
        if (Build.VERSION.SDK_INT >= 23) {
            return a.a(this, context);
        }
        throw new UnsupportedOperationException("This method is only supported on API level 23+");
    }

    public final String toString() {
        String str;
        if (this.f2573a == -1) {
            return String.valueOf(this.f2574b);
        }
        StringBuilder sb2 = new StringBuilder("Icon(typ=");
        switch (this.f2573a) {
            case 1:
                str = "BITMAP";
                break;
            case 2:
                str = "RESOURCE";
                break;
            case 3:
                str = "DATA";
                break;
            case 4:
                str = "URI";
                break;
            case 5:
                str = "BITMAP_MASKABLE";
                break;
            case 6:
                str = "URI_MASKABLE";
                break;
            default:
                str = "UNKNOWN";
                break;
        }
        sb2.append(str);
        switch (this.f2573a) {
            case 1:
            case 5:
                sb2.append(" size=");
                sb2.append(((Bitmap) this.f2574b).getWidth());
                sb2.append("x");
                sb2.append(((Bitmap) this.f2574b).getHeight());
                break;
            case 2:
                sb2.append(" pkg=");
                sb2.append(this.j);
                sb2.append(" id=");
                sb2.append(String.format("0x%08x", Integer.valueOf(c())));
                break;
            case 3:
                sb2.append(" len=");
                sb2.append(this.f2577e);
                if (this.f2578f != 0) {
                    sb2.append(" off=");
                    sb2.append(this.f2578f);
                }
                break;
            case 4:
            case 6:
                sb2.append(" uri=");
                sb2.append(this.f2574b);
                break;
        }
        if (this.f2579g != null) {
            sb2.append(" tint=");
            sb2.append(this.f2579g);
        }
        if (this.f2580h != f2572k) {
            sb2.append(" mode=");
            sb2.append(this.f2580h);
        }
        sb2.append(")");
        return sb2.toString();
    }
}
