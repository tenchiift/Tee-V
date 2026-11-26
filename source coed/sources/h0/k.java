package h0;

import android.app.PendingIntent;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import androidx.core.graphics.drawable.IconCompat;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Bundle f23613a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public IconCompat f23614b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final v[] f23615c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f23616d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f23617e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @Deprecated
    public final int f23618f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final CharSequence f23619g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final PendingIntent f23620h;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final IconCompat f23621a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final CharSequence f23622b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final PendingIntent f23623c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f23624d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Bundle f23625e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final ArrayList<v> f23626f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final boolean f23627g;

        public a(int i10, String str, PendingIntent pendingIntent) {
            this(i10 != 0 ? IconCompat.b(null, "", i10) : null, str, pendingIntent, new Bundle());
        }

        public a(IconCompat iconCompat, CharSequence charSequence, PendingIntent pendingIntent, Bundle bundle) {
            this.f23624d = true;
            this.f23627g = true;
            this.f23621a = iconCompat;
            this.f23622b = m.b(charSequence);
            this.f23623c = pendingIntent;
            this.f23625e = bundle;
            this.f23626f = null;
            this.f23624d = true;
            this.f23627g = true;
        }

        public final k a() {
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            ArrayList<v> arrayList3 = this.f23626f;
            if (arrayList3 != null) {
                int size = arrayList3.size();
                int i10 = 0;
                while (i10 < size) {
                    v vVar = arrayList3.get(i10);
                    i10++;
                    v vVar2 = vVar;
                    vVar2.getClass();
                    arrayList2.add(vVar2);
                }
            }
            return new k(this.f23621a, this.f23622b, this.f23623c, this.f23625e, arrayList2.isEmpty() ? null : (v[]) arrayList2.toArray(new v[arrayList2.size()]), arrayList.isEmpty() ? null : (v[]) arrayList.toArray(new v[arrayList.size()]), this.f23624d, this.f23627g);
        }
    }

    public k(int i10, String str, PendingIntent pendingIntent) {
        this(i10 != 0 ? IconCompat.b(null, "", i10) : null, str, pendingIntent, new Bundle(), null, null, true, true);
    }

    public k(IconCompat iconCompat, CharSequence charSequence, PendingIntent pendingIntent, Bundle bundle, v[] vVarArr, v[] vVarArr2, boolean z10, boolean z11) {
        int i10;
        this.f23617e = true;
        this.f23614b = iconCompat;
        if (iconCompat != null) {
            int iIntValue = iconCompat.f2573a;
            if (iIntValue == -1 && (i10 = Build.VERSION.SDK_INT) >= 23) {
                Object obj = iconCompat.f2574b;
                if (i10 >= 28) {
                    iIntValue = IconCompat.c.c(obj);
                } else {
                    try {
                        iIntValue = ((Integer) obj.getClass().getMethod("getType", null).invoke(obj, null)).intValue();
                    } catch (IllegalAccessException e10) {
                        Log.e("IconCompat", "Unable to get icon type " + obj, e10);
                        iIntValue = -1;
                    } catch (NoSuchMethodException e11) {
                        Log.e("IconCompat", "Unable to get icon type " + obj, e11);
                        iIntValue = -1;
                    } catch (InvocationTargetException e12) {
                        Log.e("IconCompat", "Unable to get icon type " + obj, e12);
                        iIntValue = -1;
                    }
                }
            }
            if (iIntValue == 2) {
                this.f23618f = iconCompat.c();
            }
        }
        this.f23619g = m.b(charSequence);
        this.f23620h = pendingIntent;
        this.f23613a = bundle == null ? new Bundle() : bundle;
        this.f23615c = vVarArr;
        this.f23616d = z10;
        this.f23617e = z11;
    }
}
