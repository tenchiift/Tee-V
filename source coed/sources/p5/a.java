package p5;

import c5.c1;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.mp4.MotionPhotoMetadata;
import d7.p;
import d7.x;
import java.io.IOException;
import l5.h;
import l5.i;
import l5.j;
import l5.t;
import l5.u;
import l5.w;
import org.xmlpull.v1.XmlPullParserException;
import q9.l0;
import s5.f;

/* JADX INFO: loaded from: classes.dex */
public final class a implements h {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public j f30851b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f30852c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f30853d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f30854e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public MotionPhotoMetadata f30856g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i f30857h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c f30858i;
    public f j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f30850a = new x(6);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f30855f = -1;

    public final void a() {
        c(new Metadata.Entry[0]);
        j jVar = this.f30851b;
        jVar.getClass();
        jVar.e();
        this.f30851b.a(new u.b(-9223372036854775807L));
        this.f30852c = 6;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        if (j == 0) {
            this.f30852c = 0;
            this.j = null;
        } else if (this.f30852c == 5) {
            f fVar = this.j;
            fVar.getClass();
            fVar.b(j, j10);
        }
    }

    public final void c(Metadata.Entry... entryArr) {
        j jVar = this.f30851b;
        jVar.getClass();
        w wVarB = jVar.b(1024, 4);
        Format.b bVar = new Format.b();
        bVar.j = "image/jpeg";
        bVar.f9447i = new Metadata(entryArr);
        wVarB.b(new Format(bVar));
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f30851b = jVar;
    }

    @Override // l5.h
    public final boolean f(i iVar) throws IOException {
        l5.e eVar = (l5.e) iVar;
        x xVar = this.f30850a;
        xVar.x(2);
        eVar.b(xVar.f21581a, 0, 2, false);
        if (xVar.v() == 65496) {
            xVar.x(2);
            eVar.b(xVar.f21581a, 0, 2, false);
            int iV = xVar.v();
            this.f30853d = iV;
            if (iV == 65504) {
                xVar.x(2);
                eVar.b(xVar.f21581a, 0, 2, false);
                eVar.o(xVar.v() - 2, false);
                xVar.x(2);
                eVar.b(xVar.f21581a, 0, 2, false);
                this.f30853d = xVar.v();
            }
            if (this.f30853d == 65505) {
                eVar.o(2, false);
                xVar.x(6);
                eVar.b(xVar.f21581a, 0, 6, false);
                if (xVar.r() == 1165519206 && xVar.v() == 0) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:51:0x00df  */
    @Override // l5.h
    public final int i(i iVar, t tVar) throws IOException {
        String strL;
        b bVarA;
        l0 l0Var;
        int i10;
        MotionPhotoMetadata motionPhotoMetadata;
        long j;
        int i11 = this.f30852c;
        x xVar = this.f30850a;
        if (i11 == 0) {
            xVar.x(2);
            iVar.readFully(xVar.f21581a, 0, 2);
            int iV = xVar.v();
            this.f30853d = iV;
            if (iV == 65498) {
                if (this.f30855f != -1) {
                    this.f30852c = 4;
                    return 0;
                }
                a();
                return 0;
            }
            if ((iV < 65488 || iV > 65497) && iV != 65281) {
                this.f30852c = 1;
            }
            return 0;
        }
        if (i11 == 1) {
            xVar.x(2);
            iVar.readFully(xVar.f21581a, 0, 2);
            this.f30854e = xVar.v() - 2;
            this.f30852c = 2;
            return 0;
        }
        if (i11 != 2) {
            if (i11 != 4) {
                if (i11 != 5) {
                    if (i11 == 6) {
                        return -1;
                    }
                    throw new IllegalStateException();
                }
                if (this.f30858i == null || iVar != this.f30857h) {
                    this.f30857h = iVar;
                    this.f30858i = new c(iVar, this.f30855f);
                }
                f fVar = this.j;
                fVar.getClass();
                int i12 = fVar.i(this.f30858i, tVar);
                if (i12 == 1) {
                    tVar.f27363a += this.f30855f;
                }
                return i12;
            }
            long position = iVar.getPosition();
            long j10 = this.f30855f;
            if (position != j10) {
                tVar.f27363a = j10;
                return 1;
            }
            if (!iVar.b(xVar.f21581a, 0, 1, true)) {
                a();
                return 0;
            }
            iVar.d();
            if (this.j == null) {
                this.j = new f(0);
            }
            c cVar = new c(iVar, this.f30855f);
            this.f30858i = cVar;
            this.j.getClass();
            if (!s5.i.a(cVar, false, false)) {
                a();
                return 0;
            }
            f fVar2 = this.j;
            long j11 = this.f30855f;
            j jVar = this.f30851b;
            jVar.getClass();
            fVar2.f32490q = new d(j11, jVar);
            MotionPhotoMetadata motionPhotoMetadata2 = this.f30856g;
            motionPhotoMetadata2.getClass();
            c(motionPhotoMetadata2);
            this.f30852c = 5;
            return 0;
        }
        if (this.f30853d == 65505) {
            x xVar2 = new x(this.f30854e);
            iVar.readFully(xVar2.f21581a, 0, this.f30854e);
            if (this.f30856g == null && "http://ns.adobe.com/xap/1.0/".equals(xVar2.l()) && (strL = xVar2.l()) != null) {
                long length = iVar.getLength();
                if (length == -1) {
                    motionPhotoMetadata = null;
                } else {
                    try {
                        bVarA = e.a(strL);
                    } catch (c1 | NumberFormatException | XmlPullParserException unused) {
                        p.f("MotionPhotoXmpParser", "Ignoring unexpected XMP metadata");
                        bVarA = null;
                    }
                    if (bVarA != null && (i10 = (l0Var = bVarA.f30860b).f31545d) >= 2) {
                        int i13 = i10 - 1;
                        long j12 = -1;
                        long j13 = -1;
                        long j14 = -1;
                        long j15 = -1;
                        boolean z10 = false;
                        while (i13 >= 0) {
                            b.a aVar = (b.a) l0Var.get(i13);
                            boolean zEquals = "video/mp4".equals(aVar.f30861a) | z10;
                            if (i13 == 0) {
                                length -= aVar.f30863c;
                                j = 0;
                            } else {
                                j = length - aVar.f30862b;
                            }
                            long j16 = j;
                            long j17 = length;
                            length = j16;
                            if (zEquals && length != j17) {
                                j15 = j17 - length;
                                j14 = length;
                                zEquals = false;
                            }
                            if (i13 == 0) {
                                j12 = length;
                                j13 = j17;
                            }
                            i13--;
                            z10 = zEquals;
                        }
                        if (j14 == -1 || j15 == -1 || j12 == -1 || j13 == -1) {
                            motionPhotoMetadata = null;
                        } else {
                            motionPhotoMetadata = new MotionPhotoMetadata(j12, j13, bVarA.f30859a, j14, j15);
                        }
                    } else {
                        motionPhotoMetadata = null;
                    }
                }
                this.f30856g = motionPhotoMetadata;
                if (motionPhotoMetadata != null) {
                    this.f30855f = motionPhotoMetadata.f9632d;
                }
            }
        } else {
            iVar.n(this.f30854e);
        }
        this.f30852c = 0;
        return 0;
    }

    @Override // l5.h
    public final void release() {
        f fVar = this.j;
        if (fVar != null) {
            fVar.getClass();
        }
    }
}
