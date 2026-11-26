package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.TypedValue;
import android.util.Xml;
import d0.d;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f2391a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f2392b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public EnumC0017a f2393c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2394d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f2395e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f2396f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2397g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f2398h;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: androidx.constraintlayout.widget.a$a, reason: collision with other inner class name */
    public static final class EnumC0017a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0017a f2399a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final EnumC0017a f2400b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final EnumC0017a f2401c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final EnumC0017a f2402d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final EnumC0017a f2403e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final EnumC0017a f2404f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static final EnumC0017a f2405g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final EnumC0017a f2406h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final /* synthetic */ EnumC0017a[] f2407i;

        static {
            EnumC0017a enumC0017a = new EnumC0017a("INT_TYPE", 0);
            f2399a = enumC0017a;
            EnumC0017a enumC0017a2 = new EnumC0017a("FLOAT_TYPE", 1);
            f2400b = enumC0017a2;
            EnumC0017a enumC0017a3 = new EnumC0017a("COLOR_TYPE", 2);
            f2401c = enumC0017a3;
            EnumC0017a enumC0017a4 = new EnumC0017a("COLOR_DRAWABLE_TYPE", 3);
            f2402d = enumC0017a4;
            EnumC0017a enumC0017a5 = new EnumC0017a("STRING_TYPE", 4);
            f2403e = enumC0017a5;
            EnumC0017a enumC0017a6 = new EnumC0017a("BOOLEAN_TYPE", 5);
            f2404f = enumC0017a6;
            EnumC0017a enumC0017a7 = new EnumC0017a("DIMENSION_TYPE", 6);
            f2405g = enumC0017a7;
            EnumC0017a enumC0017a8 = new EnumC0017a("REFERENCE_TYPE", 7);
            f2406h = enumC0017a8;
            f2407i = new EnumC0017a[]{enumC0017a, enumC0017a2, enumC0017a3, enumC0017a4, enumC0017a5, enumC0017a6, enumC0017a7, enumC0017a8};
        }

        public EnumC0017a() {
            throw null;
        }

        public static EnumC0017a valueOf(String str) {
            return (EnumC0017a) Enum.valueOf(EnumC0017a.class, str);
        }

        public static EnumC0017a[] values() {
            return (EnumC0017a[]) f2407i.clone();
        }
    }

    public a(a aVar, Object obj) {
        this.f2392b = aVar.f2392b;
        this.f2393c = aVar.f2393c;
        b(obj);
    }

    public static void a(Context context, XmlResourceParser xmlResourceParser, HashMap map) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xmlResourceParser), d.f21240e);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        String string = null;
        Object objValueOf = null;
        EnumC0017a enumC0017a = null;
        boolean z10 = false;
        for (int i10 = 0; i10 < indexCount; i10++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i10);
            if (index == 0) {
                string = typedArrayObtainStyledAttributes.getString(index);
                if (string != null && string.length() > 0) {
                    string = Character.toUpperCase(string.charAt(0)) + string.substring(1);
                }
            } else if (index == 10) {
                string = typedArrayObtainStyledAttributes.getString(index);
                z10 = true;
            } else if (index == 1) {
                objValueOf = Boolean.valueOf(typedArrayObtainStyledAttributes.getBoolean(index, false));
                enumC0017a = EnumC0017a.f2404f;
            } else if (index == 3) {
                objValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getColor(index, 0));
                enumC0017a = EnumC0017a.f2401c;
            } else if (index == 2) {
                objValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getColor(index, 0));
                enumC0017a = EnumC0017a.f2402d;
            } else {
                EnumC0017a enumC0017a2 = EnumC0017a.f2405g;
                if (index == 7) {
                    objValueOf = Float.valueOf(TypedValue.applyDimension(1, typedArrayObtainStyledAttributes.getDimension(index, 0.0f), context.getResources().getDisplayMetrics()));
                } else if (index == 4) {
                    objValueOf = Float.valueOf(typedArrayObtainStyledAttributes.getDimension(index, 0.0f));
                } else if (index == 5) {
                    objValueOf = Float.valueOf(typedArrayObtainStyledAttributes.getFloat(index, Float.NaN));
                    enumC0017a = EnumC0017a.f2400b;
                } else if (index == 6) {
                    objValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getInteger(index, -1));
                    enumC0017a = EnumC0017a.f2399a;
                } else if (index == 9) {
                    objValueOf = typedArrayObtainStyledAttributes.getString(index);
                    enumC0017a = EnumC0017a.f2403e;
                } else if (index == 8) {
                    int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                    if (resourceId == -1) {
                        resourceId = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    objValueOf = Integer.valueOf(resourceId);
                    enumC0017a = EnumC0017a.f2406h;
                }
                enumC0017a = enumC0017a2;
            }
        }
        if (string != null && objValueOf != null) {
            a aVar = new a();
            aVar.f2392b = string;
            aVar.f2393c = enumC0017a;
            aVar.f2391a = z10;
            aVar.b(objValueOf);
            map.put(string, aVar);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void b(Object obj) {
        switch (this.f2393c.ordinal()) {
            case 0:
            case 7:
                this.f2394d = ((Integer) obj).intValue();
                break;
            case 1:
                this.f2395e = ((Float) obj).floatValue();
                break;
            case 2:
            case 3:
                this.f2398h = ((Integer) obj).intValue();
                break;
            case 4:
                this.f2396f = (String) obj;
                break;
            case 5:
                this.f2397g = ((Boolean) obj).booleanValue();
                break;
            case 6:
                this.f2395e = ((Float) obj).floatValue();
                break;
        }
    }
}
