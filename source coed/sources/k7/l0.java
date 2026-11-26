package k7;

import android.content.Context;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.RadioButton;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.google.android.gms.cast.MediaTrack;
import java.util.ArrayList;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends ArrayAdapter implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f26373a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f26374b;

    public l0(FragmentActivity fragmentActivity, ArrayList arrayList, int i10) {
        super(fragmentActivity, R.layout.cast_tracks_chooser_dialog_row_layout, arrayList == null ? new ArrayList() : arrayList);
        this.f26373a = fragmentActivity;
        this.f26374b = i10;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x008b  */
    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public final View getView(int i10, View view, ViewGroup viewGroup) {
        k0 k0Var;
        Context context = this.f26373a;
        if (view == null) {
            LayoutInflater layoutInflater = (LayoutInflater) context.getSystemService("layout_inflater");
            t7.g.f(layoutInflater);
            view = layoutInflater.inflate(R.layout.cast_tracks_chooser_dialog_row_layout, viewGroup, false);
            k0Var = new k0((TextView) view.findViewById(R.id.text), (RadioButton) view.findViewById(R.id.radio));
            view.setTag(k0Var);
        } else {
            k0Var = (k0) view.getTag();
            t7.g.f(k0Var);
        }
        RadioButton radioButton = k0Var.f26371b;
        radioButton.setTag(Integer.valueOf(i10));
        radioButton.setChecked(this.f26374b == i10);
        view.setOnClickListener(this);
        MediaTrack mediaTrack = (MediaTrack) getItem(i10);
        t7.g.f(mediaTrack);
        String string = mediaTrack.f10488e;
        String str = mediaTrack.f10489f;
        Locale localeForLanguageTag = TextUtils.isEmpty(str) ? null : Locale.forLanguageTag(str);
        if (TextUtils.isEmpty(string)) {
            if (mediaTrack.f10490g == 2) {
                string = context.getString(R.string.cast_tracks_chooser_dialog_closed_captions);
            } else if (localeForLanguageTag != null) {
                string = localeForLanguageTag.getDisplayLanguage();
                if (TextUtils.isEmpty(string)) {
                    string = context.getString(R.string.cast_tracks_chooser_dialog_default_track_name, Integer.valueOf(i10 + 1));
                }
            } else {
                string = context.getString(R.string.cast_tracks_chooser_dialog_default_track_name, Integer.valueOf(i10 + 1));
            }
        }
        k0Var.f26370a.setText(string);
        return view;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        k0 k0Var = (k0) view.getTag();
        t7.g.f(k0Var);
        Object tag = k0Var.f26371b.getTag();
        t7.g.f(tag);
        this.f26374b = ((Integer) tag).intValue();
        notifyDataSetChanged();
    }
}
