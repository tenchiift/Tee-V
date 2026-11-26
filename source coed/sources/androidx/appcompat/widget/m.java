package androidx.appcompat.widget;

import android.app.Activity;
import android.content.ClipData;
import android.os.Build;
import android.text.Selection;
import android.text.Spannable;
import android.view.DragEvent;
import android.view.View;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class m {
    public static boolean a(DragEvent dragEvent, TextView textView, Activity activity) {
        t0.d.b aVar;
        activity.requestDragAndDropPermissions(dragEvent);
        int offsetForPosition = textView.getOffsetForPosition(dragEvent.getX(), dragEvent.getY());
        textView.beginBatchEdit();
        try {
            Selection.setSelection((Spannable) textView.getText(), offsetForPosition);
            ClipData clipData = dragEvent.getClipData();
            if (Build.VERSION.SDK_INT >= 31) {
                aVar = new t0.d.a(clipData, 3);
            } else {
                t0.d.c cVar = new t0.d.c();
                cVar.f33878a = clipData;
                cVar.f33879b = 3;
                aVar = cVar;
            }
            t0.i0.m(textView, aVar.build());
            return true;
        } finally {
            textView.endBatchEdit();
        }
    }

    public static boolean b(DragEvent dragEvent, View view, Activity activity) {
        t0.d.b aVar;
        activity.requestDragAndDropPermissions(dragEvent);
        ClipData clipData = dragEvent.getClipData();
        if (Build.VERSION.SDK_INT >= 31) {
            aVar = new t0.d.a(clipData, 3);
        } else {
            t0.d.c cVar = new t0.d.c();
            cVar.f33878a = clipData;
            cVar.f33879b = 3;
            aVar = cVar;
        }
        t0.i0.m(view, aVar.build());
        return true;
    }
}
