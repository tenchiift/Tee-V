package n;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.PorterDuff;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Xml;
import android.view.InflateException;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import androidx.appcompat.app.r;
import androidx.appcompat.view.menu.MenuItemWrapperICS;
import androidx.appcompat.view.menu.j;
import androidx.appcompat.widget.b0;
import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import t0.m;

/* JADX INFO: loaded from: classes.dex */
public final class f extends MenuInflater {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Class<?>[] f28527e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Class<?>[] f28528f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f28529a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f28530b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f28531c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f28532d;

    public static class a implements MenuItem.OnMenuItemClickListener {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final Class<?>[] f28533c = {MenuItem.class};

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f28534a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Method f28535b;

        @Override // android.view.MenuItem.OnMenuItemClickListener
        public final boolean onMenuItemClick(MenuItem menuItem) {
            Object obj = this.f28534a;
            Method method = this.f28535b;
            try {
                if (method.getReturnType() == Boolean.TYPE) {
                    return ((Boolean) method.invoke(obj, menuItem)).booleanValue();
                }
                method.invoke(obj, menuItem);
                return true;
            } catch (Exception e10) {
                throw new RuntimeException(e10);
            }
        }
    }

    public class b {
        public CharSequence A;
        public CharSequence B;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Menu f28536a;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f28543h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f28544i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public CharSequence f28545k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public CharSequence f28546l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f28547m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public char f28548n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f28549o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public char f28550p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f28551q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public int f28552r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public boolean f28553s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public boolean f28554t;
        public boolean u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public int f28555v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public int f28556w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public String f28557x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public String f28558y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public t0.b f28559z;
        public ColorStateList C = null;
        public PorterDuff.Mode D = null;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f28537b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f28538c = 0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f28539d = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f28540e = 0;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f28541f = true;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f28542g = true;

        public b(Menu menu) {
            this.f28536a = menu;
        }

        public final <T> T a(String str, Class<?>[] clsArr, Object[] objArr) {
            try {
                Constructor<?> constructor = Class.forName(str, false, f.this.f28531c.getClassLoader()).getConstructor(clsArr);
                constructor.setAccessible(true);
                return (T) constructor.newInstance(objArr);
            } catch (Exception e10) {
                Log.w("SupportMenuInflater", "Cannot instantiate class: " + str, e10);
                return null;
            }
        }

        public final void b(MenuItem menuItem) {
            f fVar = f.this;
            Context context = fVar.f28531c;
            boolean z10 = false;
            menuItem.setChecked(this.f28553s).setVisible(this.f28554t).setEnabled(this.u).setCheckable(this.f28552r >= 1).setTitleCondensed(this.f28546l).setIcon(this.f28547m);
            int i10 = this.f28555v;
            if (i10 >= 0) {
                menuItem.setShowAsAction(i10);
            }
            if (this.f28558y != null) {
                if (context.isRestricted()) {
                    throw new IllegalStateException("The android:onClick attribute cannot be used within a restricted context");
                }
                if (fVar.f28532d == null) {
                    fVar.f28532d = f.a(context);
                }
                Object obj = fVar.f28532d;
                String str = this.f28558y;
                a aVar = new a();
                aVar.f28534a = obj;
                Class<?> cls = obj.getClass();
                try {
                    aVar.f28535b = cls.getMethod(str, a.f28533c);
                    menuItem.setOnMenuItemClickListener(aVar);
                } catch (Exception e10) {
                    StringBuilder sbB = r.b("Couldn't resolve menu item onClick handler ", str, " in class ");
                    sbB.append(cls.getName());
                    InflateException inflateException = new InflateException(sbB.toString());
                    inflateException.initCause(e10);
                    throw inflateException;
                }
            }
            if (this.f28552r >= 2) {
                if (menuItem instanceof j) {
                    j jVar = (j) menuItem;
                    jVar.f1644x = (jVar.f1644x & (-5)) | 4;
                } else if (menuItem instanceof MenuItemWrapperICS) {
                    MenuItemWrapperICS menuItemWrapperICS = (MenuItemWrapperICS) menuItem;
                    n0.b bVar = menuItemWrapperICS.f1514d;
                    try {
                        if (menuItemWrapperICS.f1515e == null) {
                            menuItemWrapperICS.f1515e = bVar.getClass().getDeclaredMethod("setExclusiveCheckable", Boolean.TYPE);
                        }
                        menuItemWrapperICS.f1515e.invoke(bVar, Boolean.TRUE);
                    } catch (Exception e11) {
                        Log.w("MenuItemWrapper", "Error while calling setExclusiveCheckable", e11);
                    }
                }
            }
            String str2 = this.f28557x;
            if (str2 != null) {
                menuItem.setActionView((View) a(str2, f.f28527e, fVar.f28529a));
                z10 = true;
            }
            int i11 = this.f28556w;
            if (i11 > 0) {
                if (z10) {
                    Log.w("SupportMenuInflater", "Ignoring attribute 'itemActionViewLayout'. Action view already specified.");
                } else {
                    menuItem.setActionView(i11);
                }
            }
            t0.b bVar2 = this.f28559z;
            if (bVar2 != null) {
                if (menuItem instanceof n0.b) {
                    ((n0.b) menuItem).a(bVar2);
                } else {
                    Log.w("MenuItemCompat", "setActionProvider: item does not implement SupportMenuItem; ignoring");
                }
            }
            CharSequence charSequence = this.A;
            boolean z11 = menuItem instanceof n0.b;
            if (z11) {
                ((n0.b) menuItem).setContentDescription(charSequence);
            } else if (Build.VERSION.SDK_INT >= 26) {
                m.b(menuItem, charSequence);
            }
            CharSequence charSequence2 = this.B;
            if (z11) {
                ((n0.b) menuItem).setTooltipText(charSequence2);
            } else if (Build.VERSION.SDK_INT >= 26) {
                m.f(menuItem, charSequence2);
            }
            char c10 = this.f28548n;
            int i12 = this.f28549o;
            if (z11) {
                ((n0.b) menuItem).setAlphabeticShortcut(c10, i12);
            } else if (Build.VERSION.SDK_INT >= 26) {
                m.a(menuItem, c10, i12);
            }
            char c11 = this.f28550p;
            int i13 = this.f28551q;
            if (z11) {
                ((n0.b) menuItem).setNumericShortcut(c11, i13);
            } else if (Build.VERSION.SDK_INT >= 26) {
                m.e(menuItem, c11, i13);
            }
            PorterDuff.Mode mode = this.D;
            if (mode != null) {
                if (z11) {
                    ((n0.b) menuItem).setIconTintMode(mode);
                } else if (Build.VERSION.SDK_INT >= 26) {
                    m.d(menuItem, mode);
                }
            }
            ColorStateList colorStateList = this.C;
            if (colorStateList != null) {
                if (z11) {
                    ((n0.b) menuItem).setIconTintList(colorStateList);
                } else if (Build.VERSION.SDK_INT >= 26) {
                    m.c(menuItem, colorStateList);
                }
            }
        }
    }

    static {
        Class<?>[] clsArr = {Context.class};
        f28527e = clsArr;
        f28528f = clsArr;
    }

    public f(Context context) {
        super(context);
        this.f28531c = context;
        Object[] objArr = {context};
        this.f28529a = objArr;
        this.f28530b = objArr;
    }

    public static Object a(Object obj) {
        return (!(obj instanceof Activity) && (obj instanceof ContextWrapper)) ? a(((ContextWrapper) obj).getBaseContext()) : obj;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0047  */
    public final void b(XmlPullParser xmlPullParser, AttributeSet attributeSet, Menu menu) throws XmlPullParserException, IOException {
        int i10;
        XmlPullParser xmlPullParser2;
        ColorStateList colorStateList;
        int resourceId;
        b bVar = new b(menu);
        int eventType = xmlPullParser.getEventType();
        do {
            i10 = 2;
            if (eventType == 2) {
                String name = xmlPullParser.getName();
                if (!name.equals("menu")) {
                    throw new RuntimeException("Expecting menu, got ".concat(name));
                }
                eventType = xmlPullParser.next();
                break;
            }
            eventType = xmlPullParser.next();
        } while (eventType != 1);
        boolean z10 = false;
        boolean z11 = false;
        String str = null;
        while (!z10) {
            if (eventType == 1) {
                throw new RuntimeException("Unexpected end of document");
            }
            if (eventType != i10) {
                if (eventType != 3) {
                    xmlPullParser2 = xmlPullParser;
                } else {
                    String name2 = xmlPullParser.getName();
                    if (z11 && name2.equals(str)) {
                        xmlPullParser2 = xmlPullParser;
                        z11 = false;
                        str = null;
                    } else {
                        if (name2.equals("group")) {
                            bVar.f28537b = 0;
                            bVar.f28538c = 0;
                            bVar.f28539d = 0;
                            bVar.f28540e = 0;
                            bVar.f28541f = true;
                            bVar.f28542g = true;
                        } else if (name2.equals("item")) {
                            if (!bVar.f28543h) {
                                t0.b bVar2 = bVar.f28559z;
                                if (bVar2 == null || !bVar2.a()) {
                                    bVar.f28543h = true;
                                    bVar.b(bVar.f28536a.add(bVar.f28537b, bVar.f28544i, bVar.j, bVar.f28545k));
                                } else {
                                    bVar.f28543h = true;
                                    bVar.b(bVar.f28536a.addSubMenu(bVar.f28537b, bVar.f28544i, bVar.j, bVar.f28545k).getItem());
                                }
                            }
                        } else if (name2.equals("menu")) {
                            xmlPullParser2 = xmlPullParser;
                            z10 = true;
                        }
                        xmlPullParser2 = xmlPullParser;
                    }
                }
            } else if (z11) {
                xmlPullParser2 = xmlPullParser;
            } else {
                String name3 = xmlPullParser.getName();
                boolean zEquals = name3.equals("group");
                Context context = this.f28531c;
                if (zEquals) {
                    TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.a.f24171p);
                    bVar.f28537b = typedArrayObtainStyledAttributes.getResourceId(1, 0);
                    bVar.f28538c = typedArrayObtainStyledAttributes.getInt(3, 0);
                    bVar.f28539d = typedArrayObtainStyledAttributes.getInt(4, 0);
                    bVar.f28540e = typedArrayObtainStyledAttributes.getInt(5, 0);
                    bVar.f28541f = typedArrayObtainStyledAttributes.getBoolean(2, true);
                    bVar.f28542g = typedArrayObtainStyledAttributes.getBoolean(0, true);
                    typedArrayObtainStyledAttributes.recycle();
                    xmlPullParser2 = xmlPullParser;
                } else if (name3.equals("item")) {
                    TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, i.a.f24172q);
                    bVar.f28544i = typedArrayObtainStyledAttributes2.getResourceId(2, 0);
                    bVar.j = (typedArrayObtainStyledAttributes2.getInt(5, bVar.f28538c) & (-65536)) | (typedArrayObtainStyledAttributes2.getInt(6, bVar.f28539d) & 65535);
                    bVar.f28545k = typedArrayObtainStyledAttributes2.getText(7);
                    bVar.f28546l = typedArrayObtainStyledAttributes2.getText(8);
                    bVar.f28547m = typedArrayObtainStyledAttributes2.getResourceId(0, 0);
                    String string = typedArrayObtainStyledAttributes2.getString(9);
                    bVar.f28548n = string == null ? (char) 0 : string.charAt(0);
                    bVar.f28549o = typedArrayObtainStyledAttributes2.getInt(16, 4096);
                    String string2 = typedArrayObtainStyledAttributes2.getString(10);
                    bVar.f28550p = string2 == null ? (char) 0 : string2.charAt(0);
                    bVar.f28551q = typedArrayObtainStyledAttributes2.getInt(20, 4096);
                    if (typedArrayObtainStyledAttributes2.hasValue(11)) {
                        bVar.f28552r = typedArrayObtainStyledAttributes2.getBoolean(11, false) ? 1 : 0;
                    } else {
                        bVar.f28552r = bVar.f28540e;
                    }
                    bVar.f28553s = typedArrayObtainStyledAttributes2.getBoolean(3, false);
                    bVar.f28554t = typedArrayObtainStyledAttributes2.getBoolean(4, bVar.f28541f);
                    bVar.u = typedArrayObtainStyledAttributes2.getBoolean(1, bVar.f28542g);
                    bVar.f28555v = typedArrayObtainStyledAttributes2.getInt(21, -1);
                    bVar.f28558y = typedArrayObtainStyledAttributes2.getString(12);
                    bVar.f28556w = typedArrayObtainStyledAttributes2.getResourceId(13, 0);
                    bVar.f28557x = typedArrayObtainStyledAttributes2.getString(15);
                    String string3 = typedArrayObtainStyledAttributes2.getString(14);
                    boolean z12 = string3 != null;
                    if (z12 && bVar.f28556w == 0 && bVar.f28557x == null) {
                        bVar.f28559z = (t0.b) bVar.a(string3, f28528f, this.f28530b);
                    } else {
                        if (z12) {
                            Log.w("SupportMenuInflater", "Ignoring attribute 'actionProviderClass'. Action view already specified.");
                        }
                        bVar.f28559z = null;
                    }
                    bVar.A = typedArrayObtainStyledAttributes2.getText(17);
                    bVar.B = typedArrayObtainStyledAttributes2.getText(22);
                    if (typedArrayObtainStyledAttributes2.hasValue(19)) {
                        bVar.D = b0.c(typedArrayObtainStyledAttributes2.getInt(19, -1), bVar.D);
                    } else {
                        bVar.D = null;
                    }
                    if (typedArrayObtainStyledAttributes2.hasValue(18)) {
                        if (!typedArrayObtainStyledAttributes2.hasValue(18) || (resourceId = typedArrayObtainStyledAttributes2.getResourceId(18, 0)) == 0 || (colorStateList = j0.a.c(resourceId, context)) == null) {
                            colorStateList = typedArrayObtainStyledAttributes2.getColorStateList(18);
                        }
                        bVar.C = colorStateList;
                    } else {
                        bVar.C = null;
                    }
                    typedArrayObtainStyledAttributes2.recycle();
                    bVar.f28543h = false;
                    xmlPullParser2 = xmlPullParser;
                } else if (name3.equals("menu")) {
                    bVar.f28543h = true;
                    SubMenu subMenuAddSubMenu = bVar.f28536a.addSubMenu(bVar.f28537b, bVar.f28544i, bVar.j, bVar.f28545k);
                    bVar.b(subMenuAddSubMenu.getItem());
                    xmlPullParser2 = xmlPullParser;
                    b(xmlPullParser2, attributeSet, subMenuAddSubMenu);
                } else {
                    xmlPullParser2 = xmlPullParser;
                    str = name3;
                    z11 = true;
                }
            }
            eventType = xmlPullParser2.next();
            i10 = 2;
        }
    }

    @Override // android.view.MenuInflater
    public final void inflate(int i10, Menu menu) {
        if (!(menu instanceof n0.a)) {
            super.inflate(i10, menu);
            return;
        }
        XmlResourceParser layout = null;
        boolean z10 = false;
        try {
            try {
                layout = this.f28531c.getResources().getLayout(i10);
                AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(layout);
                if (menu instanceof androidx.appcompat.view.menu.h) {
                    androidx.appcompat.view.menu.h hVar = (androidx.appcompat.view.menu.h) menu;
                    if (!hVar.f1612p) {
                        hVar.w();
                        z10 = true;
                    }
                }
                b(layout, attributeSetAsAttributeSet, menu);
                if (z10) {
                    ((androidx.appcompat.view.menu.h) menu).v();
                }
                layout.close();
            } catch (IOException e10) {
                throw new InflateException("Error inflating menu XML", e10);
            } catch (XmlPullParserException e11) {
                throw new InflateException("Error inflating menu XML", e11);
            }
        } catch (Throwable th2) {
            if (z10) {
                ((androidx.appcompat.view.menu.h) menu).v();
            }
            if (layout != null) {
                layout.close();
            }
            throw th2;
        }
    }
}
