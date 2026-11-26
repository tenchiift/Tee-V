package sg;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.util.TypedValue;
import cc.n;
import cg.z;
import com.google.android.exoplayer2.ui.SubtitleView;
import java.util.concurrent.CopyOnWriteArrayList;
import k0.h;
import kg.d3;
import kg.f3;
import kg.x2;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class a {
    public static void a(Activity activity, SubtitleView subtitleView) {
        subtitleView.setApplyEmbeddedStyles(false);
        subtitleView.setApplyEmbeddedFontSizes(false);
        float fD = (f3.f26603b0.d() / 100.0f) * 18.0f;
        Context context = subtitleView.getContext();
        float fApplyDimension = TypedValue.applyDimension(2, fD, (context == null ? Resources.getSystem() : context.getResources()).getDisplayMetrics());
        subtitleView.f10156c = 2;
        subtitleView.f10157d = fApplyDimension;
        subtitleView.a();
        CopyOnWriteArrayList<String> copyOnWriteArrayList = x2.f26973a;
        n nVar = d3.f26534e;
        d3.a.C0266a c0266aA = d3.a.a(f3.Y.c());
        int iC = x2.c(c0266aA != null ? c0266aA.f26544d : 16777215, 100);
        z zVar = f3.Z;
        d3.a.C0266a c0266aA2 = d3.a.a(zVar.c());
        int i10 = c0266aA2 != null ? c0266aA2.f26544d : 0;
        z zVar2 = f3.f26601a0;
        int iC2 = x2.c(i10, zVar2.d());
        d3.a.C0266a c0266aA3 = d3.a.a(zVar.c());
        subtitleView.setStyle(new com.google.android.exoplayer2.ui.a(iC, iC2, 0, 1, x2.c(c0266aA3 != null ? c0266aA3.f26544d : 0, (zVar2.d() + 100) / 2), h.b(R.font.clear, activity)));
    }
}
