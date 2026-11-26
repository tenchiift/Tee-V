package c3;

import ah.v2;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.VectorDrawable;
import android.net.Uri;
import android.os.Build;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.util.Xml;
import android.webkit.MimeTypeMap;
import androidx.appcompat.view.menu.r;
import dc.s;
import org.xmlpull.v1.XmlPullParserException;
import vd.c0;
import vd.v;
import xc.n;
import z2.t;

/* JADX INFO: loaded from: classes.dex */
public final class l implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f4740a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f4741b;

    public static final class a implements h.a<Uri> {
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            Uri uri = (Uri) obj;
            if (kotlin.jvm.internal.l.a(uri.getScheme(), "android.resource")) {
                return new l(uri, lVar);
            }
            return null;
        }
    }

    public l(Uri uri, h3.l lVar) {
        this.f4740a = uri;
        this.f4741b = lVar;
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:54:0x011e  */
    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) throws Throwable {
        Integer numN;
        Drawable drawable;
        Drawable dVar2;
        Uri uri = this.f4740a;
        String authority = uri.getAuthority();
        if (authority != null) {
            if (n.J(authority)) {
                authority = null;
            }
            if (authority != null) {
                String str = (String) s.j0(uri.getPathSegments());
                if (str == null || (numN = xc.k.n(10, str)) == null) {
                    throw new IllegalStateException("Invalid android.resource URI: " + uri);
                }
                int iIntValue = numN.intValue();
                h3.l lVar = this.f4741b;
                Context context = lVar.f23786a;
                Resources resources = authority.equals(context.getPackageName()) ? context.getResources() : context.getPackageManager().getResourcesForApplication(authority);
                TypedValue typedValue = new TypedValue();
                boolean z10 = true;
                resources.getValue(iIntValue, typedValue, true);
                CharSequence charSequence = typedValue.string;
                String strB = m3.j.b(MimeTypeMap.getSingleton(), charSequence.subSequence(n.L(charSequence, '/', 0, 6), charSequence.length()).toString());
                boolean zA = kotlin.jvm.internal.l.a(strB, "text/xml");
                z2.d dVar3 = z2.d.f37282c;
                if (!zA) {
                    TypedValue typedValue2 = new TypedValue();
                    return new m(new t(new c0(v.b(resources.openRawResource(iIntValue, typedValue2))), new v2(context, 17), new z2.s(authority, iIntValue, typedValue2.density)), strB, dVar3);
                }
                if (authority.equals(context.getPackageName())) {
                    drawable = cc.f.d(iIntValue, context);
                    if (drawable == null) {
                        throw new IllegalStateException(r.f(iIntValue, "Invalid resource ID: ").toString());
                    }
                } else {
                    XmlResourceParser xml = resources.getXml(iIntValue);
                    int next = xml.next();
                    while (next != 2 && next != 1) {
                        next = xml.next();
                    }
                    if (next != 2) {
                        throw new XmlPullParserException("No start tag found.");
                    }
                    if (Build.VERSION.SDK_INT < 24) {
                        String name = xml.getName();
                        if (kotlin.jvm.internal.l.a(name, "vector")) {
                            AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
                            Resources.Theme theme = context.getTheme();
                            dVar2 = new e2.i();
                            dVar2.inflate(resources, xml, attributeSetAsAttributeSet, theme);
                        } else if (kotlin.jvm.internal.l.a(name, "animated-vector")) {
                            AttributeSet attributeSetAsAttributeSet2 = Xml.asAttributeSet(xml);
                            Resources.Theme theme2 = context.getTheme();
                            dVar2 = new e2.d(context, 0);
                            dVar2.inflate(resources, xml, attributeSetAsAttributeSet2, theme2);
                        } else {
                            Resources.Theme theme3 = context.getTheme();
                            ThreadLocal<TypedValue> threadLocal = k0.h.f26118a;
                            drawable = resources.getDrawable(iIntValue, theme3);
                            if (drawable == null) {
                                throw new IllegalStateException(r.f(iIntValue, "Invalid resource ID: ").toString());
                            }
                        }
                        drawable = dVar2;
                    } else {
                        Resources.Theme theme4 = context.getTheme();
                        ThreadLocal<TypedValue> threadLocal2 = k0.h.f26118a;
                        drawable = resources.getDrawable(iIntValue, theme4);
                        if (drawable == null) {
                            throw new IllegalStateException(r.f(iIntValue, "Invalid resource ID: ").toString());
                        }
                    }
                }
                if (!(drawable instanceof VectorDrawable) && !(drawable instanceof e2.i)) {
                    z10 = false;
                }
                if (z10) {
                    drawable = new BitmapDrawable(context.getResources(), m3.l.a(drawable, lVar.f23787b, lVar.f23789d, lVar.f23790e, lVar.f23791f));
                }
                return new f(drawable, z10, dVar3);
            }
        }
        throw new IllegalStateException("Invalid android.resource URI: " + uri);
    }
}
