package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class mm {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f16941a = "nonsense";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f16942b = "sha256";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16943c = "CreativeHttpProxy";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16944d = "http://%s:%s/%s?nonsense=%s&sha256=%s";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final ml f16945e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final mn f16946f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Context f16947g;

    public mm(Context context, ml mlVar, mn mnVar) {
        this.f16945e = mlVar;
        this.f16946f = mnVar;
        this.f16947g = context;
    }

    private String b(VideoInfo videoInfo) {
        mn mnVar = this.f16946f;
        if (mnVar == null || !mnVar.b()) {
            return videoInfo.g();
        }
        try {
            return c(videoInfo);
        } catch (Throwable unused) {
            lw.d(f16943c, "Url encode failed,use origin url");
            return videoInfo.g();
        }
    }

    private String c(VideoInfo videoInfo) throws UnsupportedEncodingException {
        String strEncode = URLEncoder.encode(videoInfo.g(), "UTF-8");
        String string = this.f16947g.getString(R.string.player_local_host);
        Locale locale = Locale.ENGLISH;
        int iA = this.f16946f.a();
        String strEncode2 = URLEncoder.encode(com.huawei.openalliance.ad.ppskit.utils.cq.b(8), "UTF-8");
        String strEncode3 = URLEncoder.encode(videoInfo.getSha256(), "UTF-8");
        StringBuilder sb2 = new StringBuilder(com.huawei.openalliance.ad.ppskit.constant.et.f14871a);
        sb2.append(string);
        sb2.append(":");
        sb2.append(iA);
        sb2.append("/");
        a0.f.d(sb2, strEncode, "?nonsense=", strEncode2, "&sha256=");
        sb2.append(strEncode3);
        return sb2.toString();
    }

    public String a(VideoInfo videoInfo) {
        String strA = this.f16945e.a(videoInfo.g());
        return !de.a(strA) ? strA : b(videoInfo);
    }
}
