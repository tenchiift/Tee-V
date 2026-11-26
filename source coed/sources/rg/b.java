package rg;

import ag.g0;
import ag.h0;
import ag.k;
import ag.z;
import android.content.Context;
import android.net.Uri;
import android.util.Base64;
import com.google.android.exoplayer.MediaFormat;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.IOException;
import java.net.CookieHandler;
import java.net.URLDecoder;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Locale;
import kotlin.jvm.internal.l;
import og.a0;
import og.i0;
import og.m;
import pg.p;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class b {
    public static String a(MediaFormat mediaFormat) {
        int i10 = mediaFormat.f9387c;
        if (i10 == -1) {
            return null;
        }
        return String.format(Locale.US, "%.2fMbps", Arrays.copyOf(new Object[]{Float.valueOf(i10 / 1000000.0f)}, 1));
    }

    public static String b(MediaFormat mediaFormat) {
        String str = mediaFormat.f9404v;
        if (str == null || n.J(str) || "und".equals(str)) {
            return null;
        }
        return str;
    }

    public static String c(MediaFormat mediaFormat) {
        String str = mediaFormat.f9385a;
        if (str != null) {
            return a0.a.b(" (", str, ")");
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0071  */
    public static a.b d(Context context, String str, String str2, ng.e eVar, i0 i0Var, int i10) throws IOException {
        String strD;
        String strE;
        z<String, String> zVar;
        if ((i10 & 4) != 0) {
            str2 = aw.f3do;
        }
        if ((i10 & 128) != 0) {
            i0Var = null;
        }
        cc.n nVar = g0.f588c;
        if (str == null) {
            str = "";
        }
        Uri uri = Uri.parse(str);
        try {
            CookieHandler cookieHandler = CookieHandler.getDefault();
            cc.n nVar2 = p.f31064a;
            if (!l.a(cookieHandler, nVar2.getValue())) {
                CookieHandler.setDefault((CookieHandler) nVar2.getValue());
            }
        } catch (Exception unused) {
            cc.n nVar3 = g0.f588c;
        }
        m mVarA = a0.a(eVar);
        if (mVarA == null) {
            mVarA = null;
        }
        qg.c cVar = new qg.c(str2);
        if (l.a(str2, aw.f3do)) {
            cVar = null;
        }
        String strA = cVar != null ? cVar.f31815a : null;
        if (strA == null) {
            strA = ug.c.a(uri, mVarA, eVar, null);
        }
        HashMap map = new HashMap();
        cc.n nVar4 = k.f605a;
        if (mVarA == null) {
            strD = null;
        } else {
            a0.a aVar = mVarA.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            if (aVar == null || (zVar = aVar.f29897m) == null) {
                strD = null;
            } else {
                strD = zVar.d("http");
            }
        }
        map.putAll(k.j(strD));
        String strJ = mVarA != null ? mVarA.j(eVar) : null;
        if (strJ != null) {
            map.put("Referer", strJ);
        }
        cc.n nVar5 = p.f31064a;
        p.b(eVar, null, map);
        String strA2 = qg.e.a(mVarA, null, map, eVar, "ExoPlayerLib/1.5.16");
        String userInfo = uri.getUserInfo();
        if (userInfo != null && (strE = h0.E(userInfo)) != null) {
            String strDecode = URLDecoder.decode(strE, "UTF-8");
            Charset charset = xc.a.f36811b;
            map.put("Authorization", "Basic ".concat(new String(Base64.encode(strDecode.getBytes(charset), 0), charset)));
        }
        if (i0Var != null) {
            i0Var.f30007m = "unknown";
        }
        if (strA.equals("hls")) {
            if (i0Var != null) {
                i0Var.f30007m = "hls";
            }
            return new e(context, strA2, uri.toString());
        }
        if (strA.equals("ts")) {
            if (i0Var != null) {
                i0Var.f30007m = "ts";
            }
            return new d(context, uri, strA2);
        }
        if (strA.equals("mpd")) {
            return new c(context, strA2, uri.toString());
        }
        if (strA.equals("ss")) {
            return new f(context, strA2, uri.toString());
        }
        if (i0Var != null) {
            i0Var.f30007m = "ts";
        }
        return new d(context, uri, strA2);
    }
}
