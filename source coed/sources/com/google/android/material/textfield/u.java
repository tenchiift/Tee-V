package com.google.android.material.textfield;

import android.view.View;
import android.widget.AdapterView;
import androidx.appcompat.widget.f0;

/* JADX INFO: loaded from: classes.dex */
public final class u implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MaterialAutoCompleteTextView f12266a;

    public u(MaterialAutoCompleteTextView materialAutoCompleteTextView) {
        this.f12266a = materialAutoCompleteTextView;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView<?> adapterView, View view, int i10, long j) {
        Object item;
        MaterialAutoCompleteTextView materialAutoCompleteTextView = this.f12266a;
        f0 f0Var = materialAutoCompleteTextView.f12118e;
        if (i10 < 0) {
            item = !f0Var.f2058z.isShowing() ? null : f0Var.f2037c.getSelectedItem();
        } else {
            item = materialAutoCompleteTextView.getAdapter().getItem(i10);
        }
        materialAutoCompleteTextView.setText(materialAutoCompleteTextView.convertSelectionToString(item), false);
        AdapterView.OnItemClickListener onItemClickListener = materialAutoCompleteTextView.getOnItemClickListener();
        if (onItemClickListener != null) {
            if (view == null || i10 < 0) {
                view = !f0Var.f2058z.isShowing() ? null : f0Var.f2037c.getSelectedView();
                i10 = !f0Var.f2058z.isShowing() ? -1 : f0Var.f2037c.getSelectedItemPosition();
                j = !f0Var.f2058z.isShowing() ? Long.MIN_VALUE : f0Var.f2037c.getSelectedItemId();
            }
            onItemClickListener.onItemClick(f0Var.f2037c, view, i10, j);
        }
        f0Var.dismiss();
    }
}
