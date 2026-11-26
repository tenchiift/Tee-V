package a4;

import ag.h0;
import ah.e2;
import ah.i0;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import cc.l;
import cc.n;
import cd.p;
import com.huawei.hms.framework.common.NetworkUtil;
import ea.d;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import l9.j;
import ng.h;
import og.i;
import og.k;
import vh.f1;
import vh.j1;
import x9.e;

/* JADX INFO: loaded from: classes.dex */
public class b implements a {
    public static void b(Context context) {
        z9.a.a(context).d(null);
        z9.a aVarA = z9.a.a(context);
        aVarA.getClass();
        try {
            SharedPreferences.Editor editorEdit = aVarA.f37391c.edit();
            editorEdit.clear();
            editorEdit.commit();
        } catch (Exception unused) {
            Log.e("HomeCountrySharedPreference", "clear error");
        }
    }

    /* JADX WARN: Code duplicated, block: B:49:0x0131 A[Catch: all -> 0x00ff, Exception -> 0x012d, TRY_LEAVE, TryCatch #10 {Exception -> 0x012d, all -> 0x00ff, blocks: (B:31:0x00c4, B:33:0x00ca, B:35:0x00d6, B:44:0x0105, B:46:0x011a, B:47:0x0129, B:49:0x0131), top: B:92:0x00c4 }] */
    /* JADX WARN: Code duplicated, block: B:76:0x0199  */
    /* JADX WARN: Code duplicated, block: B:86:0x0184 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:0x0142 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:97:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:? A[SYNTHETIC] */
    public static void c(d dVar, Context context, String str) throws Throwable {
        String strB;
        Exception exc;
        CharSequence charSequence;
        Cursor cursor = null;
        String string = null;
        cursor = null;
        try {
            ba.a aVar = new ba.a();
            Intent intent = new Intent("com.huawei.appmarket.appmarket.intent.action.AppDetail.withdetailId");
            aVar.f4577f = context.getApplicationContext();
            ba.a.EnumC0048a enumC0048a = ba.a.EnumC0048a.f4581a;
            aVar.f4578g = intent;
            aVar.f4579h = enumC0048a;
            e eVarA = x9.c.a(context);
            ArrayList arrayListB = eVarA.b();
            int size = arrayListB.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayListB.get(i10);
                i10++;
                aVar.a(eVarA.a(), (String) obj);
            }
            if (x9.d.a(context) == 2) {
                aVar.a("com.huawei.appmarketwear", "CE1EF7188F820973C191227D95D54311ED3A65EC83E37009E898A1C058BBC775");
            }
            strB = aVar.b();
        } catch (Throwable unused) {
            Log.e("ServiceVerifyKitUtils", "genVerifiedPackageName error");
            strB = null;
        }
        if (strB == null) {
            Log.w("MarketHomeCountryByProvider", "get verify market package name is null");
            b(context);
            exc = new Exception("get verify market package name is null");
        } else {
            Locale locale = Locale.ROOT;
            String strB2 = a0.a.b("content://", strB, ".commondata/item/1");
            Uri uri = Uri.parse(strB2);
            if (uri != null && !TextUtils.isEmpty(strB)) {
                ProviderInfo providerInfoResolveContentProvider = context.getPackageManager().resolveContentProvider(uri.getAuthority(), 0);
                if (providerInfoResolveContentProvider != null) {
                    ApplicationInfo applicationInfo = providerInfoResolveContentProvider.applicationInfo;
                    if (applicationInfo != null && TextUtils.equals(strB, applicationInfo.packageName)) {
                        Log.i("MarketHomeCountryByProvider", "valid provider uri = " + uri);
                        try {
                            Cursor cursorQuery = context.getContentResolver().query(Uri.parse(strB2), null, str, null, null);
                            if (cursorQuery != null) {
                                try {
                                    if (cursorQuery.moveToFirst()) {
                                        string = cursorQuery.getString(cursorQuery.getColumnIndex("homecountry"));
                                        if (string == null) {
                                            Log.w("MarketHomeCountryByProvider", "by provider get homeCountry is null");
                                            dVar.a(new Exception("get homeCountry by provider is null"));
                                            try {
                                                cursorQuery.close();
                                            } catch (Exception unused2) {
                                                Log.e("MarketHomeCountryByProvider", "close cursor exception");
                                                dVar.a(new Exception("close cursor exception"));
                                            }
                                            if (!TextUtils.isEmpty(string)) {
                                                return;
                                            }
                                        } else {
                                            z9.a.a(context).d(string);
                                            z9.a.a(context).c(string);
                                            if (cursorQuery.getColumnIndex("effectiveduration") == 1) {
                                                z9.a.a(context).b(cursorQuery.getLong(cursorQuery.getColumnIndex("effectiveduration")));
                                            }
                                            dVar.b(string);
                                        }
                                    } else {
                                        Log.e("MarketHomeCountryByProvider", "cursor = null");
                                        dVar.a(new Exception("cursor is null"));
                                    }
                                    if (cursorQuery != null) {
                                        try {
                                            cursorQuery.close();
                                        } catch (Exception unused3) {
                                            Log.e("MarketHomeCountryByProvider", "close cursor exception");
                                            dVar.a(new Exception("close cursor exception"));
                                        }
                                    }
                                    if (!TextUtils.isEmpty(string)) {
                                        return;
                                    }
                                } catch (Exception unused4) {
                                    cursor = cursorQuery;
                                    charSequence = null;
                                    try {
                                        Log.e("MarketHomeCountryByProvider", "query cursor exception");
                                        dVar.a(new Exception("query cursor exception"));
                                        if (cursor != null) {
                                            try {
                                                cursor.close();
                                            } catch (Exception unused5) {
                                                Log.e("MarketHomeCountryByProvider", "close cursor exception");
                                                dVar.a(new Exception("close cursor exception"));
                                            }
                                        }
                                        if (!TextUtils.isEmpty(charSequence)) {
                                            return;
                                        }
                                    } catch (Throwable th2) {
                                        th = th2;
                                        if (cursor != null) {
                                            try {
                                                cursor.close();
                                            } catch (Exception unused6) {
                                                Log.e("MarketHomeCountryByProvider", "close cursor exception");
                                                dVar.a(new Exception("close cursor exception"));
                                            }
                                        }
                                        if (TextUtils.isEmpty(charSequence)) {
                                            throw th;
                                        }
                                        b(context);
                                        throw th;
                                    }
                                } catch (Throwable th3) {
                                    th = th3;
                                    cursor = cursorQuery;
                                    charSequence = null;
                                    if (cursor != null) {
                                        cursor.close();
                                    }
                                    if (TextUtils.isEmpty(charSequence)) {
                                        throw th;
                                    }
                                    b(context);
                                    throw th;
                                }
                            } else {
                                Log.e("MarketHomeCountryByProvider", "cursor = null");
                                dVar.a(new Exception("cursor is null"));
                                if (cursorQuery != null) {
                                    cursorQuery.close();
                                }
                                if (!TextUtils.isEmpty(string)) {
                                    return;
                                }
                            }
                        } catch (Exception unused7) {
                            charSequence = null;
                        } catch (Throwable th4) {
                            th = th4;
                            charSequence = null;
                        }
                        b(context);
                        return;
                    }
                } else {
                    Log.w("MarketHomeCountryByProvider", "isProviderValid, invalid provider: " + uri);
                }
            }
            Log.w("MarketHomeCountryByProvider", "homeCountry uri is invalid");
            b(context);
            exc = new Exception("homeCountry uri is invalid");
        }
        dVar.a(exc);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final void d(cd.e eVar, Object obj, Object obj2, ic.c cVar) {
        p pVar;
        if (cVar instanceof p) {
            pVar = (p) cVar;
            int i10 = pVar.f5719c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                pVar.f5719c = i10 - Integer.MIN_VALUE;
            } else {
                pVar = new p(cVar);
            }
        } else {
            pVar = new p(cVar);
        }
        Object obj3 = pVar.f5718b;
        int i11 = pVar.f5719c;
        if (i11 == 0) {
            l.a(obj3);
            pVar.f5717a = obj2;
            pVar.f5719c = 1;
            if (eVar.emit(obj, pVar) == hc.a.f23978a) {
                return;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            obj2 = pVar.f5717a;
            l.a(obj3);
        }
        throw new dd.a(obj2);
    }

    public static final void e(h hVar) {
        List<String> listG;
        Integer num;
        if (hVar.f29070g != 0) {
            return;
        }
        e2.f761a.getClass();
        ng.e eVarH = i0.h(e2.f765e, hVar.f29064a);
        if (eVarH == null) {
            return;
        }
        fg.c cVar = hVar.f29073k;
        Integer numValueOf = null;
        if (cVar != null && (listG = cVar.g()) != null) {
            Iterator<T> it = listG.iterator();
            do {
                if (!it.hasNext()) {
                    num = null;
                    break;
                }
                String str = (String) it.next();
                n nVar = k.f30046a;
                ah.a.f(36872294236160L, xa.k.f36809a);
                num = (Integer) ((Map) k.f30046a.getValue()).get(str);
            } while (num == null);
            if (num != null) {
                hVar.f29070g = num.intValue();
                return;
            }
        }
        ng.c cVar2 = eVarH.f29048f;
        i iVar = cVar2 != null ? cVar2.f29017a : null;
        int i10 = iVar == null ? -1 : ah.d.f729a[iVar.ordinal()];
        if (i10 == 1) {
            numValueOf = 4;
        } else if (i10 == 2) {
            numValueOf = Integer.valueOf((hVar.f29071h == 0 && hVar.f29072i == 0 && hVar.j == null) ? 1 : 2);
        } else if (i10 == 3) {
            numValueOf = 5;
        } else if (i10 == 4) {
            if (hVar.f29071h != 0 || hVar.f29072i != 0 || hVar.j != null) {
                hVar.j = j1.b(hVar.u()) + " " + j1.f(hVar.u(), j1.f35898a);
            }
            numValueOf = 3;
        } else if (i10 == 5) {
            numValueOf = 7;
        }
        if (numValueOf != null) {
            hVar.f29070g = numValueOf.intValue();
        }
    }

    public static void f(Object obj, Object obj2) {
        if (obj == null) {
            throw new NullPointerException("null key in entry: null=" + obj2);
        }
        if (obj2 != null) {
            return;
        }
        throw new NullPointerException("null value in entry: " + obj + "=null");
    }

    public static void g(int i10, String str) {
        if (i10 >= 0) {
            return;
        }
        throw new IllegalArgumentException(str + " cannot be negative but was: " + i10);
    }

    public static h0 h(int i10) {
        if (i10 != 0 && i10 == 1) {
            return new l9.e();
        }
        return new j();
    }

    public static final int i(String str, String str2) {
        int iCharAt = 0;
        for (int i10 = 0; i10 < str.length(); i10++) {
            iCharAt += str.charAt(i10);
        }
        byte[] bArrDigest = MessageDigest.getInstance((String) f1.f35847b.getValue()).digest(a9.a.d(str2, str).getBytes(xc.a.f36811b));
        StringBuilder sb2 = new StringBuilder();
        sb2.append((CharSequence) "");
        int i11 = 0;
        for (byte b10 : bArrDigest) {
            i11++;
            if (i11 > 1) {
                sb2.append((CharSequence) "");
            }
            sb2.append((CharSequence) String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b10)}, 1)));
        }
        sb2.append((CharSequence) "");
        String string = sb2.toString();
        for (int i12 = 0; i12 < string.length(); i12++) {
            iCharAt += string.charAt(i12);
        }
        return iCharAt;
    }

    public static final String j(String str) {
        return xc.n.O(32, new BigInteger(1, MessageDigest.getInstance("MD5").digest(str.getBytes(xc.a.f36811b))).toString(16));
    }

    public static long k(long j) {
        short s10 = (short) (j & 65535);
        short s11 = (short) ((j >>> 16) & 65535);
        short s12 = (short) (s10 + s11);
        short s13 = (short) (s11 ^ s10);
        return ((((long) ((short) ((s13 >>> 22) | (s13 << 10)))) | (((long) ((short) (((short) ((s12 >>> 23) | (s12 << 9))) + s10))) << 16)) << 16) | ((long) ((short) (((short) (((short) ((s10 << 13) | (s10 >>> 19))) ^ s13)) ^ (s13 << 5))));
    }

    public static int l(double d10) {
        if (Double.isNaN(d10)) {
            throw new IllegalArgumentException("Cannot round NaN value.");
        }
        if (d10 > 2.147483647E9d) {
            return NetworkUtil.UNAVAILABLE;
        }
        if (d10 < -2.147483648E9d) {
            return Integer.MIN_VALUE;
        }
        return (int) Math.round(d10);
    }

    public static int m(float f10) {
        if (Float.isNaN(f10)) {
            throw new IllegalArgumentException("Cannot round NaN value.");
        }
        return Math.round(f10);
    }

    public static void n(ViewGroup viewGroup, float f10) {
        Drawable background = viewGroup.getBackground();
        if (background instanceof l9.h) {
            ((l9.h) background).n(f10);
        }
    }

    public static void o(View view, l9.h hVar) {
        b9.a aVar = hVar.f27530b.f27557c;
        if (aVar == null || !aVar.f4567a) {
            return;
        }
        float elevation = 0.0f;
        for (ViewParent parent = view.getParent(); parent instanceof View; parent = parent.getParent()) {
            elevation += ((View) parent).getElevation();
        }
        l9.h.c cVar = hVar.f27530b;
        if (cVar.f27566m != elevation) {
            cVar.f27566m = elevation;
            hVar.t();
        }
    }

    public static void p(ViewGroup viewGroup) {
        Drawable background = viewGroup.getBackground();
        if (background instanceof l9.h) {
            o(viewGroup, (l9.h) background);
        }
    }

    @Override // a4.a
    public long a() {
        return SystemClock.elapsedRealtime();
    }
}
