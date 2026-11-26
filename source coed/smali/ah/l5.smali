###### Class ah.l5 (ah.l5)
.class public final synthetic Lah/l5;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lfg/c;Lah/q5;)V
    .registers 3

    const/4 p2, 0x0

    iput p2, p0, Lah/l5;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/l5;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/l5;->a:I

    iput-object p1, p0, Lah/l5;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 18

    move-object/from16 v1, p0

    iget v0, v1, Lah/l5;->a:I

    const/4 v2, 0x4

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, v1, Lah/l5;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_320

    check-cast v9, Lwh/k0;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Lwh/k0$b;

    invoke-direct {v0, v9}, Lwh/k0$b;-><init>(Lwh/k0;)V

    cmp-long v6, v2, v4

    if-gtz v6, :cond_33

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3e

    :cond_33
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_41
    check-cast v9, Lvh/r0;

    invoke-virtual {v9}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_49
    check-cast v9, Loh/k4;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->z4:Lkg/g3;

    invoke-virtual {v2, v6}, Lkg/g3;->l(Z)Z

    move-result v3

    xor-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v9, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0, v7}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_63
    check-cast v9, Loh/d4;

    iget-object v0, v9, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_6a

    move-object v0, v8

    :cond_6a
    const/4 v2, 0x6

    invoke-static {v9, v0, v8, v2}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_71
    check-cast v9, Ljh/j;

    new-instance v0, Lkg/v1;

    const/16 v2, 0x1d

    invoke-direct {v0, v2}, Lkg/v1;-><init>(I)V

    invoke-static {v9, v0}, Loh/u3;->c(Ljh/j;Lpc/l;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_83
    check-cast v9, Loh/l1;

    iget-object v0, v9, Loh/l1;->a:Llh/e;

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v9, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_8f
    check-cast v9, Lng/e;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v8}, Lah/p2;->n(Lng/e;Ljava/lang/Integer;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_a1
    check-cast v9, Log/a0$a;

    iget-object v0, v9, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_a8

    goto :goto_da

    :cond_a8
    iget-object v4, v9, Log/a0$a;->i:Ljava/lang/String;

    if-nez v4, :cond_b5

    const-wide v4, 0x5b7000000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_b5
    const-wide v5, 0x5b7800000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, v8}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    invoke-static {v2, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x5b8500000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v8

    :goto_da
    return-object v8

    :pswitch_db
    check-cast v9, Lnh/d0;

    iget-object v0, v9, Lnh/d0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v0, :cond_e6

    goto :goto_e7

    :cond_e6
    move-object v0, v8

    :goto_e7
    invoke-virtual {v0, v8}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    iget-object v0, v9, Lnh/d0;->a:Lnh/u;

    sget-object v2, Lkg/e3;->P:Lkg/e3;

    invoke-virtual {v0, v2}, Lnh/u;->j(Lkg/e3;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f4
    check-cast v9, Lnh/o;

    iget-object v0, v9, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0, v7}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_fe
    check-cast v9, Lmg/h;

    iget-object v0, v9, Lmg/h;->a:Landroid/app/Activity;

    new-instance v2, Lmg/n;

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lmg/n;-><init>(ZZZZZI)V

    invoke-virtual {v9, v0, v2}, Lmg/h;->b(Landroid/app/Activity;Lmg/n;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_114
    check-cast v9, Lng/c;

    new-instance v0, Lcc/j;

    invoke-direct {v0, v9, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :pswitch_11c
    check-cast v9, Lstudio/scillarium/ottnavigator/i;

    iget-object v0, v9, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->h()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_126
    check-cast v9, Lstudio/scillarium/ottnavigator/f;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v9, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-static {v0}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object v0

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :pswitch_13e
    check-cast v9, Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    new-instance v0, Llh/e;

    invoke-direct {v0, v9}, Llh/e;-><init>(Landroid/app/Activity;)V

    return-object v0

    :pswitch_148
    check-cast v9, Lstudio/scillarium/ottnavigator/b;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {v7, v8}, Lvh/y0;->a(ZLjg/u;)V

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v0

    sget-object v10, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v10, Lvh/b0;->a:Lcc/n;

    invoke-static {v0}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lxh/b;->c(Ljava/lang/String;)V

    sget-boolean v10, Lkg/a;->f:Z

    if-eqz v10, :cond_1a8

    sget-object v10, Lbg/f;->a:Lbg/f;

    if-eqz v0, :cond_16b

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_16c

    :cond_16b
    const/4 v0, 0x0

    :goto_16c
    const/16 v10, 0x24

    invoke-static {v10}, La4/c;->e(I)V

    int-to-long v11, v0

    const-wide v13, 0xffffffffL

    and-long/2addr v11, v13

    cmp-long v0, v11, v4

    if-ltz v0, :cond_184

    invoke-static {v10}, La4/c;->e(I)V

    invoke-static {v11, v12, v10}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    goto :goto_1a6

    :cond_184
    ushr-long v4, v11, v6

    int-to-long v13, v10

    div-long/2addr v4, v13

    shl-long/2addr v4, v6

    mul-long v15, v4, v13

    sub-long/2addr v11, v15

    cmp-long v0, v11, v13

    if-ltz v0, :cond_194

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x1

    add-long/2addr v4, v13

    :cond_194
    invoke-static {v10}, La4/c;->e(I)V

    invoke-static {v4, v5, v10}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10}, La4/c;->e(I)V

    invoke-static {v11, v12, v10}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1a6
    sput-object v0, Lbg/f;->e:Ljava/lang/String;

    :cond_1a8
    sget-object v0, Lkg/g3;->x:Lkg/g3;

    invoke-virtual {v0, v6}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_218

    :try_start_1b0
    new-instance v0, Lvh/u0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v4, Lvh/s0;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-static {v4}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    const-wide v4, 0xafb00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v4

    if-eqz v4, :cond_1f0

    new-array v5, v6, [Lvh/u0;

    aput-object v0, v5, v7

    check-cast v5, [Ljavax/net/ssl/TrustManager;

    new-instance v10, Ljava/security/SecureRandom;

    invoke-direct {v10}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v4, v8, v5, v10}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-virtual {v4}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v5

    invoke-static {v5}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    sget-object v5, Lbg/f;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v10, Lah/m3;

    const/16 v11, 0xb

    invoke-direct {v10, v11, v4, v0}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f0

    :catch_1ee
    move-exception v0

    goto :goto_215

    :cond_1f0
    :goto_1f0
    const-wide v4, 0xaff00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v4

    if-eqz v4, :cond_218

    new-array v5, v6, [Lvh/u0;

    aput-object v0, v5, v7

    check-cast v5, [Ljavax/net/ssl/TrustManager;

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v4, v8, v5, v0}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-virtual {v4}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-static {v0}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    :try_end_214
    .catch Ljava/lang/Exception; {:try_start_1b0 .. :try_end_214} :catch_1ee

    goto :goto_218

    :goto_215
    invoke-static {v0, v8}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_218
    :goto_218
    const-wide v4, 0xb0300000000L

    :try_start_21d
    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0xb1c00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0xb2200000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0xb4400000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/security/Security;->setProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_242
    .catch Ljava/lang/Exception; {:try_start_21d .. :try_end_242} :catch_243

    goto :goto_247

    :catch_243
    move-exception v0

    invoke-static {v0, v8}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_247
    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/i4;

    const/4 v4, 0x2

    invoke-direct {v3, v9, v4}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    iget-object v0, v9, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    if-eqz v0, :cond_259

    invoke-virtual {v0}, Ldh/j;->f()V

    :cond_259
    invoke-static {v9}, Log/j;->a(Landroid/content/Context;)V

    sget-object v0, Lkg/f3;->c:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v0

    sget-object v3, Lag/g0;->c:Lcc/n;

    int-to-long v3, v0

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    long-to-double v5, v5

    mul-double v7, v7, v5

    double-to-long v5, v7

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v0, v3, v5

    if-gez v0, :cond_284

    goto :goto_28e

    :cond_284
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lah/o5;

    invoke-direct {v0, v2}, Lah/o5;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :goto_28e
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lah/f;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Lah/f;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_29c
    check-cast v9, Lg3/a;

    sget-object v0, Lokhttp3/CacheControl;->Companion:Lokhttp3/CacheControl$Companion;

    iget-object v2, v9, Lg3/a;->f:Lokhttp3/Headers;

    invoke-virtual {v0, v2}, Lokhttp3/CacheControl$Companion;->parse(Lokhttp3/Headers;)Lokhttp3/CacheControl;

    move-result-object v0

    return-object v0

    :pswitch_2a7
    check-cast v9, Lfg/c;

    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    sget-object v2, Lcg/l;->l:Lcg/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v8}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v2

    if-nez v2, :cond_2bb

    goto :goto_2c1

    :cond_2bb
    iget-object v2, v2, Lcg/w;->d:Lcg/r;

    check-cast v2, Lcg/t;

    if-nez v2, :cond_2c4

    :goto_2c1
    sget-object v2, Ldc/u;->a:Ldc/u;

    goto :goto_2c6

    :cond_2c4
    iget-object v2, v2, Lcg/t;->b:Ljava/util/List;

    :goto_2c6
    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2d1
    :goto_2d1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_302

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lfg/c;

    iget-object v6, v5, Lfg/c;->a:Ljava/lang/String;

    iget-object v7, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2fe

    iget v6, v5, Lfg/c;->j:I

    iget v7, v9, Lfg/c;->j:I

    if-ne v6, v7, :cond_2fe

    iget v6, v5, Lfg/c;->k:I

    iget v7, v9, Lfg/c;->k:I

    if-ne v6, v7, :cond_2fe

    iget-object v5, v5, Lfg/c;->l:Ljava/lang/String;

    iget-object v6, v9, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2d1

    :cond_2fe
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d1

    :cond_302
    invoke-static {v3, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    const/16 v2, 0x32

    invoke-static {v0, v2}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    sget-object v2, Lcg/l;->l:Lcg/l;

    new-instance v3, Lcg/w;

    new-instance v4, Lcg/t;

    invoke-direct {v4, v0}, Lcg/t;-><init>(Ljava/util/List;)V

    const/4 v0, 0x7

    invoke-direct {v3, v8, v8, v4, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v2, v3}, Lcg/l;->a(Lcg/w;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_320
    .packed-switch 0x0
        :pswitch_2a7
        :pswitch_29c
        :pswitch_148
        :pswitch_13e
        :pswitch_126
        :pswitch_11c
        :pswitch_114
        :pswitch_fe
        :pswitch_f4
        :pswitch_db
        :pswitch_a1
        :pswitch_8f
        :pswitch_83
        :pswitch_71
        :pswitch_63
        :pswitch_49
        :pswitch_41
    .end packed-switch
.end method
