package fh;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final List<String> f22903a = Arrays.asList("youtu.be", "youtube.com");

    public static String a(String str) {
        if (str == null || !xc.n.y(str, "://", false)) {
            return null;
        }
        if (xc.l.w(str, "acestream", false)) {
            return "ace";
        }
        String strI0 = xc.n.i0(xc.n.d0(str, "://"), "/");
        List<String> list = f22903a;
        if ((list instanceof Collection) && list.isEmpty()) {
            return null;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (xc.l.q(strI0, (String) it.next(), false)) {
                return "ytb";
            }
        }
        return null;
    }

    public static void b(String str, String str2, Activity activity) {
        if (str2.equals("ytb")) {
            activity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
            return;
        }
        if (str2.equals("ace")) {
            Intent intent = new Intent("org.acestream.action.start_content");
            intent.setData(Uri.parse("acestream:?content_id=" + xc.n.d0(str, "://")));
            activity.startActivity(intent);
        }
    }
}
