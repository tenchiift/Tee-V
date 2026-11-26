package com.huawei.openalliance.ad.media;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fk;
import com.huawei.openalliance.ad.utils.al;
import com.huawei.openalliance.ad.utils.bf;
import java.util.Iterator;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes3.dex */
public class d implements IMultiMediaPlayingManager {
    private static final String Code = "d";
    private static final byte[] I = new byte[0];
    private static d V;
    private b B;
    private Context S;
    private final byte[] Z = new byte[0];
    private Queue<a> C = new ConcurrentLinkedQueue();
    private fk F = new fk() { // from class: com.huawei.openalliance.ad.media.d.1
        private void Code() {
            synchronized (d.this.Z) {
                try {
                    if (ex.Code()) {
                        ex.Code(d.Code, "checkAndPlayNext current player: %s", d.this.B);
                    }
                    if (d.this.B == null) {
                        d.this.V();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // com.huawei.hms.ads.fk
        public void Code(int i10, int i11) {
        }

        @Override // com.huawei.hms.ads.fk
        public void Code(b bVar, int i10) {
        }

        @Override // com.huawei.hms.ads.fk
        public void I(b bVar, int i10) {
            if (ex.Code()) {
                ex.Code(d.Code, "onMediaStop: %s", bVar);
            }
            Code();
        }

        @Override // com.huawei.hms.ads.fk
        public void V(b bVar, int i10) {
            if (ex.Code()) {
                ex.Code(d.Code, "onMediaPause: %s", bVar);
            }
            Code();
        }

        @Override // com.huawei.hms.ads.fk
        public void Z(b bVar, int i10) {
            if (ex.Code()) {
                ex.Code(d.Code, "onMediaCompletion: %s", bVar);
            }
            d.this.V();
        }
    };
    private fh D = new fh() { // from class: com.huawei.openalliance.ad.media.d.2
        @Override // com.huawei.hms.ads.fh
        public void Code(b bVar, int i10, int i11, int i12) {
            if (ex.Code()) {
                ex.Code(d.Code, "onError: %s", bVar);
            }
            synchronized (d.this.Z) {
                bVar.V(this);
            }
            d.this.V();
        }
    };

    public static class a {
        final String Code;
        final b V;

        public a(String str, b bVar) {
            this.Code = str;
            this.V = bVar;
        }

        public boolean equals(Object obj) {
            if (obj != null && (obj instanceof a)) {
                if (this == obj) {
                    return true;
                }
                a aVar = (a) obj;
                if (TextUtils.equals(this.Code, aVar.Code) && this.V == aVar.V) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            String str = this.Code;
            int iHashCode = str != null ? str.hashCode() : -1;
            b bVar = this.V;
            return iHashCode & super.hashCode() & (bVar != null ? bVar.hashCode() : -1);
        }

        public String toString() {
            return "Task [" + bf.Code(this.Code) + "]";
        }
    }

    private d(Context context) {
        this.S = context.getApplicationContext();
    }

    public static d Code(Context context) {
        d dVar;
        synchronized (I) {
            try {
                if (V == null) {
                    V = new d(context);
                }
                dVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return dVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V() {
        if (al.I(this.S)) {
            synchronized (this.Z) {
                try {
                    a aVarPoll = this.C.poll();
                    if (ex.Code()) {
                        ex.Code(Code, "playNextTask - task: %s currentPlayer: %s", aVarPoll, this.B);
                    }
                    if (aVarPoll != null) {
                        if (ex.Code()) {
                            ex.Code(Code, "playNextTask - play: %s", aVarPoll.V);
                        }
                        aVarPoll.V.Code(this.F);
                        aVarPoll.V.Code(this.D);
                        aVarPoll.V.Code(aVarPoll.Code);
                        this.B = aVarPoll.V;
                    } else {
                        this.B = null;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.media.IMultiMediaPlayingManager
    public void Code(b bVar) {
        if (bVar == null) {
            return;
        }
        synchronized (this.Z) {
            try {
                b bVar2 = this.B;
                if (bVar == bVar2) {
                    V(bVar2);
                    this.B = null;
                }
                Iterator<a> it = this.C.iterator();
                while (it.hasNext()) {
                    b bVar3 = it.next().V;
                    if (bVar3 == bVar) {
                        V(bVar3);
                        it.remove();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.media.IMultiMediaPlayingManager
    public void Code(String str, b bVar) {
        String str2;
        String str3;
        if (TextUtils.isEmpty(str) || bVar == null) {
            return;
        }
        synchronized (this.Z) {
            try {
                if (ex.Code()) {
                    ex.Code(Code, "autoPlay - url: %s player: %s", bf.Code(str), bVar);
                }
                b bVar2 = this.B;
                if (bVar == bVar2 || bVar2 == null) {
                    bVar.Code(this.F);
                    bVar.Code(this.D);
                    bVar.Code(str);
                    this.B = bVar;
                    str2 = Code;
                    str3 = "autoPlay - play directly";
                } else {
                    a aVar = new a(str, bVar);
                    this.C.remove(aVar);
                    this.C.add(aVar);
                    str2 = Code;
                    str3 = "autoPlay - add to queue";
                }
                ex.V(str2, str3);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.media.IMultiMediaPlayingManager
    public void I(String str, b bVar) {
        if (TextUtils.isEmpty(str) || bVar == null) {
            return;
        }
        synchronized (this.Z) {
            try {
                if (ex.Code()) {
                    ex.Code(Code, "stop - url: %s player: %s", bf.Code(str), bVar);
                }
                if (bVar == this.B) {
                    ex.V(Code, "stop current");
                    this.B = null;
                    bVar.V(str);
                } else {
                    ex.V(Code, "stop - remove from queue");
                    this.C.remove(new a(str, bVar));
                    V(bVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.media.IMultiMediaPlayingManager
    public void V(b bVar) {
        synchronized (this.Z) {
            if (bVar != null) {
                try {
                    bVar.V(this.F);
                    bVar.V(this.D);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.media.IMultiMediaPlayingManager
    public void V(String str, b bVar) {
        if (TextUtils.isEmpty(str) || bVar == null) {
            return;
        }
        synchronized (this.Z) {
            try {
                if (ex.Code()) {
                    ex.Code(Code, "manualPlay - url: %s player: %s", bf.Code(str), bVar);
                }
                b bVar2 = this.B;
                if (bVar2 != null && bVar != bVar2) {
                    bVar2.Code();
                    ex.V(Code, "manualPlay - stop other");
                }
                ex.V(Code, "manualPlay - play new");
                bVar.Code(this.F);
                bVar.Code(this.D);
                bVar.Code(str);
                this.B = bVar;
                this.C.remove(new a(str, bVar));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.media.IMultiMediaPlayingManager
    public void Z(String str, b bVar) {
        if (TextUtils.isEmpty(str) || bVar == null) {
            return;
        }
        synchronized (this.Z) {
            try {
                if (ex.Code()) {
                    ex.Code(Code, "pause - url: %s player: %s", bf.Code(str), bVar);
                }
                if (bVar == this.B) {
                    ex.V(Code, "pause current");
                    bVar.I(str);
                } else {
                    ex.V(Code, "pause - remove from queue");
                    this.C.remove(new a(str, bVar));
                    V(bVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
