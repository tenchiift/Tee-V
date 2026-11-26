package c4;

import android.os.Handler;
import android.os.Message;
import com.google.android.exoplayer.MediaFormat;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes.dex */
public final class k extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l f4809a;

    public k(l lVar) {
        this.f4809a = lVar;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        l lVar = this.f4809a;
        CopyOnWriteArraySet<j> copyOnWriteArraySet = lVar.f4812c;
        int i10 = message.what;
        if (i10 == 1) {
            Object obj = message.obj;
            MediaFormat[][] mediaFormatArr = lVar.f4813d;
            System.arraycopy(obj, 0, mediaFormatArr, 0, mediaFormatArr.length);
            lVar.f4816g = message.arg1;
            Iterator<j> it = copyOnWriteArraySet.iterator();
            while (it.hasNext()) {
                it.next().a();
            }
            return;
        }
        if (i10 == 2) {
            lVar.f4816g = message.arg1;
            Iterator<j> it2 = copyOnWriteArraySet.iterator();
            while (it2.hasNext()) {
                it2.next().a();
            }
            return;
        }
        if (i10 != 3) {
            if (i10 != 4) {
                return;
            }
            h hVar = (h) message.obj;
            Iterator<j> it3 = copyOnWriteArraySet.iterator();
            while (it3.hasNext()) {
                it3.next().k(hVar);
            }
            return;
        }
        int i11 = lVar.f4817h - 1;
        lVar.f4817h = i11;
        if (i11 == 0) {
            Iterator<j> it4 = copyOnWriteArraySet.iterator();
            while (it4.hasNext()) {
                it4.next().getClass();
            }
        }
    }
}
