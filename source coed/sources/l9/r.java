package l9;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.AttributeSet;
import android.util.StateSet;
import android.util.TypedValue;
import java.io.IOException;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f27653a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a f27654b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[][] f27655c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a[] f27656d;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public b f27657a;
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f27658a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final float f27659b;

        public b(c cVar, float f10) {
            this.f27658a = cVar;
            this.f27659b = f10;
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c f27660a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final c f27661b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ c[] f27662c;

        static {
            c cVar = new c("PERCENT", 0);
            f27660a = cVar;
            c cVar2 = new c("PIXELS", 1);
            f27661b = cVar2;
            f27662c = new c[]{cVar, cVar2};
        }

        public c() {
            throw null;
        }

        public static c valueOf(String str) {
            return (c) Enum.valueOf(c.class, str);
        }

        public static c[] values() {
            return (c[]) f27662c.clone();
        }
    }

    /* JADX WARN: Code duplicated, block: B:28:0x006d  */
    public final void a(Context context, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        b bVar;
        int depth = xmlResourceParser.getDepth() + 1;
        while (true) {
            int next = xmlResourceParser.next();
            if (next == 1) {
                return;
            }
            int depth2 = xmlResourceParser.getDepth();
            if (depth2 < depth && next == 3) {
                return;
            }
            if (next == 2 && depth2 <= depth && xmlResourceParser.getName().equals("item")) {
                Resources resources = context.getResources();
                int[] iArr = n8.a.E;
                TypedArray typedArrayObtainAttributes = theme == null ? resources.obtainAttributes(attributeSet, iArr) : theme.obtainStyledAttributes(attributeSet, iArr, 0, 0);
                TypedValue typedValuePeekValue = typedArrayObtainAttributes.peekValue(0);
                if (typedValuePeekValue != null) {
                    int i10 = typedValuePeekValue.type;
                    if (i10 == 5) {
                        bVar = new b(c.f27661b, TypedValue.complexToDimensionPixelSize(typedValuePeekValue.data, typedArrayObtainAttributes.getResources().getDisplayMetrics()));
                    } else if (i10 == 6) {
                        bVar = new b(c.f27660a, typedValuePeekValue.getFraction(1.0f, 1.0f));
                    } else {
                        bVar = null;
                    }
                } else {
                    bVar = null;
                }
                typedArrayObtainAttributes.recycle();
                int attributeCount = attributeSet.getAttributeCount();
                int[] iArr2 = new int[attributeCount];
                int i11 = 0;
                for (int i12 = 0; i12 < attributeCount; i12++) {
                    int attributeNameResource = attributeSet.getAttributeNameResource(i12);
                    if (attributeNameResource != R.attr.widthChange) {
                        int i13 = i11 + 1;
                        if (!attributeSet.getAttributeBooleanValue(i12, false)) {
                            attributeNameResource = -attributeNameResource;
                        }
                        iArr2[i11] = attributeNameResource;
                        i11 = i13;
                    }
                }
                int[] iArrTrimStateSet = StateSet.trimStateSet(iArr2, i11);
                a aVar = new a();
                aVar.f27657a = bVar;
                int i14 = this.f27653a;
                if (i14 == 0 || iArrTrimStateSet.length == 0) {
                    this.f27654b = aVar;
                }
                int[][] iArr3 = this.f27655c;
                if (i14 >= iArr3.length) {
                    int i15 = i14 + 10;
                    int[][] iArr4 = new int[i15][];
                    System.arraycopy(iArr3, 0, iArr4, 0, i14);
                    this.f27655c = iArr4;
                    a[] aVarArr = new a[i15];
                    System.arraycopy(this.f27656d, 0, aVarArr, 0, i14);
                    this.f27656d = aVarArr;
                }
                int[][] iArr5 = this.f27655c;
                int i16 = this.f27653a;
                iArr5[i16] = iArrTrimStateSet;
                this.f27656d[i16] = aVar;
                this.f27653a = i16 + 1;
            }
        }
    }
}
