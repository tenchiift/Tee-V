###### Class vh.h0 (vh.h0)
.class public final Lvh/h0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/concurrent/Semaphore;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    return-void
.end method

.method public static a(JLng/e;)Lng/h;
    .registers 9

    const-wide v0, 0xcd100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->f:Lah/v0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p1, p2}, Lah/v0;->o(JLng/e;)Lng/h;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p2, p0, p1, v1}, Lah/v0;->g(Lng/e;JZ)Lfg/c;

    move-result-object p0

    if-eqz p0, :cond_44

    iget-wide v1, p0, Lfg/c;->g:J

    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-gez p1, :cond_44

    new-instance p1, Lng/h;

    iget-object v1, v0, Lng/h;->b:Ljava/lang/String;

    iget v0, v0, Lng/h;->c:I

    int-to-long v2, v0

    long-to-int v0, v2

    iget-wide v2, p0, Lfg/c;->g:J

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    const/16 p0, 0x3e8

    int-to-long v4, p0

    div-long/2addr v2, v4

    long-to-int p0, v2

    iget-object p2, p2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p0, p2}, Lng/h;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    const/4 p0, 0x6

    iput p0, p1, Lng/h;->g:I

    return-object p1

    :cond_44
    return-object v0
.end method

.method public static b(Lnh/u;ZJ)V
    .registers 7

    const-wide v0, 0xc5100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lvh/d0;

    invoke-direct {v1, p0, p1, p2, p3}, Lvh/d0;-><init>(Lnh/u;ZJ)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public static synthetic c(Lnh/u;Z)V
    .registers 4

    const-wide/32 v0, 0xea60

    invoke-static {p0, p1, v0, v1}, Lvh/h0;->b(Lnh/u;ZJ)V

    return-void
.end method

.method public static d(ILnh/u;)Lkg/e3;
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    const/16 v0, 0x1d

    if-ne p0, v0, :cond_7

    sget-object p0, Lkg/e3;->F:Lkg/e3;

    return-object p0

    :cond_7
    const/16 v0, 0x36

    if-ne p0, v0, :cond_e

    sget-object p0, Lkg/e3;->E:Lkg/e3;

    return-object p0

    :cond_e
    sget-object v0, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3d

    sget-object p0, Lkg/g3;->k2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    if-eqz p1, :cond_3c

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v0, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v0, 0x0

    :goto_2b
    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3c

    sget-object v0, Lkg/e3;->S:Lkg/e3;

    if-ne p0, v0, :cond_3c

    invoke-virtual {p1, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object p0, Lkg/e3;->M:Lkg/e3;

    :cond_3c
    return-object p0

    :cond_3d
    const/16 v0, 0x15

    if-ne p0, v0, :cond_73

    if-eqz p1, :cond_50

    invoke-virtual {p1}, Lnh/u;->e()Z

    move-result p0

    if-ne p0, v1, :cond_50

    sget-object p0, Lkg/g3;->f2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_50
    if-eqz p1, :cond_6c

    invoke-virtual {p1}, Lnh/u;->h()Z

    move-result p0

    if-ne p0, v1, :cond_6c

    invoke-virtual {p1}, Lnh/u;->f()Z

    move-result p0

    if-eqz p0, :cond_65

    sget-object p0, Lkg/g3;->e2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_65
    sget-object p0, Lkg/g3;->f2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_6c
    sget-object p0, Lkg/g3;->e2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_73
    const/16 v0, 0x16

    if-ne p0, v0, :cond_a9

    if-eqz p1, :cond_86

    invoke-virtual {p1}, Lnh/u;->e()Z

    move-result p0

    if-ne p0, v1, :cond_86

    sget-object p0, Lkg/g3;->u2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_86
    if-eqz p1, :cond_a2

    invoke-virtual {p1}, Lnh/u;->h()Z

    move-result p0

    if-ne p0, v1, :cond_a2

    invoke-virtual {p1}, Lnh/u;->f()Z

    move-result p0

    if-eqz p0, :cond_9b

    sget-object p0, Lkg/g3;->t2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_9b
    sget-object p0, Lkg/g3;->u2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_a2
    sget-object p0, Lkg/g3;->t2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_a9
    const/16 p1, 0x13

    if-ne p0, p1, :cond_b4

    sget-object p0, Lkg/g3;->B2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_b4
    const/16 p1, 0x14

    if-ne p0, p1, :cond_bf

    sget-object p0, Lkg/g3;->c2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_bf
    const/16 p1, 0xba

    if-ne p0, p1, :cond_ca

    sget-object p0, Lkg/g3;->n2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_ca
    const/16 p1, 0xb8

    if-ne p0, p1, :cond_d5

    sget-object p0, Lkg/g3;->o2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_d5
    const/16 p1, 0xb7

    if-ne p0, p1, :cond_e0

    sget-object p0, Lkg/g3;->r2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_e0
    const/16 p1, 0xb9

    if-ne p0, p1, :cond_eb

    sget-object p0, Lkg/g3;->s2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_eb
    const/16 p1, 0x54

    if-ne p0, p1, :cond_f6

    sget-object p0, Lkg/g3;->w2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_f6
    const/16 p1, 0xa6

    if-ne p0, p1, :cond_101

    sget-object p0, Lkg/g3;->b2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_101
    const/16 p1, 0xa7

    if-ne p0, p1, :cond_10c

    sget-object p0, Lkg/g3;->a2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_10c
    const/16 p1, 0xe5

    if-ne p0, p1, :cond_113

    sget-object p0, Lkg/e3;->P:Lkg/e3;

    return-object p0

    :cond_113
    const/16 p1, 0xac

    if-eq p0, p1, :cond_329

    const/16 p1, 0x3a

    if-ne p0, p1, :cond_11d

    goto/16 :goto_329

    :cond_11d
    const/16 p1, 0x52

    if-ne p0, p1, :cond_128

    sget-object p0, Lkg/g3;->h2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_128
    const/16 p1, 0x3e

    if-eq p0, p1, :cond_326

    const/16 p1, 0x4f

    if-ne p0, p1, :cond_132

    goto/16 :goto_326

    :cond_132
    const/16 p1, 0x72

    if-eq p0, p1, :cond_323

    const/16 p1, 0xa5

    if-ne p0, p1, :cond_13c

    goto/16 :goto_323

    :cond_13c
    const/16 p1, 0x18

    if-ne p0, p1, :cond_147

    sget-object p0, Lkg/g3;->A2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_147
    const/16 p1, 0x19

    if-ne p0, p1, :cond_152

    sget-object p0, Lkg/g3;->z2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_152
    const/16 p1, 0x55

    if-ne p0, p1, :cond_15d

    sget-object p0, Lkg/g3;->m2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_15d
    const/16 p1, 0x49

    if-ne p0, p1, :cond_164

    sget-object p0, Lkg/e3;->U:Lkg/e3;

    return-object p0

    :cond_164
    const/16 p1, 0x83

    if-ne p0, p1, :cond_17a

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_173

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_173
    sget-object p0, Lkg/g3;->D2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_17a
    const/16 p1, 0x84

    if-ne p0, p1, :cond_190

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_189

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_189
    sget-object p0, Lkg/g3;->E2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_190
    const/16 p1, 0x85

    if-ne p0, p1, :cond_1a6

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_19f

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_19f
    sget-object p0, Lkg/g3;->F2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_1a6
    const/16 p1, 0x86

    if-ne p0, p1, :cond_1bc

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_1b5

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_1b5
    sget-object p0, Lkg/g3;->G2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_1bc
    const/16 p1, 0x87

    if-ne p0, p1, :cond_1d2

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_1cb

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_1cb
    sget-object p0, Lkg/g3;->H2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_1d2
    const/16 p1, 0x88

    if-ne p0, p1, :cond_1e8

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_1e1

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_1e1
    sget-object p0, Lkg/g3;->I2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_1e8
    const/16 p1, 0x89

    if-ne p0, p1, :cond_1fe

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_1f7

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_1f7
    sget-object p0, Lkg/g3;->J2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_1fe
    const/16 p1, 0x8a

    if-ne p0, p1, :cond_214

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_20d

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_20d
    sget-object p0, Lkg/g3;->K2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_214
    const/16 p1, 0x8b

    if-ne p0, p1, :cond_22a

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_223

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_223
    sget-object p0, Lkg/g3;->L2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_22a
    const/16 p1, 0x8c

    if-ne p0, p1, :cond_240

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_239

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_239
    sget-object p0, Lkg/g3;->M2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_240
    const/16 p1, 0x8d

    if-ne p0, p1, :cond_256

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_24f

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_24f
    sget-object p0, Lkg/g3;->N2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_256
    const/16 p1, 0x8e

    if-ne p0, p1, :cond_26c

    sget-object p0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p0

    if-eqz p0, :cond_265

    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_265
    sget-object p0, Lkg/g3;->O2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_26c
    const/16 p1, 0x43

    if-ne p0, p1, :cond_277

    sget-object p0, Lkg/g3;->Z1:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_277
    const/16 p1, 0xa4

    if-ne p0, p1, :cond_282

    sget-object p0, Lkg/g3;->j2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_282
    const/16 p1, 0x58

    if-ne p0, p1, :cond_294

    sget-object p0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result p0

    if-eqz p0, :cond_291

    sget-object p0, Lkg/e3;->s0:Lkg/e3;

    return-object p0

    :cond_291
    sget-object p0, Lkg/e3;->N:Lkg/e3;

    return-object p0

    :cond_294
    const/16 p1, 0x57

    if-ne p0, p1, :cond_2a6

    sget-object p0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result p0

    if-eqz p0, :cond_2a3

    sget-object p0, Lkg/e3;->r0:Lkg/e3;

    return-object p0

    :cond_2a3
    sget-object p0, Lkg/e3;->O:Lkg/e3;

    return-object p0

    :cond_2a6
    const/16 p1, 0x66

    if-ne p0, p1, :cond_2ad

    sget-object p0, Lkg/e3;->N:Lkg/e3;

    return-object p0

    :cond_2ad
    const/16 p1, 0x67

    if-ne p0, p1, :cond_2b4

    sget-object p0, Lkg/e3;->O:Lkg/e3;

    return-object p0

    :cond_2b4
    const/16 p1, 0x6c

    if-eq p0, p1, :cond_320

    const/16 p1, 0x7f

    if-eq p0, p1, :cond_320

    const/16 p1, 0x7e

    if-ne p0, p1, :cond_2c1

    goto :goto_320

    :cond_2c1
    const/16 p1, 0x56

    if-ne p0, p1, :cond_2c8

    sget-object p0, Lkg/e3;->b0:Lkg/e3;

    return-object p0

    :cond_2c8
    const/16 p1, 0x4c

    if-ne p0, p1, :cond_2cf

    sget-object p0, Lkg/e3;->j:Lkg/e3;

    return-object p0

    :cond_2cf
    const/16 p1, 0x47

    if-ne p0, p1, :cond_2d6

    sget-object p0, Lkg/e3;->B:Lkg/e3;

    return-object p0

    :cond_2d6
    const/16 p1, 0x48

    if-ne p0, p1, :cond_2dd

    sget-object p0, Lkg/e3;->o:Lkg/e3;

    return-object p0

    :cond_2dd
    const/16 p1, 0x5c

    if-ne p0, p1, :cond_2e8

    sget-object p0, Lkg/g3;->q2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_2e8
    const/16 p1, 0x5d

    if-ne p0, p1, :cond_2f3

    sget-object p0, Lkg/g3;->p2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_2f3
    const/4 p1, 0x4

    if-ne p0, p1, :cond_2fd

    sget-object p0, Lkg/g3;->Y1:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_2fd
    const/16 p1, 0x113

    if-eq p0, p1, :cond_319

    const/16 p1, 0x59

    if-ne p0, p1, :cond_306

    goto :goto_319

    :cond_306
    const/16 p1, 0x112

    if-eq p0, p1, :cond_312

    const/16 p1, 0x5a

    if-ne p0, p1, :cond_30f

    goto :goto_312

    :cond_30f
    sget-object p0, Lkg/e3;->h:Lkg/e3;

    return-object p0

    :cond_312
    :goto_312
    sget-object p0, Lkg/g3;->y2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_319
    :goto_319
    sget-object p0, Lkg/g3;->x2:Lkg/g3;

    invoke-virtual {p0}, Lkg/g3;->u()Lkg/e3;

    move-result-object p0

    return-object p0

    :cond_320
    :goto_320
    sget-object p0, Lkg/e3;->Q:Lkg/e3;

    return-object p0

    :cond_323
    :goto_323
    sget-object p0, Lkg/e3;->S:Lkg/e3;

    return-object p0

    :cond_326
    :goto_326
    sget-object p0, Lkg/e3;->M:Lkg/e3;

    return-object p0

    :cond_329
    :goto_329
    sget-object p0, Lkg/e3;->I:Lkg/e3;

    return-object p0
.end method

.method public static e(Lsh/h;Landroid/app/Activity;Lpc/a;Lpc/a;)V
    .registers 25

    const-wide v0, 0xc9100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xc9400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xc9800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xc9d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    if-nez v0, :cond_88

    sget-object v0, Lkg/g3;->D1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_34

    goto :goto_88

    :cond_34
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130530

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v0, 0xca200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v0, 0x7f130531

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v0, 0xcb200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v9, Lgg/a;

    const/16 v0, 0x3e

    invoke-direct {v9, v0}, Lgg/a;-><init>(I)V

    new-instance v0, Lhh/t;

    const/4 v1, 0x5

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v6, p3

    invoke-direct {v0, v2, v6, v3, v1}, Lhh/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v20, 0xffcc

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v3, p0

    move-object/from16 v19, v0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_88
    :goto_88
    return-void
.end method

.method public static f(Landroid/app/Activity;Lng/e;Lah/q5$a;Lpc/l;)V
    .registers 25

    const-wide v0, 0xc5700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xc6000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xc6300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xc6800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1303aa

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0xc6c00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v4, 0x6

    invoke-direct {v3, v0, v1, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v0, 0x7f1303a9

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0xc7c00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v1, p2

    iget-object v1, v1, Lah/q5$a;->a:Lfg/c;

    iget-object v5, v1, Lfg/c;->a:Ljava/lang/String;

    new-instance v1, Lah/t2;

    move-object/from16 v2, p1

    move-object/from16 v6, p3

    invoke-direct {v1, v4, v6, v2}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xfffc

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v4, v0

    move-object/from16 v19, v1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v0, p0

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static g(Landroid/app/Activity;Lng/e;Lng/h;Lng/c;)V
    .registers 16

    const-wide v3, 0xcd900000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0xcdd00000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0xce000000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    instance-of v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v4, 0x0

    if-eqz v3, :cond_62

    const-wide v6, 0xce500000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v1, v3}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v6, 0xcf500000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lng/h;->k()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, p1, Lng/e;->f:Lng/c;

    move-object v3, v4

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_4a

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_50

    :cond_4a
    if-eqz v1, :cond_4f

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_50

    :cond_4f
    move-object v1, v3

    :goto_50
    iget-object v3, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v1, v3}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    const/16 v9, 0x70

    const/4 v1, 0x1

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move-object v3, p1

    move-object v2, p2

    invoke-static/range {v0 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    return-void

    :cond_62
    move-object v3, v4

    instance-of v4, p0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v4, :cond_8b

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p3, :cond_6e

    iget-object v1, p3, Lng/c;->c:Ljava/lang/String;

    goto :goto_76

    :cond_6e
    iget-object v1, p1, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_75

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_76

    :cond_75
    move-object v1, v3

    :goto_76
    iget-object v3, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v1, v3}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3e0

    const/4 v1, 0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    return-void

    :cond_8b
    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p3, :cond_92

    iget-object v0, p3, Lng/c;->c:Ljava/lang/String;

    goto :goto_9a

    :cond_92
    iget-object v0, p1, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_99

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_9a

    :cond_99
    move-object v0, v3

    :goto_9a
    iget-object v1, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v0, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x360

    const/4 v1, 0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    return-void
.end method

.method public static h(Landroid/app/Activity;Lng/e;Lng/h;)V
    .registers 4

    iget-object v0, p1, Lng/e;->f:Lng/c;

    invoke-static {p0, p1, p2, v0}, Lvh/h0;->g(Landroid/app/Activity;Lng/e;Lng/h;Lng/c;)V

    return-void
.end method

.method public static i(Landroid/app/Activity;Lng/e;Lng/c;)V
    .registers 15

    const-wide v3, 0xd0200000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0xd0600000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    instance-of v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v4, 0x0

    if-eqz v3, :cond_51

    const-wide v6, 0xd0900000000L    # 7.081099954451E-311

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v3, v5}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez p2, :cond_2e

    iget-object v1, p1, Lng/e;->f:Lng/c;

    :goto_2c
    move-object v3, v4

    goto :goto_30

    :cond_2e
    move-object v1, p2

    goto :goto_2c

    :goto_30
    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_37

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_3f

    :cond_37
    iget-object v1, p1, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_3e

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_3f

    :cond_3e
    move-object v1, v3

    :goto_3f
    iget-object v3, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v1, v3}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    const/16 v9, 0x70

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move-object v3, p1

    invoke-static/range {v0 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    return-void

    :cond_51
    move-object v3, v4

    instance-of v4, p0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v4, :cond_7a

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p2, :cond_5d

    iget-object v1, p2, Lng/c;->c:Ljava/lang/String;

    goto :goto_65

    :cond_5d
    iget-object v1, p1, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_64

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_65

    :cond_64
    move-object v1, v3

    :goto_65
    iget-object v3, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v1, v3}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3e8

    const/4 v1, 0x0

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    return-void

    :cond_7a
    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p2, :cond_81

    iget-object v0, p2, Lng/c;->c:Ljava/lang/String;

    goto :goto_89

    :cond_81
    iget-object v0, p1, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_88

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_89

    :cond_88
    move-object v0, v3

    :goto_89
    iget-object v1, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v0, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x368

    const/4 v1, 0x1

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    return-void
.end method

.method public static j(Lnh/u;Lng/c;I)V
    .registers 14

    and-int/lit8 p2, p2, 0x2

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    move-object p1, v0

    :cond_6
    const-wide v1, 0xc2300000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p2, :cond_35

    sget-object p2, Lkg/g3;->R1:Lkg/g3;

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_23

    goto :goto_35

    :cond_23
    sget-object p2, Lkg/g3;->y3:Lkg/g3;

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_35

    sget-object p2, Lkg/f3;->S:Lcg/z;

    invoke-virtual {p2}, Lcg/z;->a()Z

    move-result p2

    if-eqz p2, :cond_35

    const/4 p2, 0x1

    goto :goto_36

    :cond_35
    :goto_35
    const/4 p2, 0x0

    :goto_36
    if-eqz p2, :cond_4c

    iget-object v3, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz v3, :cond_41

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_41
    iget-object v2, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v2, :cond_48

    goto :goto_49

    :cond_48
    move-object v2, v0

    :goto_49
    invoke-virtual {v2, v1}, Log/i0;->z(Z)V

    :cond_4c
    new-instance v3, Lsh/g4;

    if-nez p1, :cond_60

    iget-object p1, p0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p1, :cond_59

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object p1

    goto :goto_5a

    :cond_59
    move-object p1, v0

    :goto_5a
    if-nez p1, :cond_60

    iget-object p1, p0, Lnh/u;->b:Lng/e;

    iget-object p1, p1, Lng/e;->f:Lng/c;

    :cond_60
    move-object v5, p1

    iget-object v6, p0, Lnh/u;->b:Lng/e;

    new-instance v7, Lvh/f0;

    invoke-direct {v7, p0, p2}, Lvh/f0;-><init>(Lnh/u;Z)V

    new-instance v8, Lvh/g0;

    invoke-direct {v8, p0, p2}, Lvh/g0;-><init>(Lnh/u;Z)V

    if-eqz p2, :cond_74

    new-instance v0, Lsh/w1;

    invoke-direct {v0, v1, p0}, Lsh/w1;-><init>(ILnh/u;)V

    :cond_74
    move-object v9, v0

    xor-int/lit8 v10, p2, 0x1

    const/4 v4, 0x1

    invoke-direct/range {v3 .. v10}, Lsh/g4;-><init>(ZLng/c;Lng/e;Lpc/p;Lpc/q;Lsh/w1;Z)V

    iget-object p0, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, p0}, Lsh/g4;->m(Landroid/app/Activity;)V

    return-void
.end method

.method public static k(I)[Ljava/lang/String;
    .registers 6

    and-int/lit8 v0, p0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_f

    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    const/4 p0, 0x1

    :goto_10
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_1e

    sget-object p0, Lkg/g3;->w1:Lkg/g3;

    invoke-virtual {p0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p0

    goto :goto_28

    :cond_1e
    if-eqz p0, :cond_27

    sget-object p0, Lkg/g3;->x1:Lkg/g3;

    invoke-virtual {p0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p0

    goto :goto_28

    :cond_27
    const/4 p0, 0x0

    :goto_28
    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6d

    new-array v0, v1, [C

    const/16 v1, 0x2c

    aput-char v1, v0, v2

    const/4 v1, 0x6

    invoke-static {p0, v0, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_44
    :goto_44
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_44

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_44

    :cond_5a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_5f
    if-ge v1, p0, :cond_6d

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    :cond_6d
    sget-object p0, Lvh/z;->a:Ljava/lang/String;

    if-eqz p0, :cond_72

    goto :goto_83

    :cond_72
    :try_start_72
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object p0
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_7a} :catch_7b

    goto :goto_81

    :catch_7b
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object p0

    :goto_81
    sput-object p0, Lvh/z;->a:Ljava/lang/String;

    :goto_83
    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_90
    :goto_90
    if-ge v1, v0, :cond_a4

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_90

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_90

    :cond_a4
    new-array v0, v2, [Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static l(Lnh/u;)V
    .registers 29

    move-object/from16 v0, p0

    const-wide v1, 0xbdd00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1c0

    iget-object v1, v0, Lnh/u;->i:Lcc/j;

    iget-object v4, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    if-eqz v1, :cond_2f

    iget-object v6, v1, Lcc/j;->a:Ljava/lang/Object;

    iget-object v7, v0, Lnh/u;->b:Lng/e;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v1, v2

    :goto_2d
    if-nez v1, :cond_6d

    :cond_2f
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    sget-object v6, Lng/b;->c:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/c;

    const/4 v7, 0x0

    const/16 v8, 0x3e

    invoke-static {v1, v6, v7, v8}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_61

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lng/e;

    iget-object v8, v0, Lnh/u;->b:Lng/e;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4b

    goto :goto_62

    :cond_61
    move-object v6, v2

    :goto_62
    check-cast v6, Lng/e;

    if-eqz v6, :cond_6c

    new-instance v1, Lcc/j;

    invoke-direct {v1, v6, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6d

    :cond_6c
    move-object v1, v2

    :cond_6d
    :goto_6d
    if-eqz v1, :cond_1bf

    iget-object v6, v1, Lcc/j;->a:Ljava/lang/Object;

    iget-object v7, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-nez v7, :cond_90

    move-object v7, v6

    check-cast v7, Lng/e;

    iget-object v8, v7, Lng/e;->f:Lng/c;

    new-instance v9, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v8, :cond_83

    iget-object v8, v8, Lng/c;->c:Ljava/lang/String;

    goto :goto_89

    :cond_83
    if-eqz v8, :cond_88

    iget-object v8, v8, Lng/c;->c:Ljava/lang/String;

    goto :goto_89

    :cond_88
    move-object v8, v2

    :goto_89
    iget-object v7, v7, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v9, v8, v7}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v8, v9

    goto :goto_91

    :cond_90
    move-object v8, v7

    :goto_91
    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llh/v;

    invoke-virtual {v7}, Llh/v;->c()Z

    move-result v7

    if-eqz v7, :cond_1b1

    new-instance v9, Lsh/h;

    check-cast v6, Lng/e;

    invoke-virtual {v6}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x6

    invoke-direct {v9, v7, v2, v10}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v11, 0x7f13040f

    invoke-virtual {v7, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v11, 0xbe400000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v11, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v11}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Llh/v;

    invoke-virtual {v12}, Llh/v;->b()Lng/e;

    move-result-object v12

    if-eqz v12, :cond_d5

    invoke-virtual {v12}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v12

    goto :goto_d6

    :cond_d5
    move-object v12, v2

    :goto_d6
    const-string v13, " \u21ad "

    invoke-static {v11, v13, v12}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v15, Lgg/a;

    const/16 v12, 0x3d

    invoke-direct {v15, v12}, Lgg/a;-><init>(I)V

    new-instance v12, Lah/c5;

    const/16 v13, 0xf

    invoke-direct {v12, v0, v13}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    const v26, 0xffdc

    move-object/from16 v25, v12

    const/4 v12, 0x0

    const/16 v14, 0xf

    const/4 v13, 0x0

    const/16 v16, 0xf

    const/4 v14, 0x0

    const/16 v17, 0xf

    const/16 v16, 0x0

    const/16 v18, 0xf

    const/16 v17, 0x0

    const/16 v19, 0xf

    const/16 v18, 0x0

    const/16 v20, 0xf

    const/16 v19, 0x0

    const/16 v21, 0xf

    const/16 v20, 0x0

    const/16 v22, 0xf

    const/16 v21, 0x0

    const/16 v23, 0xf

    const/16 v22, 0x0

    const/16 v24, 0xf

    const/16 v23, 0x0

    const/16 v27, 0xf

    const/16 v24, 0x0

    move-object v10, v7

    const/4 v2, 0x6

    const/16 v7, 0xf

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v10, 0x7f13041d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0xbf400000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v11, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v11}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v12

    const-string v13, " \u2b95 "

    invoke-static {v11, v13, v12}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v15, Lgg/a;

    invoke-direct {v15, v7}, Lgg/a;-><init>(I)V

    new-instance v7, Lmg/e;

    const/4 v12, 0x2

    invoke-direct {v7, v0, v1, v8, v12}, Lmg/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v12, 0x0

    move-object v8, v13

    const/4 v13, 0x0

    move-object/from16 v25, v7

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v7, 0x7f130410

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0xc0400000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llh/v;

    invoke-virtual {v3}, Llh/v;->b()Lng/e;

    move-result-object v3

    if-eqz v3, :cond_17b

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    goto :goto_17c

    :cond_17b
    const/4 v3, 0x0

    :goto_17c
    invoke-virtual {v6}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v8, v5}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v15, Lgg/a;

    const/16 v3, 0x3c

    invoke-direct {v15, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lah/w0;

    invoke-direct {v3, v2, v0, v1}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xffdc

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v3

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v9, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_1b1
    move-object v7, v6

    check-cast v7, Lng/e;

    const/4 v12, 0x0

    const/16 v13, 0x70

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    invoke-static/range {v4 .. v13}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :cond_1bf
    return-void

    :cond_1c0
    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const v1, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0xc1400000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void
.end method

.method public static m(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 5

    const-wide v0, 0xcc900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xccf00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p0}, Lnh/u;->e()Z

    move-result v0

    if-nez v0, :cond_19

    return-void

    :cond_19
    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/w4;

    const/4 v2, 0x6

    invoke-direct {v1, v2, p0, p1}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public static n(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 5

    const-wide v0, 0xcc100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xcc700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lnh/u;->b:Lng/e;

    iget-boolean v0, v0, Lng/e;->k:Z

    if-nez v0, :cond_19

    return-void

    :cond_19
    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lkg/k1;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p0, p1}, Lkg/k1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

###### Class vh.h0.a (vh.h0$a)
.class public final Lvh/h0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lld/v;

.field public final b:Lkd/a;

.field public final c:Lkd/a;


# direct methods
.method public constructor <init>(Lld/v;Lkd/a;Lkd/a;)V
    .registers 7

    const-wide v0, 0x108300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x108a00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x109c00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/h0$a;->a:Lld/v;

    iput-object p2, p0, Lvh/h0$a;->b:Lkd/a;

    iput-object p3, p0, Lvh/h0$a;->c:Lkd/a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    const-string v0, "<DIDL-Lite xmlns:dc=\"http://purl.org/dc/elements/1.1/\" xmlns:upnp=\"urn:schemas-upnp-org:metadata-1-0/upnp/\" xmlns=\"urn:schemas-upnp-org:metadata-1-0/DIDL-Lite/\" xmlns:dlna=\"urn:schemas-dlna-org:metadata-1-0/\"><item id=\"123\" parentID=\"0\" restricted=\"1\"><upnp:class>object.item.videoItem</upnp:class><res protocolInfo=\"http-get:*:"

    :try_start_2
    iget-object v1, p0, Lvh/h0$a;->b:Lkd/a;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x112500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x113000000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x113200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v6, 0x113d00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":*\">"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</res><dc:title>"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</dc:title></item></DIDL-Lite>"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcc/j;

    invoke-direct {p2, v3, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x3

    new-array p1, p1, [Lcc/j;

    const/4 p3, 0x0

    aput-object v5, p1, p3

    const/4 v0, 0x1

    aput-object v4, p1, v0

    const/4 v3, 0x2

    aput-object p2, p1, v3

    invoke-static {p1}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object p1

    invoke-interface {v1, p1, p3}, Lkd/a;->a(Ljava/util/HashMap;Z)Ljava/util/LinkedHashMap;

    move-result-object p1

    const-wide v4, 0x115000000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7b} :catch_b6

    const/4 v1, 0x0

    if-eqz p2, :cond_7f

    goto :goto_80

    :cond_7f
    move-object p1, v1

    :goto_80
    const-string p2, ")"

    const-string v4, " ("

    if-eqz p1, :cond_b9

    const-wide v0, 0x116400000000L

    :try_start_8b
    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, p1}, Ldc/b0;->d(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p3

    const-wide v0, 0x117800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ldc/b0;->d(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_b6
    move-exception p1

    goto/16 :goto_13b

    :cond_b9
    iget-object p1, p0, Lvh/h0$a;->c:Lkd/a;

    const-wide v5, 0x119300000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x119e00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcc/j;

    invoke-direct {v7, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x11a000000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v8, 0x11a600000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcc/j;

    invoke-direct {v8, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v3, v3, [Lcc/j;

    aput-object v7, v3, p3

    aput-object v8, v3, v0

    invoke-static {v3}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object p3

    invoke-interface {p1, p3, v0}, Lkd/a;->a(Ljava/util/HashMap;Z)Ljava/util/LinkedHashMap;

    move-result-object p1

    const-wide v5, 0x11a800000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_107

    goto :goto_108

    :cond_107
    move-object p1, v1

    :goto_108
    if-eqz p1, :cond_13a

    const-wide v0, 0x11bc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, p1}, Ldc/b0;->d(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p3

    const-wide v0, 0x11d000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ldc/b0;->d(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_139
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_139} :catch_b6

    return-object p1

    :cond_13a
    return-object v1

    :goto_13b
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteDisplay("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvh/h0$a;->a:Lld/v;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class vh.h0.b (vh.h0$b)
.class public final Lvh/h0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lnh/u;

.field public final synthetic b:Lng/h;

.field public final synthetic c:Z

.field public final synthetic d:J


# direct methods
.method public constructor <init>(Lnh/u;Lng/h;ZJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/h0$b;->a:Lnh/u;

    iput-object p2, p0, Lvh/h0$b;->b:Lng/h;

    iput-boolean p3, p0, Lvh/h0$b;->c:Z

    iput-wide p4, p0, Lvh/h0$b;->d:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lvh/h0$b;->a:Lnh/u;

    :try_start_2
    iget-object v1, v0, Lnh/u;->b:Lng/e;

    iget-object v1, v1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v1}, Log/b0;->f(Ljava/lang/String;)V

    iget-object v2, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v0, Lnh/u;->b:Lng/e;

    iget-object v5, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-boolean v0, p0, Lvh/h0$b;->c:Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_11} :catch_34

    iget-object v4, p0, Lvh/h0$b;->b:Lng/h;

    if-eqz v0, :cond_19

    const-wide/16 v0, 0x0

    :goto_17
    move-wide v6, v0

    goto :goto_2f

    :cond_19
    :try_start_19
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v0, v6

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v6

    sub-long/2addr v0, v6

    iget-wide v6, p0, Lvh/h0$b;->d:J

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    sub-long/2addr v0, v6

    goto :goto_17

    :goto_2f
    const/4 v8, 0x1

    invoke-virtual/range {v2 .. v8}, Lstudio/scillarium/ottnavigator/PlayerActivity;->C(Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JZ)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_33} :catch_34

    return-void

    :catch_34
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class vh.h0.c (vh.h0$c)
.class public final Lvh/h0$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;Lpc/a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;",
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/h0$c;->a:Landroid/app/Activity;

    iput-object p2, p0, Lvh/h0$c;->b:Lpc/a;

    iput-object p3, p0, Lvh/h0$c;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/concurrent/CopyOnWriteArrayList;)V
    .registers 24

    move-object/from16 v0, p0

    const-wide v1, 0xe5a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130530

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0xe6400000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-direct {v4, v1, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual/range {p1 .. p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    iget-object v9, v0, Lvh/h0$c;->a:Landroid/app/Activity;

    if-eqz v2, :cond_65

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lvh/h0$a;

    iget-object v2, v8, Lvh/h0$a;->a:Lld/v;

    iget-object v2, v2, Lld/v;->k:Ljava/lang/String;

    new-instance v20, Lhh/k;

    const/4 v10, 0x3

    iget-object v6, v0, Lvh/h0$c;->b:Lpc/a;

    iget-object v7, v0, Lvh/h0$c;->c:Lpc/a;

    move-object/from16 v5, v20

    invoke-direct/range {v5 .. v10}, Lhh/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v21, 0xfffe

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v5, v2

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2c

    :cond_65
    invoke-virtual {v4, v9}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class vh.d0 (vh.d0)
.class public final synthetic Lvh/d0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lnh/u;

.field public final synthetic b:Z

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Lnh/u;ZJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/d0;->a:Lnh/u;

    iput-boolean p2, p0, Lvh/d0;->b:Z

    iput-wide p3, p0, Lvh/d0;->c:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    const/4 v0, 0x0

    iget-object v2, p0, Lvh/d0;->a:Lnh/u;

    invoke-virtual {v2, v0}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v0

    if-nez v0, :cond_1c

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    iget-object v4, v2, Lnh/u;->b:Lng/e;

    const-wide/16 v6, 0x0

    const/4 v8, 0x6

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v0

    move-object v3, v0

    goto :goto_22

    :cond_1c
    new-instance v1, Lng/h;

    invoke-direct {v1, v0}, Lng/h;-><init>(Lfg/c;)V

    move-object v3, v1

    :goto_22
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    new-instance v1, Lvh/h0$b;

    iget-boolean v4, p0, Lvh/d0;->b:Z

    iget-wide v5, p0, Lvh/d0;->c:J

    invoke-direct/range {v1 .. v6}, Lvh/h0$b;-><init>(Lnh/u;Lng/h;ZJ)V

    const-wide/16 v2, 0x0

    cmp-long v0, v7, v2

    if-gtz v0, :cond_48

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_53

    :cond_48
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_53
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class vh.f0 (vh.f0)
.class public final synthetic Lvh/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lnh/u;


# direct methods
.method public synthetic constructor <init>(Lnh/u;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, p0, Lvh/f0;->a:Z

    iput-object p1, p0, Lvh/f0;->b:Lnh/u;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    move-object v3, p1

    check-cast v3, Lng/e;

    check-cast p2, Lng/c;

    const-wide v0, 0xd3400000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xd3c00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean p1, p0, Lvh/f0;->a:Z

    iget-object v0, p0, Lvh/f0;->b:Lnh/u;

    if-eqz p1, :cond_28

    iget-object p1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz p1, :cond_28

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_28
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p2, :cond_31

    iget-object p1, p2, Lng/c;->c:Ljava/lang/String;

    goto :goto_39

    :cond_31
    iget-object p1, v3, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_38

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_39

    :cond_38
    const/4 p1, 0x0

    :goto_39
    iget-object p2, v3, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    const/16 v9, 0x70

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    invoke-static/range {v0 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class vh.g0 (vh.g0)
.class public final synthetic Lvh/g0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lnh/u;


# direct methods
.method public synthetic constructor <init>(Lnh/u;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, p0, Lvh/g0;->a:Z

    iput-object p1, p0, Lvh/g0;->b:Lnh/u;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    move-object v2, p1

    check-cast v2, Lng/h;

    move-object v3, p2

    check-cast v3, Lng/e;

    check-cast p3, Lng/c;

    const-wide p1, 0xd4500000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0xd4a00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0xd5200000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean p1, p0, Lvh/g0;->a:Z

    iget-object p2, p0, Lvh/g0;->b:Lnh/u;

    if-eqz p1, :cond_33

    iget-object p1, p2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz p1, :cond_33

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_33
    iget-object v0, p2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p3, :cond_3c

    iget-object p1, p3, Lng/c;->c:Ljava/lang/String;

    goto :goto_44

    :cond_3c
    iget-object p1, v3, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_43

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_44

    :cond_43
    const/4 p1, 0x0

    :goto_44
    iget-object p2, v3, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    const/16 v9, 0x70

    const/4 v1, 0x1

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    invoke-static/range {v0 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
