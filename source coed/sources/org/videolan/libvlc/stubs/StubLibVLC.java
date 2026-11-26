package org.videolan.libvlc.stubs;

import android.content.Context;
import java.util.List;
import org.videolan.libvlc.interfaces.ILibVLC;

/* JADX INFO: loaded from: classes.dex */
public class StubLibVLC extends StubVLCObject implements ILibVLC {
    private final Context mContext;

    public StubLibVLC(Context context) {
        this(context, null);
    }

    public StubLibVLC(Context context, List<String> list) {
        this.mContext = context;
    }

    @Override // org.videolan.libvlc.interfaces.ILibVLC
    public Context getAppContext() {
        return this.mContext;
    }
}
