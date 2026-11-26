package l9;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.AttributeSet;
import android.util.StateSet;
import android.util.Xml;
import j$.util.Objects;
import java.io.IOException;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27637a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f27638b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[][] f27639c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final k[] f27640d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p f27641e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final p f27642f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final p f27643g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final p f27644h;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f27645a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public k f27646b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int[][] f27647c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public k[] f27648d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public p f27649e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public p f27650f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public p f27651g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public p f27652h;

        public a(k kVar) {
            b();
            a(StateSet.WILD_CARD, kVar);
        }

        public final void a(int[] iArr, k kVar) {
            int i10 = this.f27645a;
            if (i10 == 0 || iArr.length == 0) {
                this.f27646b = kVar;
            }
            int[][] iArr2 = this.f27647c;
            if (i10 >= iArr2.length) {
                int i11 = i10 + 10;
                int[][] iArr3 = new int[i11][];
                System.arraycopy(iArr2, 0, iArr3, 0, i10);
                this.f27647c = iArr3;
                k[] kVarArr = new k[i11];
                System.arraycopy(this.f27648d, 0, kVarArr, 0, i10);
                this.f27648d = kVarArr;
            }
            int[][] iArr4 = this.f27647c;
            int i12 = this.f27645a;
            iArr4[i12] = iArr;
            this.f27648d[i12] = kVar;
            this.f27645a = i12 + 1;
        }

        public final void b() {
            this.f27646b = new k();
            this.f27647c = new int[10][];
            this.f27648d = new k[10];
        }
    }

    public q(a aVar) {
        this.f27637a = aVar.f27645a;
        this.f27638b = aVar.f27646b;
        this.f27639c = aVar.f27647c;
        this.f27640d = aVar.f27648d;
        this.f27641e = aVar.f27649e;
        this.f27642f = aVar.f27650f;
        this.f27643g = aVar.f27651g;
        this.f27644h = aVar.f27652h;
    }

    public static void a(a aVar, Context context, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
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
                int[] iArr = n8.a.u;
                TypedArray typedArrayObtainAttributes = theme == null ? resources.obtainAttributes(attributeSet, iArr) : theme.obtainStyledAttributes(attributeSet, iArr, 0, 0);
                k kVarA = k.a(context, typedArrayObtainAttributes.getResourceId(0, 0), typedArrayObtainAttributes.getResourceId(1, 0)).a();
                typedArrayObtainAttributes.recycle();
                int attributeCount = attributeSet.getAttributeCount();
                int[] iArr2 = new int[attributeCount];
                int i10 = 0;
                for (int i11 = 0; i11 < attributeCount; i11++) {
                    int attributeNameResource = attributeSet.getAttributeNameResource(i11);
                    if (attributeNameResource != R.attr.shapeAppearance && attributeNameResource != R.attr.shapeAppearanceOverlay) {
                        int i12 = i10 + 1;
                        if (!attributeSet.getAttributeBooleanValue(i11, false)) {
                            attributeNameResource = -attributeNameResource;
                        }
                        iArr2[i10] = attributeNameResource;
                        i10 = i12;
                    }
                }
                aVar.a(StateSet.trimStateSet(iArr2, i10), kVarA);
            }
        }
    }

    public static q b(Context context, TypedArray typedArray, int i10) {
        int next;
        int resourceId = typedArray.getResourceId(i10, 0);
        if (resourceId == 0 || !Objects.equals(context.getResources().getResourceTypeName(resourceId), "xml")) {
            return null;
        }
        a aVar = new a();
        aVar.b();
        try {
            XmlResourceParser xml = context.getResources().getXml(resourceId);
            try {
                AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
                do {
                    next = xml.next();
                    if (next == 2) {
                        break;
                    }
                } while (next != 1);
                if (next != 2) {
                    throw new XmlPullParserException("No start tag found");
                }
                if (xml.getName().equals("selector")) {
                    a(aVar, context, xml, attributeSetAsAttributeSet, context.getTheme());
                }
                xml.close();
                if (aVar.f27645a == 0) {
                    return null;
                }
                return new q(aVar);
            } catch (Throwable th2) {
                if (xml != null) {
                    try {
                        xml.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                }
                throw th2;
            }
        } catch (Resources.NotFoundException | IOException | XmlPullParserException unused) {
            aVar.b();
        }
    }

    public final k c() {
        k kVar = this.f27638b;
        p pVar = this.f27644h;
        p pVar2 = this.f27643g;
        p pVar3 = this.f27642f;
        p pVar4 = this.f27641e;
        if (pVar4 == null && pVar3 == null && pVar2 == null && pVar == null) {
            return kVar;
        }
        k.a aVarG = kVar.g();
        if (pVar4 != null) {
            aVarG.f27588e = pVar4.f27634b;
        }
        if (pVar3 != null) {
            aVarG.f27589f = pVar3.f27634b;
        }
        if (pVar2 != null) {
            aVarG.f27591h = pVar2.f27634b;
        }
        if (pVar != null) {
            aVarG.f27590g = pVar.f27634b;
        }
        return aVarG.a();
    }

    public final boolean d() {
        p pVar;
        p pVar2;
        p pVar3;
        p pVar4;
        return this.f27637a > 1 || ((pVar = this.f27641e) != null && pVar.f27633a > 1) || (((pVar2 = this.f27642f) != null && pVar2.f27633a > 1) || (((pVar3 = this.f27643g) != null && pVar3.f27633a > 1) || ((pVar4 = this.f27644h) != null && pVar4.f27633a > 1)));
    }
}
