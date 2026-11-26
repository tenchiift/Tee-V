package w4;

import android.text.Html;
import android.text.TextUtils;
import android.util.Log;
import b5.m;
import c4.b0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.videolan.libvlc.media.MediaPlayer;
import u4.e;
import u4.f;

/* JADX INFO: loaded from: classes.dex */
public final class a implements f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f36098b = Pattern.compile("\\s*((?:(\\d+):)?(\\d+):(\\d+),(\\d+))\\s*-->\\s*((?:(\\d+):)?(\\d+):(\\d+),(\\d+))?\\s*");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final StringBuilder f36099a = new StringBuilder();

    public static long c(Matcher matcher, int i10) {
        return (Long.parseLong(matcher.group(i10 + 4)) + (Long.parseLong(matcher.group(i10 + 3)) * 1000) + (Long.parseLong(matcher.group(i10 + 2)) * 60000) + (Long.parseLong(matcher.group(i10 + 1)) * 3600000)) * 1000;
    }

    @Override // u4.f
    public final boolean a(String str) {
        return MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str);
    }

    @Override // u4.f
    public final e b(int i10, byte[] bArr) throws b0 {
        ArrayList arrayList = new ArrayList();
        long[] jArrCopyOf = new long[32];
        m mVar = new m(bArr, i10);
        mVar.w(0);
        int i11 = 0;
        while (true) {
            String strF = mVar.f();
            if (strF == null) {
                u4.b[] bVarArr = new u4.b[arrayList.size()];
                arrayList.toArray(bVarArr);
                return new b(bVarArr, Arrays.copyOf(jArrCopyOf, i11));
            }
            if (strF.length() != 0) {
                try {
                    Integer.parseInt(strF);
                    String strF2 = mVar.f();
                    Matcher matcher = f36098b.matcher(strF2);
                    if (matcher.matches()) {
                        boolean z10 = true;
                        long jC = c(matcher, 1);
                        if (i11 == jArrCopyOf.length) {
                            jArrCopyOf = Arrays.copyOf(jArrCopyOf, i11 * 2);
                        }
                        int i12 = i11 + 1;
                        jArrCopyOf[i11] = jC;
                        if (TextUtils.isEmpty(matcher.group(6))) {
                            i11 = i12;
                            z10 = false;
                        } else {
                            long jC2 = c(matcher, 6);
                            if (i12 == jArrCopyOf.length) {
                                jArrCopyOf = Arrays.copyOf(jArrCopyOf, i12 * 2);
                            }
                            i11 += 2;
                            jArrCopyOf[i12] = jC2;
                        }
                        StringBuilder sb2 = this.f36099a;
                        sb2.setLength(0);
                        while (true) {
                            String strF3 = mVar.f();
                            if (TextUtils.isEmpty(strF3)) {
                                break;
                            }
                            if (sb2.length() > 0) {
                                sb2.append("<br>");
                            }
                            sb2.append(strF3.trim());
                        }
                        arrayList.add(new u4.b(Html.fromHtml(sb2.toString())));
                        if (z10) {
                            arrayList.add(null);
                        }
                    } else {
                        Log.w("SubripParser", "Skipping invalid timing: " + strF2);
                    }
                } catch (NumberFormatException unused) {
                    Log.w("SubripParser", "Skipping invalid index: ".concat(strF));
                }
            }
        }
    }
}
