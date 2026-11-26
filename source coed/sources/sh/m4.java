package sh;

import ah.k5;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.RecyclerView;
import com.applovin.impl.v8;
import java.util.Locale;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class m4 extends mh.a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ FragmentActivity f33035c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ TextView f33036d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ String f33037e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m4(FragmentActivity fragmentActivity, TextView textView, String str, og.t tVar) {
        super(R.layout.vod_screen_item_episode, tVar);
        this.f33035c = fragmentActivity;
        this.f33036d = textView;
        this.f33037e = str;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00dc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:26:0x00de  */
    @Override // mh.a
    public final void e(RecyclerView.d0 d0Var, Object obj) {
        oh.p1.b bVar = (oh.p1.b) d0Var;
        jh.j jVar = (jh.j) obj;
        String[] strArr = xa.k.f36809a;
        ah.a.f(136837658050560L, strArr);
        ah.a.f(136846247985152L, strArr);
        String strA = jVar.a("bdi");
        if (strA == null) {
            strA = jVar.f25967c.f22882p;
        }
        if (strA != null) {
            bVar.f30492c.setVisibility(0);
            ImageView imageView = bVar.f30492c;
            y2.d dVarA = y2.a.a(imageView.getContext());
            h3.g.a aVar = new h3.g.a(imageView.getContext());
            aVar.f23766c = strA;
            aVar.d(imageView);
            aVar.b(true);
            dVarA.a(aVar.a());
        } else {
            bVar.f30492c.setVisibility(8);
        }
        MaterialIconView materialIconView = bVar.f30491b;
        TextView textView = bVar.f30493d;
        View view = bVar.f30494e;
        materialIconView.setIcon(Integer.valueOf(jVar.f()));
        textView.setVisibility(0);
        int i10 = jVar.f25967c.f22877k;
        String strC = i10 > 0 ? v8.c(i10, ".") : null;
        String strE = ag.h0.E(jVar.f25967c.f22878l);
        int i11 = jVar.f25967c.f22879m;
        textView.setText(dc.s.h0(dc.k.v(new String[]{strC, strE, i11 > 0 ? androidx.appcompat.widget.q.d(i11, "[", "]") : null}), ah.a.f(136867722821632L, strArr), null, null, null, 62));
        Integer numE = k5.e(jVar, null, 2);
        view.setVisibility(numE != null ? 0 : 8);
        if (numE != null) {
            float fIntValue = numE.intValue();
            fg.c cVar = jVar.f25967c;
            if (fIntValue >= (Math.abs(cVar.f22875h - cVar.f22874g) / ((long) 1000)) * 0.8f) {
                view.setAlpha(0.8f);
            } else if (numE != null) {
                view.setAlpha(0.4f);
            }
        } else if (numE != null) {
            view.setAlpha(0.4f);
        }
        View view2 = bVar.itemView;
        FragmentActivity fragmentActivity = this.f33035c;
        view2.setOnClickListener(new oh.c4(fragmentActivity, jVar));
        bVar.itemView.setOnLongClickListener(new k4(fragmentActivity, jVar, 0));
        final View.OnFocusChangeListener onFocusChangeListener = bVar.itemView.getOnFocusChangeListener();
        View view3 = bVar.itemView;
        final TextView textView2 = this.f33036d;
        final String str = this.f33037e;
        view3.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: sh.l4
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view4, boolean z10) {
                String strValueOf;
                if (z10) {
                    String string = str;
                    if (string.length() > 0) {
                        StringBuilder sb2 = new StringBuilder();
                        char cCharAt = string.charAt(0);
                        boolean zIsLowerCase = Character.isLowerCase(cCharAt);
                        String[] strArr2 = xa.k.f36809a;
                        if (zIsLowerCase) {
                            Locale locale = Locale.getDefault();
                            ah.a.f(136876312756224L, strArr2);
                            strValueOf = a4.c.q(cCharAt, locale);
                        } else {
                            strValueOf = String.valueOf(cCharAt);
                        }
                        sb2.append((Object) strValueOf);
                        String strSubstring = string.substring(1);
                        ah.a.f(136945032232960L, strArr2);
                        sb2.append(strSubstring);
                        string = sb2.toString();
                    }
                    textView2.setText(string);
                }
                View.OnFocusChangeListener onFocusChangeListener2 = onFocusChangeListener;
                if (onFocusChangeListener2 != null) {
                    onFocusChangeListener2.onFocusChange(view4, z10);
                }
            }
        });
    }
}
