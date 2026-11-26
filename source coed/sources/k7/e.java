package k7;

import android.app.AlertDialog;
import android.app.Dialog;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TabHost;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.MediaTrack;
import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class e extends j1.a {

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f26344l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public ArrayList f26345m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public ArrayList f26346n0;
    public long[] o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public AlertDialog f26347p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public d f26348q0;

    @Deprecated
    public e() {
    }

    public static int R(ArrayList arrayList, long[] jArr, int i10) {
        if (jArr != null && arrayList != null) {
            for (int i11 = 0; i11 < arrayList.size(); i11++) {
                for (long j : jArr) {
                    if (j == ((MediaTrack) arrayList.get(i11)).f10484a) {
                        return i11;
                    }
                }
            }
        }
        return i10;
    }

    @Override // j1.a
    @RecentlyNonNull
    public final Dialog Q() {
        int iR = R(this.f26345m0, this.o0, 0);
        int iR2 = R(this.f26346n0, this.o0, -1);
        l0 l0Var = new l0(d(), this.f26345m0, iR);
        l0 l0Var2 = new l0(d(), this.f26346n0, iR2);
        AlertDialog.Builder builder = new AlertDialog.Builder(d());
        View viewInflate = d().getLayoutInflater().inflate(R.layout.cast_tracks_chooser_dialog_layout, (ViewGroup) null);
        ListView listView = (ListView) viewInflate.findViewById(R.id.text_list_view);
        ListView listView2 = (ListView) viewInflate.findViewById(R.id.audio_list_view);
        TabHost tabHost = (TabHost) viewInflate.findViewById(R.id.tab_host);
        tabHost.setup();
        if (l0Var.getCount() == 0) {
            listView.setVisibility(4);
        } else {
            listView.setAdapter((ListAdapter) l0Var);
            TabHost.TabSpec tabSpecNewTabSpec = tabHost.newTabSpec("textTab");
            tabSpecNewTabSpec.setContent(R.id.text_list_view);
            tabSpecNewTabSpec.setIndicator(d().getString(R.string.cast_tracks_chooser_dialog_subtitles));
            tabHost.addTab(tabSpecNewTabSpec);
        }
        if (l0Var2.getCount() <= 1) {
            listView2.setVisibility(4);
        } else {
            listView2.setAdapter((ListAdapter) l0Var2);
            TabHost.TabSpec tabSpecNewTabSpec2 = tabHost.newTabSpec("audioTab");
            tabSpecNewTabSpec2.setContent(R.id.audio_list_view);
            tabSpecNewTabSpec2.setIndicator(d().getString(R.string.cast_tracks_chooser_dialog_audio));
            tabHost.addTab(tabSpecNewTabSpec2);
        }
        builder.setView(viewInflate).setPositiveButton(d().getString(R.string.cast_tracks_chooser_dialog_ok), new j0(this, l0Var, l0Var2)).setNegativeButton(R.string.cast_tracks_chooser_dialog_cancel, new i0(this));
        AlertDialog alertDialog = this.f26347p0;
        if (alertDialog != null) {
            alertDialog.cancel();
            this.f26347p0 = null;
        }
        AlertDialog alertDialogCreate = builder.create();
        this.f26347p0 = alertDialogCreate;
        return alertDialogCreate;
    }

    @Override // j1.a, androidx.fragment.app.c
    public final void w(Bundle bundle) {
        super.w(bundle);
        this.f26344l0 = true;
        this.f26346n0 = new ArrayList();
        this.f26345m0 = new ArrayList();
        this.o0 = new long[0];
        j7.c cVarC = j7.b.c(j()).b().c();
        if (cVarC == null || !cVarC.c()) {
            this.f26344l0 = false;
            return;
        }
        d dVarI = cVarC.i();
        this.f26348q0 = dVarI;
        if (dVarI == null || !dVarI.j() || this.f26348q0.f() == null) {
            this.f26344l0 = false;
            return;
        }
        d dVar = this.f26348q0;
        MediaStatus mediaStatusG = dVar.g();
        if (mediaStatusG != null) {
            this.o0 = mediaStatusG.f10472k;
        }
        MediaInfo mediaInfoF = dVar.f();
        if (mediaInfoF == null) {
            this.f26344l0 = false;
            return;
        }
        List<MediaTrack> list = mediaInfoF.f10402f;
        if (list == null) {
            this.f26344l0 = false;
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (MediaTrack mediaTrack : list) {
            if (mediaTrack.f10485b == 2) {
                arrayList.add(mediaTrack);
            }
        }
        this.f26346n0 = arrayList;
        ArrayList arrayList2 = new ArrayList();
        for (MediaTrack mediaTrack2 : list) {
            if (mediaTrack2.f10485b == 1) {
                arrayList2.add(mediaTrack2);
            }
        }
        this.f26345m0 = arrayList2;
        if (arrayList2.isEmpty()) {
            return;
        }
        this.f26345m0.add(0, new MediaTrack(-1L, 1, "", null, d().getString(R.string.cast_tracks_chooser_dialog_none), null, 2, null, null));
    }

    @Override // j1.a, androidx.fragment.app.c
    public final void z() {
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            k1.b.a aVar = k1.b.f26141a;
            k1.b.b(new k1.d(this, "Attempting to get retain instance for fragment " + this));
            k1.b.a(this).getClass();
            if (this.C) {
                dialog.setDismissMessage(null);
            }
        }
        super.z();
    }
}
