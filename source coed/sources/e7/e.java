package e7;

import ah.a2;
import android.annotation.TargetApi;
import android.content.Context;
import android.graphics.Point;
import android.media.MediaCodecInfo;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import android.util.Pair;
import android.view.Surface;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.y;
import c5.d0;
import c5.n1;
import c5.p0;
import cd.q0;
import com.applovin.impl.ga;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.video.ColorInfo;
import com.google.android.exoplayer2.video.DummySurface;
import com.unity3d.services.core.device.MimeTypes;
import com.unity3d.services.core.di.ServiceProvider;
import d7.j0;
import d7.s;
import j$.util.DesugarCollections;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.regex.Pattern;
import org.videolan.libvlc.MediaDiscoverer;

/* JADX INFO: loaded from: classes.dex */
public class e extends x5.f {

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public static final int[] f22374e1 = {1920, 1600, 1440, MediaDiscoverer.Event.Started, 960, 854, 640, 540, 480};

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public static boolean f22375f1;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public static boolean f22376g1;
    public final boolean A0;
    public a B0;
    public boolean C0;
    public boolean D0;
    public Surface E0;
    public DummySurface F0;
    public boolean G0;
    public int H0;
    public boolean I0;
    public boolean J0;
    public boolean K0;
    public long L0;
    public long M0;
    public long N0;
    public int O0;
    public int P0;
    public int Q0;
    public long R0;
    public long S0;
    public long T0;
    public int U0;
    public int V0;
    public int W0;
    public int X0;
    public float Y0;
    public q Z0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public boolean f22377a1;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public int f22378b1;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public b f22379c1;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public h f22380d1;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final Context f22381v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final i f22382w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final p f22383x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final long f22384y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public final int f22385z0;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22386a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22387b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22388c;

        public a(int i10, int i11, int i12) {
            this.f22386a = i10;
            this.f22387b = i11;
            this.f22388c = i12;
        }
    }

    public final class b implements Handler.Callback {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Handler f22389a;

        public b(x5.c cVar) {
            Handler handlerN = j0.n(this);
            this.f22389a = handlerN;
            cVar.e(this, handlerN);
        }

        @Override // android.os.Handler.Callback
        public final boolean handleMessage(Message message) {
            if (message.what != 0) {
                return false;
            }
            int i10 = message.arg1;
            int i11 = message.arg2;
            int i12 = j0.f21513a;
            long j = ((((long) i10) & 4294967295L) << 32) | (4294967295L & ((long) i11));
            e eVar = e.this;
            if (this == eVar.f22379c1) {
                if (j == Long.MAX_VALUE) {
                    eVar.o0 = true;
                } else {
                    try {
                        eVar.L(j);
                        eVar.U();
                        eVar.f36758q0.getClass();
                        eVar.T();
                        eVar.x(j);
                    } catch (c5.m e10) {
                        eVar.f36756p0 = e10;
                    }
                }
            }
            return true;
        }
    }

    public e(Context context, boolean z10, Handler handler, n1.b bVar) {
        super(z10, 2, 30.0f);
        this.f22384y0 = ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT;
        this.f22385z0 = 50;
        Context applicationContext = context.getApplicationContext();
        this.f22381v0 = applicationContext;
        this.f22382w0 = new i(applicationContext);
        this.f22383x0 = new p(handler, bVar);
        this.A0 = "NVIDIA".equals(j0.f21515c);
        this.M0 = -9223372036854775807L;
        this.V0 = -1;
        this.W0 = -1;
        this.Y0 = -1.0f;
        this.H0 = 1;
        this.f22378b1 = 0;
        this.Z0 = null;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:100:0x012e  */
    /* JADX WARN: Code duplicated, block: B:101:0x0132  */
    /* JADX WARN: Code duplicated, block: B:104:0x013c  */
    /* JADX WARN: Code duplicated, block: B:105:0x0140  */
    /* JADX WARN: Code duplicated, block: B:108:0x014a  */
    /* JADX WARN: Code duplicated, block: B:109:0x014e  */
    /* JADX WARN: Code duplicated, block: B:112:0x0158  */
    /* JADX WARN: Code duplicated, block: B:113:0x015c  */
    /* JADX WARN: Code duplicated, block: B:116:0x0166  */
    /* JADX WARN: Code duplicated, block: B:117:0x016a  */
    /* JADX WARN: Code duplicated, block: B:120:0x0174  */
    /* JADX WARN: Code duplicated, block: B:121:0x0178  */
    /* JADX WARN: Code duplicated, block: B:124:0x0182  */
    /* JADX WARN: Code duplicated, block: B:125:0x0186  */
    /* JADX WARN: Code duplicated, block: B:128:0x0190  */
    /* JADX WARN: Code duplicated, block: B:129:0x0194  */
    /* JADX WARN: Code duplicated, block: B:132:0x019e  */
    /* JADX WARN: Code duplicated, block: B:133:0x01a2  */
    /* JADX WARN: Code duplicated, block: B:136:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:137:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:140:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:141:0x01be  */
    /* JADX WARN: Code duplicated, block: B:144:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:145:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:148:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:149:0x01da  */
    /* JADX WARN: Code duplicated, block: B:14:0x002a  */
    /* JADX WARN: Code duplicated, block: B:152:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:153:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:156:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:157:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:160:0x0200  */
    /* JADX WARN: Code duplicated, block: B:161:0x0204  */
    /* JADX WARN: Code duplicated, block: B:164:0x020e  */
    /* JADX WARN: Code duplicated, block: B:165:0x0212  */
    /* JADX WARN: Code duplicated, block: B:168:0x021c  */
    /* JADX WARN: Code duplicated, block: B:169:0x0220  */
    /* JADX WARN: Code duplicated, block: B:172:0x022a  */
    /* JADX WARN: Code duplicated, block: B:173:0x022e  */
    /* JADX WARN: Code duplicated, block: B:176:0x0238  */
    /* JADX WARN: Code duplicated, block: B:177:0x023c  */
    /* JADX WARN: Code duplicated, block: B:180:0x0246  */
    /* JADX WARN: Code duplicated, block: B:181:0x024a  */
    /* JADX WARN: Code duplicated, block: B:184:0x0254  */
    /* JADX WARN: Code duplicated, block: B:185:0x0258  */
    /* JADX WARN: Code duplicated, block: B:188:0x0262  */
    /* JADX WARN: Code duplicated, block: B:189:0x0266  */
    /* JADX WARN: Code duplicated, block: B:192:0x0270  */
    /* JADX WARN: Code duplicated, block: B:193:0x0274  */
    /* JADX WARN: Code duplicated, block: B:196:0x027e  */
    /* JADX WARN: Code duplicated, block: B:197:0x0282  */
    /* JADX WARN: Code duplicated, block: B:200:0x028c  */
    /* JADX WARN: Code duplicated, block: B:201:0x0290  */
    /* JADX WARN: Code duplicated, block: B:204:0x029a  */
    /* JADX WARN: Code duplicated, block: B:205:0x029e  */
    /* JADX WARN: Code duplicated, block: B:208:0x02a8  */
    /* JADX WARN: Code duplicated, block: B:209:0x02ac  */
    /* JADX WARN: Code duplicated, block: B:212:0x02b6  */
    /* JADX WARN: Code duplicated, block: B:213:0x02ba  */
    /* JADX WARN: Code duplicated, block: B:216:0x02c4  */
    /* JADX WARN: Code duplicated, block: B:217:0x02c8  */
    /* JADX WARN: Code duplicated, block: B:220:0x02d2  */
    /* JADX WARN: Code duplicated, block: B:221:0x02d6  */
    /* JADX WARN: Code duplicated, block: B:224:0x02e0  */
    /* JADX WARN: Code duplicated, block: B:225:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:228:0x02ee  */
    /* JADX WARN: Code duplicated, block: B:229:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:232:0x02fc  */
    /* JADX WARN: Code duplicated, block: B:233:0x0300  */
    /* JADX WARN: Code duplicated, block: B:236:0x030a  */
    /* JADX WARN: Code duplicated, block: B:237:0x030e  */
    /* JADX WARN: Code duplicated, block: B:240:0x0318  */
    /* JADX WARN: Code duplicated, block: B:241:0x031c  */
    /* JADX WARN: Code duplicated, block: B:244:0x0326  */
    /* JADX WARN: Code duplicated, block: B:245:0x032a  */
    /* JADX WARN: Code duplicated, block: B:248:0x0334  */
    /* JADX WARN: Code duplicated, block: B:249:0x0338  */
    /* JADX WARN: Code duplicated, block: B:252:0x0342  */
    /* JADX WARN: Code duplicated, block: B:253:0x0346  */
    /* JADX WARN: Code duplicated, block: B:256:0x0350  */
    /* JADX WARN: Code duplicated, block: B:257:0x0354  */
    /* JADX WARN: Code duplicated, block: B:260:0x035e  */
    /* JADX WARN: Code duplicated, block: B:261:0x0362  */
    /* JADX WARN: Code duplicated, block: B:264:0x036c  */
    /* JADX WARN: Code duplicated, block: B:265:0x0370  */
    /* JADX WARN: Code duplicated, block: B:268:0x037a  */
    /* JADX WARN: Code duplicated, block: B:269:0x037e  */
    /* JADX WARN: Code duplicated, block: B:272:0x0388  */
    /* JADX WARN: Code duplicated, block: B:273:0x038c  */
    /* JADX WARN: Code duplicated, block: B:276:0x0396  */
    /* JADX WARN: Code duplicated, block: B:277:0x039a  */
    /* JADX WARN: Code duplicated, block: B:280:0x03a4  */
    /* JADX WARN: Code duplicated, block: B:281:0x03a8  */
    /* JADX WARN: Code duplicated, block: B:284:0x03b2  */
    /* JADX WARN: Code duplicated, block: B:285:0x03b6  */
    /* JADX WARN: Code duplicated, block: B:288:0x03c0  */
    /* JADX WARN: Code duplicated, block: B:289:0x03c4  */
    /* JADX WARN: Code duplicated, block: B:292:0x03ce  */
    /* JADX WARN: Code duplicated, block: B:293:0x03d2  */
    /* JADX WARN: Code duplicated, block: B:296:0x03dc  */
    /* JADX WARN: Code duplicated, block: B:297:0x03e0  */
    /* JADX WARN: Code duplicated, block: B:300:0x03ea  */
    /* JADX WARN: Code duplicated, block: B:301:0x03ee  */
    /* JADX WARN: Code duplicated, block: B:304:0x03f8  */
    /* JADX WARN: Code duplicated, block: B:305:0x03fc  */
    /* JADX WARN: Code duplicated, block: B:308:0x0406  */
    /* JADX WARN: Code duplicated, block: B:309:0x040a  */
    /* JADX WARN: Code duplicated, block: B:312:0x0414  */
    /* JADX WARN: Code duplicated, block: B:313:0x0418  */
    /* JADX WARN: Code duplicated, block: B:316:0x0422  */
    /* JADX WARN: Code duplicated, block: B:317:0x0426  */
    /* JADX WARN: Code duplicated, block: B:320:0x0430  */
    /* JADX WARN: Code duplicated, block: B:321:0x0434  */
    /* JADX WARN: Code duplicated, block: B:324:0x043e  */
    /* JADX WARN: Code duplicated, block: B:325:0x0442  */
    /* JADX WARN: Code duplicated, block: B:328:0x044c  */
    /* JADX WARN: Code duplicated, block: B:329:0x0450  */
    /* JADX WARN: Code duplicated, block: B:332:0x045a  */
    /* JADX WARN: Code duplicated, block: B:333:0x045e  */
    /* JADX WARN: Code duplicated, block: B:336:0x0468  */
    /* JADX WARN: Code duplicated, block: B:337:0x046c  */
    /* JADX WARN: Code duplicated, block: B:340:0x0476  */
    /* JADX WARN: Code duplicated, block: B:341:0x047a  */
    /* JADX WARN: Code duplicated, block: B:344:0x0484  */
    /* JADX WARN: Code duplicated, block: B:345:0x0488  */
    /* JADX WARN: Code duplicated, block: B:348:0x0492  */
    /* JADX WARN: Code duplicated, block: B:349:0x0496  */
    /* JADX WARN: Code duplicated, block: B:352:0x04a0  */
    /* JADX WARN: Code duplicated, block: B:353:0x04a4  */
    /* JADX WARN: Code duplicated, block: B:356:0x04ae  */
    /* JADX WARN: Code duplicated, block: B:357:0x04b2  */
    /* JADX WARN: Code duplicated, block: B:360:0x04bc  */
    /* JADX WARN: Code duplicated, block: B:361:0x04c0  */
    /* JADX WARN: Code duplicated, block: B:364:0x04ca  */
    /* JADX WARN: Code duplicated, block: B:365:0x04ce  */
    /* JADX WARN: Code duplicated, block: B:368:0x04d8  */
    /* JADX WARN: Code duplicated, block: B:369:0x04dc  */
    /* JADX WARN: Code duplicated, block: B:372:0x04e6  */
    /* JADX WARN: Code duplicated, block: B:373:0x04ea  */
    /* JADX WARN: Code duplicated, block: B:376:0x04f4  */
    /* JADX WARN: Code duplicated, block: B:377:0x04f8  */
    /* JADX WARN: Code duplicated, block: B:380:0x0502  */
    /* JADX WARN: Code duplicated, block: B:381:0x0506  */
    /* JADX WARN: Code duplicated, block: B:384:0x0510  */
    /* JADX WARN: Code duplicated, block: B:385:0x0514  */
    /* JADX WARN: Code duplicated, block: B:388:0x051e  */
    /* JADX WARN: Code duplicated, block: B:389:0x0522  */
    /* JADX WARN: Code duplicated, block: B:392:0x052c  */
    /* JADX WARN: Code duplicated, block: B:393:0x0530  */
    /* JADX WARN: Code duplicated, block: B:396:0x053a  */
    /* JADX WARN: Code duplicated, block: B:397:0x053e  */
    /* JADX WARN: Code duplicated, block: B:400:0x0548  */
    /* JADX WARN: Code duplicated, block: B:401:0x054c  */
    /* JADX WARN: Code duplicated, block: B:404:0x0556  */
    /* JADX WARN: Code duplicated, block: B:405:0x055a  */
    /* JADX WARN: Code duplicated, block: B:408:0x0564  */
    /* JADX WARN: Code duplicated, block: B:409:0x0568  */
    /* JADX WARN: Code duplicated, block: B:412:0x0572  */
    /* JADX WARN: Code duplicated, block: B:413:0x0576  */
    /* JADX WARN: Code duplicated, block: B:416:0x0580  */
    /* JADX WARN: Code duplicated, block: B:417:0x0584  */
    /* JADX WARN: Code duplicated, block: B:420:0x058e  */
    /* JADX WARN: Code duplicated, block: B:421:0x0592  */
    /* JADX WARN: Code duplicated, block: B:424:0x059c  */
    /* JADX WARN: Code duplicated, block: B:425:0x05a0  */
    /* JADX WARN: Code duplicated, block: B:428:0x05aa  */
    /* JADX WARN: Code duplicated, block: B:429:0x05ae  */
    /* JADX WARN: Code duplicated, block: B:432:0x05b8  */
    /* JADX WARN: Code duplicated, block: B:433:0x05bc  */
    /* JADX WARN: Code duplicated, block: B:436:0x05c6  */
    /* JADX WARN: Code duplicated, block: B:437:0x05ca  */
    /* JADX WARN: Code duplicated, block: B:440:0x05d4  */
    /* JADX WARN: Code duplicated, block: B:441:0x05d8  */
    /* JADX WARN: Code duplicated, block: B:444:0x05e2  */
    /* JADX WARN: Code duplicated, block: B:445:0x05e6  */
    /* JADX WARN: Code duplicated, block: B:448:0x05f0  */
    /* JADX WARN: Code duplicated, block: B:449:0x05f4  */
    /* JADX WARN: Code duplicated, block: B:452:0x05fe  */
    /* JADX WARN: Code duplicated, block: B:453:0x0602  */
    /* JADX WARN: Code duplicated, block: B:456:0x060c  */
    /* JADX WARN: Code duplicated, block: B:457:0x0610  */
    /* JADX WARN: Code duplicated, block: B:45:0x007c A[FALL_THROUGH] */
    /* JADX WARN: Code duplicated, block: B:460:0x061a  */
    /* JADX WARN: Code duplicated, block: B:461:0x061e  */
    /* JADX WARN: Code duplicated, block: B:464:0x0628  */
    /* JADX WARN: Code duplicated, block: B:465:0x062c  */
    /* JADX WARN: Code duplicated, block: B:468:0x0636  */
    /* JADX WARN: Code duplicated, block: B:469:0x063a  */
    /* JADX WARN: Code duplicated, block: B:46:0x007f  */
    /* JADX WARN: Code duplicated, block: B:472:0x0644  */
    /* JADX WARN: Code duplicated, block: B:473:0x0648  */
    /* JADX WARN: Code duplicated, block: B:476:0x0652  */
    /* JADX WARN: Code duplicated, block: B:477:0x0656  */
    /* JADX WARN: Code duplicated, block: B:480:0x0660  */
    /* JADX WARN: Code duplicated, block: B:481:0x0664  */
    /* JADX WARN: Code duplicated, block: B:484:0x066e  */
    /* JADX WARN: Code duplicated, block: B:485:0x0672  */
    /* JADX WARN: Code duplicated, block: B:488:0x067c  */
    /* JADX WARN: Code duplicated, block: B:489:0x0680  */
    /* JADX WARN: Code duplicated, block: B:492:0x068a  */
    /* JADX WARN: Code duplicated, block: B:493:0x068e  */
    /* JADX WARN: Code duplicated, block: B:496:0x0698  */
    /* JADX WARN: Code duplicated, block: B:497:0x069c  */
    /* JADX WARN: Code duplicated, block: B:500:0x06a6  */
    /* JADX WARN: Code duplicated, block: B:501:0x06aa  */
    /* JADX WARN: Code duplicated, block: B:504:0x06b4  */
    /* JADX WARN: Code duplicated, block: B:505:0x06b8  */
    /* JADX WARN: Code duplicated, block: B:508:0x06c2  */
    /* JADX WARN: Code duplicated, block: B:509:0x06c6  */
    /* JADX WARN: Code duplicated, block: B:512:0x06d0  */
    /* JADX WARN: Code duplicated, block: B:513:0x06d4  */
    /* JADX WARN: Code duplicated, block: B:516:0x06de  */
    /* JADX WARN: Code duplicated, block: B:517:0x06e2  */
    /* JADX WARN: Code duplicated, block: B:51:0x008e  */
    /* JADX WARN: Code duplicated, block: B:520:0x06ec  */
    /* JADX WARN: Code duplicated, block: B:521:0x06f0  */
    /* JADX WARN: Code duplicated, block: B:524:0x06fa  */
    /* JADX WARN: Code duplicated, block: B:525:0x06fe  */
    /* JADX WARN: Code duplicated, block: B:528:0x0708  */
    /* JADX WARN: Code duplicated, block: B:529:0x070c  */
    /* JADX WARN: Code duplicated, block: B:532:0x0716  */
    /* JADX WARN: Code duplicated, block: B:533:0x071a  */
    /* JADX WARN: Code duplicated, block: B:536:0x0724  */
    /* JADX WARN: Code duplicated, block: B:537:0x0728  */
    /* JADX WARN: Code duplicated, block: B:53:0x0092 A[Catch: all -> 0x0879, TRY_LEAVE, TryCatch #0 {all -> 0x0879, blocks: (B:7:0x000d, B:9:0x0011, B:11:0x001e, B:641:0x0874, B:48:0x0083, B:53:0x0092, B:617:0x082f, B:644:0x087b), top: B:649:0x000d }] */
    /* JADX WARN: Code duplicated, block: B:540:0x0732  */
    /* JADX WARN: Code duplicated, block: B:541:0x0736  */
    /* JADX WARN: Code duplicated, block: B:544:0x0740  */
    /* JADX WARN: Code duplicated, block: B:545:0x0744  */
    /* JADX WARN: Code duplicated, block: B:548:0x074e  */
    /* JADX WARN: Code duplicated, block: B:549:0x0752  */
    /* JADX WARN: Code duplicated, block: B:552:0x075c  */
    /* JADX WARN: Code duplicated, block: B:553:0x0760  */
    /* JADX WARN: Code duplicated, block: B:556:0x076a  */
    /* JADX WARN: Code duplicated, block: B:557:0x076e  */
    /* JADX WARN: Code duplicated, block: B:560:0x0778  */
    /* JADX WARN: Code duplicated, block: B:561:0x077c  */
    /* JADX WARN: Code duplicated, block: B:564:0x0786  */
    /* JADX WARN: Code duplicated, block: B:565:0x078a  */
    /* JADX WARN: Code duplicated, block: B:568:0x0794  */
    /* JADX WARN: Code duplicated, block: B:569:0x0798  */
    /* JADX WARN: Code duplicated, block: B:56:0x009e  */
    /* JADX WARN: Code duplicated, block: B:572:0x07a2  */
    /* JADX WARN: Code duplicated, block: B:573:0x07a6  */
    /* JADX WARN: Code duplicated, block: B:576:0x07b0  */
    /* JADX WARN: Code duplicated, block: B:577:0x07b4  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:580:0x07be  */
    /* JADX WARN: Code duplicated, block: B:581:0x07c2  */
    /* JADX WARN: Code duplicated, block: B:584:0x07cc  */
    /* JADX WARN: Code duplicated, block: B:585:0x07cf  */
    /* JADX WARN: Code duplicated, block: B:588:0x07d9  */
    /* JADX WARN: Code duplicated, block: B:589:0x07db  */
    /* JADX WARN: Code duplicated, block: B:592:0x07e5  */
    /* JADX WARN: Code duplicated, block: B:595:0x07ef  */
    /* JADX WARN: Code duplicated, block: B:596:0x07f1  */
    /* JADX WARN: Code duplicated, block: B:599:0x07fb  */
    /* JADX WARN: Code duplicated, block: B:600:0x07fd  */
    /* JADX WARN: Code duplicated, block: B:603:0x0807  */
    /* JADX WARN: Code duplicated, block: B:604:0x0809  */
    /* JADX WARN: Code duplicated, block: B:607:0x0813  */
    /* JADX WARN: Code duplicated, block: B:608:0x0815  */
    /* JADX WARN: Code duplicated, block: B:60:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:611:0x081f  */
    /* JADX WARN: Code duplicated, block: B:612:0x0821  */
    /* JADX WARN: Code duplicated, block: B:615:0x082b  */
    /* JADX WARN: Code duplicated, block: B:617:0x082f A[Catch: all -> 0x0879, TRY_ENTER, TRY_LEAVE, TryCatch #0 {all -> 0x0879, blocks: (B:7:0x000d, B:9:0x0011, B:11:0x001e, B:641:0x0874, B:48:0x0083, B:53:0x0092, B:617:0x082f, B:644:0x087b), top: B:649:0x000d }] */
    /* JADX WARN: Code duplicated, block: B:61:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:620:0x083b  */
    /* JADX WARN: Code duplicated, block: B:621:0x083d  */
    /* JADX WARN: Code duplicated, block: B:624:0x0846  */
    /* JADX WARN: Code duplicated, block: B:627:0x084f  */
    /* JADX WARN: Code duplicated, block: B:628:0x0851  */
    /* JADX WARN: Code duplicated, block: B:631:0x085a  */
    /* JADX WARN: Code duplicated, block: B:632:0x085c  */
    /* JADX WARN: Code duplicated, block: B:635:0x0865  */
    /* JADX WARN: Code duplicated, block: B:636:0x0867  */
    /* JADX WARN: Code duplicated, block: B:639:0x0870  */
    /* JADX WARN: Code duplicated, block: B:64:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:65:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:68:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:69:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:72:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:73:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:76:0x00de  */
    /* JADX WARN: Code duplicated, block: B:77:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:80:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:81:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:84:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:85:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:88:0x0105  */
    /* JADX WARN: Code duplicated, block: B:89:0x0109  */
    /* JADX WARN: Code duplicated, block: B:92:0x0112  */
    /* JADX WARN: Code duplicated, block: B:93:0x0116  */
    /* JADX WARN: Code duplicated, block: B:96:0x0120  */
    /* JADX WARN: Code duplicated, block: B:97:0x0124  */
    /*  JADX ERROR: UnsupportedOperationException in pass: RegionMakerVisitor
        java.lang.UnsupportedOperationException
        	at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1091)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker$1.leaveRegion(SwitchRegionMaker.java:419)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:31)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaksForCase(SwitchRegionMaker.java:399)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaks(SwitchRegionMaker.java:89)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.leaveRegion(PostProcessRegions.java:31)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.process(PostProcessRegions.java:21)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:31)
        */
    public static boolean N(java.lang.String r13) {
        /*
            Method dump skipped, instruction units count: 3108
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: e7.e.N(java.lang.String):boolean");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:18:0x0040  */
    public static int O(x5.e eVar, Format format) {
        int iG;
        int iIntValue;
        int i10 = format.f9430q;
        int i11 = format.f9431r;
        if (i10 == -1 || i11 == -1) {
            return -1;
        }
        String str = format.f9425l;
        if ("video/dolby-vision".equals(str)) {
            Pair<Integer, Integer> pairC = x5.i.c(format);
            str = (pairC == null || !((iIntValue = ((Integer) pairC.first).intValue()) == 512 || iIntValue == 1 || iIntValue == 2)) ? MimeTypes.VIDEO_H265 : MimeTypes.VIDEO_H264;
        }
        str.getClass();
        int i12 = 4;
        switch (str) {
            case "video/3gpp":
            case "video/mp4v-es":
            case "video/x-vnd.on2.vp8":
                iG = i10 * i11;
                i12 = 2;
                return (iG * 3) / (i12 * 2);
            case "video/hevc":
            case "video/x-vnd.on2.vp9":
                iG = i10 * i11;
                return (iG * 3) / (i12 * 2);
            case "video/avc":
                String str2 = j0.f21516d;
                if ("BRAVIA 4K 2015".equals(str2) || ("Amazon".equals(j0.f21515c) && ("KFSOWI".equals(str2) || ("AFTS".equals(str2) && eVar.f36724f)))) {
                    return -1;
                }
                iG = j0.g(i11, 16) * j0.g(i10, 16) * 256;
                i12 = 2;
                return (iG * 3) / (i12 * 2);
            default:
                return -1;
        }
    }

    public static List<x5.e> Q(x5.g gVar, Format format, boolean z10, boolean z11) throws x5.i.b {
        Pair<Integer, Integer> pairC;
        String str = format.f9425l;
        if (str == null) {
            return Collections.EMPTY_LIST;
        }
        List<x5.e> listA = gVar.a(str, z10, z11);
        Pattern pattern = x5.i.f36776a;
        ArrayList arrayList = new ArrayList(listA);
        Collections.sort(arrayList, new x5.h(new com.applovin.impl.sdk.nativeAd.d(format)));
        if ("video/dolby-vision".equals(str) && (pairC = x5.i.c(format)) != null) {
            int iIntValue = ((Integer) pairC.first).intValue();
            if (iIntValue == 16 || iIntValue == 256) {
                arrayList.addAll(gVar.a(MimeTypes.VIDEO_H265, z10, z11));
            } else if (iIntValue == 512) {
                arrayList.addAll(gVar.a(MimeTypes.VIDEO_H264, z10, z11));
            }
        }
        return DesugarCollections.unmodifiableList(arrayList);
    }

    public static int R(x5.e eVar, Format format) {
        int i10 = format.f9426m;
        List<byte[]> list = format.f9427n;
        if (i10 == -1) {
            return O(eVar, format);
        }
        int size = list.size();
        int length = 0;
        for (int i11 = 0; i11 < size; i11++) {
            length += list.get(i11).length;
        }
        return format.f9426m + length;
    }

    @Override // x5.f
    public final void D() {
        super.D();
        this.Q0 = 0;
    }

    @Override // x5.f
    public final boolean G(x5.e eVar) {
        return this.E0 != null || X(eVar);
    }

    @Override // x5.f
    public final int I(a9.b bVar, Format format) throws x5.i.b {
        int i10 = 0;
        if (!s.l(format.f9425l)) {
            return 0;
        }
        boolean z10 = format.f9428o != null;
        List<x5.e> listQ = Q(bVar, format, z10, false);
        if (z10 && listQ.isEmpty()) {
            listQ = Q(bVar, format, false, false);
        }
        if (listQ.isEmpty()) {
            return 1;
        }
        Class<? extends h5.i> cls = format.E;
        if (cls != null && !h5.j.class.equals(cls)) {
            return 2;
        }
        x5.e eVar = listQ.get(0);
        boolean zC = eVar.c(format);
        int i11 = eVar.d(format) ? 16 : 8;
        if (zC) {
            List<x5.e> listQ2 = Q(bVar, format, z10, true);
            if (!listQ2.isEmpty()) {
                x5.e eVar2 = listQ2.get(0);
                if (eVar2.c(format) && eVar2.d(format)) {
                    i10 = 32;
                }
            }
        }
        return (zC ? 4 : 3) | i11 | i10;
    }

    public final void M() {
        x5.c cVar;
        this.I0 = false;
        if (j0.f21513a < 23 || !this.f22377a1 || (cVar = this.f36769z) == null) {
            return;
        }
        this.f22379c1 = new b(cVar);
    }

    public a P(x5.e eVar, Format format, Format[] formatArr) {
        Point point;
        MediaCodecInfo.VideoCapabilities videoCapabilities;
        int iO;
        Format format2 = format;
        int iMax = format2.f9430q;
        ColorInfo colorInfo = format2.f9436x;
        int i10 = format2.f9431r;
        int iR = R(eVar, format);
        if (formatArr.length == 1) {
            if (iR != -1 && (iO = O(eVar, format)) != -1) {
                iR = Math.min((int) (iR * 1.5f), iO);
            }
            return new a(iMax, i10, iR);
        }
        int i11 = 0;
        int iMax2 = i10;
        boolean z10 = false;
        for (Format format3 : formatArr) {
            if (colorInfo != null && format3.f9436x == null) {
                Format.b bVarA = format3.a();
                bVarA.f9459w = colorInfo;
                format3 = new Format(bVarA);
            }
            f5.h hVarB = eVar.b(format2, format3);
            int i12 = format3.f9431r;
            if (hVarB.f22722d != 0) {
                int i13 = format3.f9430q;
                z10 |= i13 == -1 || i12 == -1;
                iMax = Math.max(iMax, i13);
                iMax2 = Math.max(iMax2, i12);
                iR = Math.max(iR, R(eVar, format3));
            }
        }
        if (z10) {
            d7.p.f("MediaCodecVideoRenderer", "Resolutions unknown. Codec max resolution: " + iMax + "x" + iMax2);
            int i14 = format2.f9430q;
            boolean z11 = i10 > i14;
            int i15 = z11 ? i10 : i14;
            if (z11) {
                i10 = i14;
            }
            float f10 = i10 / i15;
            while (true) {
                if (i11 < 9) {
                    int i16 = f22374e1[i11];
                    int i17 = (int) (i16 * f10);
                    if (i16 > i15 && i17 > i10) {
                        if (j0.f21513a < 21) {
                            f10 = f10;
                            try {
                                int iG = j0.g(i16, 16) * 16;
                                int iG2 = j0.g(i17, 16) * 16;
                                if (iG * iG2 <= x5.i.h()) {
                                    int i18 = z11 ? iG2 : iG;
                                    if (!z11) {
                                        iG = iG2;
                                    }
                                    point = new Point(i18, iG);
                                    break;
                                }
                                i11++;
                                format2 = format;
                                f10 = f10;
                            } catch (x5.i.b unused) {
                                point = null;
                                break;
                            }
                        } else {
                            int i19 = z11 ? i17 : i16;
                            if (!z11) {
                                i16 = i17;
                            }
                            MediaCodecInfo.CodecCapabilities codecCapabilities = eVar.f36722d;
                            if (codecCapabilities == null || (videoCapabilities = codecCapabilities.getVideoCapabilities()) == null) {
                                point = null;
                            } else {
                                int widthAlignment = videoCapabilities.getWidthAlignment();
                                int heightAlignment = videoCapabilities.getHeightAlignment();
                                point = new Point(j0.g(i19, widthAlignment) * widthAlignment, j0.g(i16, heightAlignment) * heightAlignment);
                            }
                            if (eVar.e(point.x, point.y, format2.f9432s)) {
                                break;
                            }
                            i11++;
                            format2 = format;
                            f10 = f10;
                        }
                    }
                }
                point = null;
                break;
            }
            if (point != null) {
                iMax = Math.max(iMax, point.x);
                iMax2 = Math.max(iMax2, point.y);
                Format.b bVarA2 = format.a();
                bVarA2.f9453p = iMax;
                bVarA2.f9454q = iMax2;
                iR = Math.max(iR, O(eVar, new Format(bVarA2)));
                d7.p.f("MediaCodecVideoRenderer", "Codec max resolution adjusted to: " + iMax + "x" + iMax2);
            }
        }
        return new a(iMax, iMax2, iR);
    }

    public final void S() {
        if (this.O0 > 0) {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            final long j = jElapsedRealtime - this.N0;
            final int i10 = this.O0;
            final p pVar = this.f22383x0;
            Handler handler = pVar.f22430a;
            if (handler != null) {
                handler.post(new Runnable() { // from class: e7.k
                    @Override // java.lang.Runnable
                    public final void run() {
                        n1.b bVar = pVar.f22431b;
                        int i11 = j0.f21513a;
                        d5.a aVar = n1.this.f5157l;
                        d5.b.a aVarC0 = aVar.c0(aVar.f21429c.f21439e);
                        aVar.f0(aVarC0, 1023, new y(i10, j, aVarC0));
                    }
                });
            }
            this.O0 = 0;
            this.N0 = jElapsedRealtime;
        }
    }

    public final void T() {
        this.K0 = true;
        if (this.I0) {
            return;
        }
        this.I0 = true;
        Surface surface = this.E0;
        p pVar = this.f22383x0;
        Handler handler = pVar.f22430a;
        if (handler != null) {
            handler.post(new l(pVar, surface, SystemClock.elapsedRealtime()));
        }
        this.G0 = true;
    }

    public final void U() {
        int i10 = this.V0;
        if (i10 == -1 && this.W0 == -1) {
            return;
        }
        q qVar = this.Z0;
        if (qVar != null && qVar.f22433a == i10 && qVar.f22434b == this.W0 && qVar.f22435c == this.X0 && qVar.f22436d == this.Y0) {
            return;
        }
        q qVar2 = new q(i10, this.Y0, this.W0, this.X0);
        this.Z0 = qVar2;
        p pVar = this.f22383x0;
        Handler handler = pVar.f22430a;
        if (handler != null) {
            handler.post(new com.applovin.adview.a(4, pVar, qVar2));
        }
    }

    public final void V(x5.c cVar, int i10) {
        U();
        a4.c.c("releaseOutputBuffer");
        cVar.l(i10, true);
        a4.c.h();
        this.S0 = SystemClock.elapsedRealtime() * 1000;
        this.f36758q0.getClass();
        this.P0 = 0;
        T();
    }

    public void W(x5.c cVar, int i10, long j, long j10) {
        U();
        a4.c.c("releaseOutputBuffer");
        cVar.i(i10, j10);
        a4.c.h();
        this.S0 = SystemClock.elapsedRealtime() * 1000;
        this.f36758q0.getClass();
        this.P0 = 0;
        T();
    }

    public final boolean X(x5.e eVar) {
        if (j0.f21513a < 23 || this.f22377a1 || N(eVar.f36719a)) {
            return false;
        }
        return !eVar.f36724f || DummySurface.c(this.f22381v0);
    }

    public final void Y(x5.c cVar, int i10) {
        a4.c.c("skipVideoBuffer");
        cVar.l(i10, false);
        a4.c.h();
        this.f36758q0.getClass();
    }

    public final void Z(int i10) {
        f5.e eVar = this.f36758q0;
        eVar.getClass();
        this.O0 += i10;
        int i11 = this.P0 + i10;
        this.P0 = i11;
        eVar.f22711a = Math.max(i11, eVar.f22711a);
        int i12 = this.f22385z0;
        if (i12 <= 0 || this.O0 < i12) {
            return;
        }
        S();
    }

    public final void a0(long j) {
        this.f36758q0.getClass();
        this.T0 += j;
        this.U0++;
    }

    @Override // x5.f
    public final f5.h b(x5.e eVar, Format format, Format format2) {
        f5.h hVarB = eVar.b(format, format2);
        int i10 = hVarB.f22723e;
        int i11 = format2.f9430q;
        a aVar = this.B0;
        if (i11 > aVar.f22386a || format2.f9431r > aVar.f22387b) {
            i10 |= 256;
        }
        if (R(eVar, format2) > this.B0.f22388c) {
            i10 |= 64;
        }
        int i12 = i10;
        return new f5.h(eVar.f36719a, format, format2, i12 != 0 ? 0 : hVarB.f22722d, i12);
    }

    @Override // x5.f
    public final x5.d c(IllegalStateException illegalStateException, x5.e eVar) {
        Surface surface = this.E0;
        d dVar = new d(illegalStateException, eVar);
        System.identityHashCode(surface);
        if (surface != null) {
            surface.isValid();
        }
        return dVar;
    }

    @Override // c5.j1, c5.k1
    public final String getName() {
        return "MediaCodecVideoRenderer";
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [x5.c] */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v3, types: [android.view.Surface] */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v17 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3, types: [android.view.Surface] */
    /* JADX WARN: Type inference failed for: r7v9, types: [com.google.android.exoplayer2.video.DummySurface] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // com.google.android.exoplayer2.a, c5.h1.b
    public final void handleMessage(int i10, Object obj) throws c5.m {
        ?? E;
        Handler handler;
        Handler handler2;
        Surface surface;
        if (i10 != 1) {
            if (i10 == 4) {
                int iIntValue = ((Integer) obj).intValue();
                this.H0 = iIntValue;
                x5.c cVar = this.f36769z;
                if (cVar != null) {
                    cVar.b(iIntValue);
                    return;
                }
                return;
            }
            if (i10 == 6) {
                this.f22380d1 = (h) obj;
                return;
            }
            if (i10 != 102) {
                super.handleMessage(i10, obj);
                return;
            }
            int iIntValue2 = ((Integer) obj).intValue();
            if (this.f22378b1 != iIntValue2) {
                this.f22378b1 = iIntValue2;
                if (this.f22377a1) {
                    B();
                    return;
                }
                return;
            }
            return;
        }
        if (obj instanceof Surface) {
            surface = (Surface) obj;
        } else {
            E = 0;
        }
        if (E == 0) {
            DummySurface dummySurface = this.F0;
            if (dummySurface != null) {
                E = surface;
                E = dummySurface;
            } else {
                x5.e eVar = this.G;
                if (eVar != null && X(eVar)) {
                    E = surface;
                    E = DummySurface.e(this.f22381v0, eVar.f36724f);
                    this.F0 = E;
                }
            }
        }
        E = surface;
        E = surface;
        E = surface;
        Surface surface2 = this.E0;
        p pVar = this.f22383x0;
        if (surface2 == E) {
            if (E == 0 || E == this.F0) {
                return;
            }
            q qVar = this.Z0;
            if (qVar != null && (handler = pVar.f22430a) != null) {
                handler.post(new com.applovin.adview.a(4, pVar, qVar));
            }
            if (this.G0) {
                Surface surface3 = this.E0;
                Handler handler3 = pVar.f22430a;
                if (handler3 != null) {
                    handler3.post(new l(pVar, surface3, SystemClock.elapsedRealtime()));
                    return;
                }
                return;
            }
            return;
        }
        this.E0 = E;
        i iVar = this.f22382w0;
        iVar.getClass();
        ?? r10 = E instanceof DummySurface ? 0 : E;
        if (iVar.f22395e != r10) {
            iVar.a();
            iVar.f22395e = r10;
            iVar.c(true);
        }
        this.G0 = false;
        int state = getState();
        ?? r11 = this.f36769z;
        if (r11 != 0) {
            if (j0.f21513a < 23 || E == 0 || this.C0) {
                B();
                q();
            } else {
                r11.d(E);
            }
        }
        if (E == 0 || E == this.F0) {
            this.Z0 = null;
            M();
            return;
        }
        q qVar2 = this.Z0;
        if (qVar2 != null && (handler2 = pVar.f22430a) != null) {
            handler2.post(new com.applovin.adview.a(4, pVar, qVar2));
        }
        M();
        if (state == 2) {
            long j = this.f22384y0;
            this.M0 = j > 0 ? SystemClock.elapsedRealtime() + j : -9223372036854775807L;
        }
    }

    @Override // x5.f, c5.j1
    public final boolean isReady() {
        DummySurface dummySurface;
        if (super.isReady() && (this.I0 || (((dummySurface = this.F0) != null && this.E0 == dummySurface) || this.f36769z == null || this.f22377a1))) {
            this.M0 = -9223372036854775807L;
            return true;
        }
        if (this.M0 == -9223372036854775807L) {
            return false;
        }
        if (SystemClock.elapsedRealtime() < this.M0) {
            return true;
        }
        this.M0 = -9223372036854775807L;
        return false;
    }

    @Override // x5.f
    public final boolean j() {
        return this.f22377a1 && j0.f21513a < 23;
    }

    @Override // x5.f
    public final float k(float f10, Format[] formatArr) {
        float fMax = -1.0f;
        for (Format format : formatArr) {
            float f11 = format.f9432s;
            if (f11 != -1.0f) {
                fMax = Math.max(fMax, f11);
            }
        }
        if (fMax == -1.0f) {
            return -1.0f;
        }
        return fMax * f10;
    }

    @Override // x5.f
    public final List<x5.e> l(x5.g gVar, Format format, boolean z10) throws x5.i.b {
        return Q(gVar, format, z10, this.f22377a1);
    }

    @Override // x5.f
    @TargetApi(17)
    public final x5.c.a n(x5.e eVar, Format format, MediaCrypto mediaCrypto, float f10) {
        Pair<Integer, Integer> pairC;
        DummySurface dummySurface = this.F0;
        if (dummySurface != null && dummySurface.f10266a != eVar.f36724f) {
            dummySurface.release();
            this.F0 = null;
        }
        String str = eVar.f36721c;
        a aVarP = P(eVar, format, getStreamFormats());
        this.B0 = aVarP;
        int i10 = this.f22377a1 ? this.f22378b1 : 0;
        MediaFormat mediaFormat = new MediaFormat();
        mediaFormat.setString("mime", str);
        mediaFormat.setInteger("width", format.f9430q);
        mediaFormat.setInteger("height", format.f9431r);
        q0.h(mediaFormat, format.f9427n);
        float f11 = format.f9432s;
        if (f11 != -1.0f) {
            mediaFormat.setFloat("frame-rate", f11);
        }
        q0.g(mediaFormat, "rotation-degrees", format.f9433t);
        ColorInfo colorInfo = format.f9436x;
        if (colorInfo != null) {
            q0.g(mediaFormat, "color-transfer", colorInfo.f10261c);
            q0.g(mediaFormat, "color-standard", colorInfo.f10259a);
            q0.g(mediaFormat, "color-range", colorInfo.f10260b);
            byte[] bArr = colorInfo.f10262d;
            if (bArr != null) {
                mediaFormat.setByteBuffer("hdr-static-info", ByteBuffer.wrap(bArr));
            }
        }
        if ("video/dolby-vision".equals(format.f9425l) && (pairC = x5.i.c(format)) != null) {
            q0.g(mediaFormat, "profile", ((Integer) pairC.first).intValue());
        }
        mediaFormat.setInteger("max-width", aVarP.f22386a);
        mediaFormat.setInteger("max-height", aVarP.f22387b);
        q0.g(mediaFormat, "max-input-size", aVarP.f22388c);
        if (j0.f21513a >= 23) {
            mediaFormat.setInteger("priority", 0);
            if (f10 != -1.0f) {
                mediaFormat.setFloat("operating-rate", f10);
            }
        }
        if (this.A0) {
            mediaFormat.setInteger("no-post-process", 1);
            mediaFormat.setInteger("auto-frc", 0);
        }
        if (i10 != 0) {
            mediaFormat.setFeatureEnabled("tunneled-playback", true);
            mediaFormat.setInteger("audio-session-id", i10);
        }
        if (this.E0 == null) {
            if (!X(eVar)) {
                throw new IllegalStateException();
            }
            if (this.F0 == null) {
                this.F0 = DummySurface.e(this.f22381v0, eVar.f36724f);
            }
            this.E0 = this.F0;
        }
        return new x5.c.a(eVar, mediaFormat, this.E0, mediaCrypto);
    }

    @Override // x5.f
    @TargetApi(29)
    public final void o(f5.g gVar) throws c5.m {
        if (this.D0) {
            ByteBuffer byteBuffer = gVar.f22716f;
            byteBuffer.getClass();
            if (byteBuffer.remaining() >= 7) {
                byte b10 = byteBuffer.get();
                short s10 = byteBuffer.getShort();
                short s11 = byteBuffer.getShort();
                byte b11 = byteBuffer.get();
                byte b12 = byteBuffer.get();
                byteBuffer.position(0);
                if (b10 == -75 && s10 == 60 && s11 == 1 && b11 == 4 && b12 == 0) {
                    byte[] bArr = new byte[byteBuffer.remaining()];
                    byteBuffer.get(bArr);
                    byteBuffer.position(0);
                    x5.c cVar = this.f36769z;
                    Bundle bundle = new Bundle();
                    bundle.putByteArray("hdr10-plus-info", bArr);
                    cVar.g(bundle);
                }
            }
        }
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    public final void onDisabled() {
        p pVar = this.f22383x0;
        this.Z0 = null;
        M();
        this.G0 = false;
        i iVar = this.f22382w0;
        i.a aVar = iVar.f22392b;
        if (aVar != null) {
            aVar.a();
            i.d dVar = iVar.f22393c;
            dVar.getClass();
            dVar.f22411b.sendEmptyMessage(2);
        }
        this.f22379c1 = null;
        try {
            super.onDisabled();
            f5.e eVar = this.f36758q0;
            pVar.getClass();
            synchronized (eVar) {
            }
            Handler handler = pVar.f22430a;
            if (handler != null) {
                handler.post(new cb.e(3, pVar, eVar));
            }
        } catch (Throwable th2) {
            pVar.a(this.f36758q0);
            throw th2;
        }
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    public final void onEnabled(boolean z10, boolean z11) throws c5.m {
        super.onEnabled(z10, z11);
        boolean z12 = getConfiguration().f5091a;
        d7.a.d((z12 && this.f22378b1 == 0) ? false : true);
        if (this.f22377a1 != z12) {
            this.f22377a1 = z12;
            B();
        }
        f5.e eVar = this.f36758q0;
        p pVar = this.f22383x0;
        Handler handler = pVar.f22430a;
        if (handler != null) {
            handler.post(new com.applovin.impl.mediation.ads.f(1, pVar, eVar));
        }
        i iVar = this.f22382w0;
        i.a aVar = iVar.f22392b;
        if (aVar != null) {
            i.d dVar = iVar.f22393c;
            dVar.getClass();
            dVar.f22411b.sendEmptyMessage(1);
            aVar.b(new d0(iVar, 4));
        }
        this.J0 = z11;
        this.K0 = false;
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    public final void onPositionReset(long j, boolean z10) throws c5.m {
        super.onPositionReset(j, z10);
        M();
        i iVar = this.f22382w0;
        iVar.f22401l = 0L;
        iVar.f22404o = -1L;
        iVar.f22402m = -1L;
        this.R0 = -9223372036854775807L;
        this.L0 = -9223372036854775807L;
        this.P0 = 0;
        if (!z10) {
            this.M0 = -9223372036854775807L;
        } else {
            long j10 = this.f22384y0;
            this.M0 = j10 > 0 ? SystemClock.elapsedRealtime() + j10 : -9223372036854775807L;
        }
    }

    @Override // x5.f
    public final void onQueueInputBuffer(f5.g gVar) throws c5.m {
        boolean z10 = this.f22377a1;
        if (!z10) {
            this.Q0++;
        }
        if (j0.f21513a >= 23 || !z10) {
            return;
        }
        long j = gVar.f22715e;
        L(j);
        U();
        this.f36758q0.getClass();
        T();
        x(j);
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    @TargetApi(17)
    public final void onReset() {
        DummySurface dummySurface;
        try {
            super.onReset();
            dummySurface = this.F0;
            if (dummySurface != null) {
                if (this.E0 == dummySurface) {
                    this.E0 = null;
                }
            }
        } finally {
            if (this.F0 != null) {
                Surface surface = this.E0;
                dummySurface = this.F0;
                if (surface == dummySurface) {
                    this.E0 = null;
                }
                dummySurface.release();
                this.F0 = null;
            }
        }
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStarted() {
        this.O0 = 0;
        this.N0 = SystemClock.elapsedRealtime();
        this.S0 = SystemClock.elapsedRealtime() * 1000;
        this.T0 = 0L;
        this.U0 = 0;
        i iVar = this.f22382w0;
        iVar.f22394d = true;
        iVar.f22401l = 0L;
        iVar.f22404o = -1L;
        iVar.f22402m = -1L;
        iVar.c(false);
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStopped() {
        this.M0 = -9223372036854775807L;
        S();
        final int i10 = this.U0;
        if (i10 != 0) {
            final long j = this.T0;
            final p pVar = this.f22383x0;
            Handler handler = pVar.f22430a;
            if (handler != null) {
                handler.post(new Runnable() { // from class: e7.n
                    @Override // java.lang.Runnable
                    public final void run() {
                        n1.b bVar = pVar.f22431b;
                        int i11 = j0.f21513a;
                        d5.a aVar = n1.this.f5157l;
                        d5.b.a aVarC0 = aVar.c0(aVar.f21429c.f21439e);
                        aVar.f0(aVarC0, 1026, new a0.a(i10, j, aVarC0));
                    }
                });
            }
            this.T0 = 0L;
            this.U0 = 0;
        }
        i iVar = this.f22382w0;
        iVar.f22394d = false;
        iVar.a();
    }

    @Override // x5.f
    public final void s(Exception exc) {
        d7.p.c("MediaCodecVideoRenderer", "Video codec error", exc);
        p pVar = this.f22383x0;
        Handler handler = pVar.f22430a;
        if (handler != null) {
            handler.post(new ga(2, pVar, exc));
        }
    }

    @Override // x5.f, com.google.android.exoplayer2.a, c5.j1
    public final void setPlaybackSpeed(float f10, float f11) throws c5.m {
        super.setPlaybackSpeed(f10, f11);
        i iVar = this.f22382w0;
        iVar.f22399i = f10;
        iVar.f22401l = 0L;
        iVar.f22404o = -1L;
        iVar.f22402m = -1L;
        iVar.c(false);
    }

    @Override // x5.f
    public final void t(final long j, final long j10, String str) {
        final String str2;
        MediaCodecInfo.CodecProfileLevel[] codecProfileLevelArr;
        final p pVar = this.f22383x0;
        Handler handler = pVar.f22430a;
        if (handler != null) {
            str2 = str;
            handler.post(new Runnable() { // from class: e7.m
                @Override // java.lang.Runnable
                public final void run() {
                    n1.b bVar = pVar.f22431b;
                    int i10 = j0.f21513a;
                    d5.a aVar = n1.this.f5157l;
                    d5.b.a aVarE0 = aVar.e0();
                    aVar.f0(aVarE0, 1021, new r(aVarE0, str2, j10, j));
                }
            });
        } else {
            str2 = str;
        }
        this.C0 = N(str2);
        x5.e eVar = this.G;
        eVar.getClass();
        boolean z10 = false;
        if (j0.f21513a >= 29 && "video/x-vnd.on2.vp9".equals(eVar.f36720b)) {
            MediaCodecInfo.CodecCapabilities codecCapabilities = eVar.f36722d;
            if (codecCapabilities == null || (codecProfileLevelArr = codecCapabilities.profileLevels) == null) {
                codecProfileLevelArr = new MediaCodecInfo.CodecProfileLevel[0];
            }
            for (MediaCodecInfo.CodecProfileLevel codecProfileLevel : codecProfileLevelArr) {
                if (codecProfileLevel.profile == 16384) {
                    z10 = true;
                    break;
                }
            }
        }
        this.D0 = z10;
        if (j0.f21513a < 23 || !this.f22377a1) {
            return;
        }
        x5.c cVar = this.f36769z;
        cVar.getClass();
        this.f22379c1 = new b(cVar);
    }

    @Override // x5.f
    public final void u(String str) {
        p pVar = this.f22383x0;
        Handler handler = pVar.f22430a;
        if (handler != null) {
            handler.post(new a2(3, pVar, str));
        }
    }

    @Override // x5.f
    public final f5.h v(p0 p0Var) throws c5.m {
        final f5.h hVarV = super.v(p0Var);
        final Format format = p0Var.f5201b;
        final p pVar = this.f22383x0;
        Handler handler = pVar.f22430a;
        if (handler != null) {
            handler.post(new Runnable() { // from class: e7.o
                @Override // java.lang.Runnable
                public final void run() {
                    n1.b bVar = pVar.f22431b;
                    int i10 = j0.f21513a;
                    n1 n1Var = n1.this;
                    Format format2 = format;
                    n1Var.f5164s = format2;
                    d5.a aVar = n1Var.f5157l;
                    d5.b.a aVarE0 = aVar.e0();
                    aVar.f0(aVarE0, 1022, new androidx.transition.j(aVarE0, format2, hVarV));
                }
            });
        }
        return hVarV;
    }

    @Override // x5.f
    public final void w(Format format, MediaFormat mediaFormat) {
        x5.c cVar = this.f36769z;
        if (cVar != null) {
            cVar.b(this.H0);
        }
        if (this.f22377a1) {
            this.V0 = format.f9430q;
            this.W0 = format.f9431r;
        } else {
            mediaFormat.getClass();
            boolean z10 = mediaFormat.containsKey("crop-right") && mediaFormat.containsKey("crop-left") && mediaFormat.containsKey("crop-bottom") && mediaFormat.containsKey("crop-top");
            this.V0 = z10 ? (mediaFormat.getInteger("crop-right") - mediaFormat.getInteger("crop-left")) + 1 : mediaFormat.getInteger("width");
            this.W0 = z10 ? (mediaFormat.getInteger("crop-bottom") - mediaFormat.getInteger("crop-top")) + 1 : mediaFormat.getInteger("height");
        }
        float f10 = format.u;
        int i10 = format.f9433t;
        this.Y0 = f10;
        if (j0.f21513a < 21) {
            this.X0 = i10;
        } else if (i10 == 90 || i10 == 270) {
            int i11 = this.V0;
            this.V0 = this.W0;
            this.W0 = i11;
            this.Y0 = 1.0f / f10;
        }
        float f11 = format.f9432s;
        i iVar = this.f22382w0;
        iVar.f22396f = f11;
        e7.b bVar = iVar.f22391a;
        bVar.f22358a.c();
        bVar.f22359b.c();
        bVar.f22360c = false;
        bVar.f22361d = -9223372036854775807L;
        bVar.f22362e = 0;
        iVar.b();
    }

    @Override // x5.f
    public final void x(long j) {
        super.x(j);
        if (this.f22377a1) {
            return;
        }
        this.Q0--;
    }

    @Override // x5.f
    public final void y() {
        M();
    }

    /* JADX WARN: Code duplicated, block: B:24:0x007b  */
    @Override // x5.f
    public final boolean z(long j, long j10, x5.c cVar, ByteBuffer byteBuffer, int i10, int i11, int i12, long j11, boolean z10, boolean z11, Format format) throws c5.m {
        long j12;
        long j13;
        boolean z12;
        long j14;
        long j15;
        boolean z13;
        boolean z14;
        long j16;
        long j17;
        e eVar;
        cVar.getClass();
        if (this.L0 == -9223372036854775807L) {
            this.L0 = j;
        }
        if (j11 != this.R0) {
            i iVar = this.f22382w0;
            j13 = -1;
            long j18 = iVar.f22402m;
            if (j18 != -1) {
                iVar.f22404o = j18;
                iVar.f22405p = iVar.f22403n;
            }
            iVar.f22401l++;
            e7.b bVar = iVar.f22391a;
            long j19 = j11 * 1000;
            bVar.f22358a.b(j19);
            if (bVar.f22358a.a()) {
                bVar.f22360c = false;
                j12 = 0;
            } else {
                j12 = 0;
                if (bVar.f22361d != -9223372036854775807L) {
                    if (bVar.f22360c) {
                        e7.b.a aVar = bVar.f22359b;
                        long j20 = aVar.f22366d;
                        if (j20 == 0 ? false : aVar.f22369g[(int) ((j20 - 1) % 15)]) {
                            bVar.f22359b.c();
                            bVar.f22359b.b(bVar.f22361d);
                        }
                    } else {
                        bVar.f22359b.c();
                        bVar.f22359b.b(bVar.f22361d);
                    }
                    bVar.f22360c = true;
                    bVar.f22359b.b(j19);
                }
            }
            if (bVar.f22360c && bVar.f22359b.a()) {
                e7.b.a aVar2 = bVar.f22358a;
                bVar.f22358a = bVar.f22359b;
                bVar.f22359b = aVar2;
                bVar.f22360c = false;
            }
            bVar.f22361d = j19;
            bVar.f22362e = bVar.f22358a.a() ? 0 : bVar.f22362e + 1;
            iVar.b();
            this.R0 = j11;
        } else {
            j12 = 0;
            j13 = -1;
        }
        long j21 = this.f36762s0;
        long j22 = j11 - j21;
        if (z10 && !z11) {
            Y(cVar, i10);
            return true;
        }
        double d10 = this.f36767x;
        boolean z15 = getState() == 2;
        long jElapsedRealtime = SystemClock.elapsedRealtime() * 1000;
        long j23 = (long) ((j11 - j) / d10);
        if (z15) {
            j23 -= jElapsedRealtime - j10;
        }
        if (this.E0 == this.F0) {
            if (!(j23 < -30000)) {
                return false;
            }
            Y(cVar, i10);
            a0(j23);
            return true;
        }
        long j24 = jElapsedRealtime - this.S0;
        boolean z16 = this.K0 ? !this.I0 : z15 || this.J0;
        if (this.M0 != -9223372036854775807L || j < j21) {
            z12 = false;
        } else {
            if (!z16) {
                if (z15) {
                    if (((j23 > (-30000L) ? 1 : (j23 == (-30000L) ? 0 : -1)) < 0) && j24 > 100000) {
                    }
                }
                z12 = false;
            }
            z12 = true;
        }
        if (z12) {
            long jNanoTime = System.nanoTime();
            h hVar = this.f22380d1;
            if (hVar != null) {
                hVar.a(j22, jNanoTime, format, this.B);
            }
            if (j0.f21513a >= 21) {
                W(cVar, i10, j22, jNanoTime);
                eVar = this;
            } else {
                eVar = this;
                eVar.V(cVar, i10);
            }
            eVar.a0(j23);
            return true;
        }
        if (!z15 || j == this.L0) {
            return false;
        }
        long jNanoTime2 = System.nanoTime();
        long j25 = (j23 * 1000) + jNanoTime2;
        i iVar2 = this.f22382w0;
        if (iVar2.f22404o != j13 && iVar2.f22391a.f22358a.a()) {
            e7.b bVar2 = iVar2.f22391a;
            if (bVar2.f22358a.a()) {
                e7.b.a aVar3 = bVar2.f22358a;
                long j26 = aVar3.f22367e;
                j17 = j26 == j12 ? j12 : aVar3.f22368f / j26;
            } else {
                j17 = -9223372036854775807L;
            }
            long j27 = iVar2.f22405p + ((long) (((iVar2.f22401l - iVar2.f22404o) * j17) / iVar2.f22399i));
            if (Math.abs(j25 - j27) <= 20000000) {
                j25 = j27;
            } else {
                iVar2.f22401l = j12;
                long j28 = j13;
                iVar2.f22404o = j28;
                iVar2.f22402m = j28;
            }
        }
        iVar2.f22402m = iVar2.f22401l;
        iVar2.f22403n = j25;
        i.d dVar = iVar2.f22393c;
        if (dVar != null && iVar2.j != -9223372036854775807L) {
            long j29 = dVar.f22410a;
            if (j29 != -9223372036854775807L) {
                long j30 = iVar2.j;
                long j31 = (((j25 - j29) / j30) * j30) + j29;
                if (j25 <= j31) {
                    j16 = j31 - j30;
                } else {
                    j16 = j31;
                    j31 = j30 + j31;
                }
                if (j31 - j25 >= j25 - j16) {
                    j31 = j16;
                }
                j25 = j31 - iVar2.f22400k;
            }
        }
        long j32 = (j25 - jNanoTime2) / 1000;
        boolean z17 = this.M0 != -9223372036854775807L;
        if (j32 < -500000 && !z11) {
            int iSkipSource = skipSource(j);
            if (iSkipSource == 0) {
                z14 = false;
            } else {
                this.f36758q0.getClass();
                int i13 = this.Q0 + iSkipSource;
                if (!z17) {
                    Z(i13);
                }
                if (h()) {
                    q();
                }
                z14 = true;
            }
            if (z14) {
                return false;
            }
        }
        if (((j32 > (-30000L) ? 1 : (j32 == (-30000L) ? 0 : -1)) < 0) && !z11) {
            if (z17) {
                Y(cVar, i10);
                z13 = true;
            } else {
                a4.c.c("dropVideoBuffer");
                cVar.l(i10, false);
                a4.c.h();
                z13 = true;
                Z(1);
            }
            a0(j32);
            return z13;
        }
        if (j0.f21513a >= 21) {
            if (j32 >= ServiceProvider.SCAR_SIGNALS_FETCH_TIMEOUT) {
                return false;
            }
            h hVar2 = this.f22380d1;
            if (hVar2 != null) {
                long j33 = j25;
                hVar2.a(j22, j33, format, this.B);
                j15 = j22;
                j14 = j33;
            } else {
                j14 = j25;
                j15 = j22;
            }
            W(cVar, i10, j15, j14);
            a0(j32);
            return true;
        }
        long j34 = j25;
        if (j32 >= 30000) {
            return false;
        }
        if (j32 > 11000) {
            try {
                Thread.sleep((j32 - 10000) / 1000);
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
                return false;
            }
        }
        h hVar3 = this.f22380d1;
        if (hVar3 != null) {
            hVar3.a(j22, j34, format, this.B);
        }
        V(cVar, i10);
        a0(j32);
        return true;
    }
}
