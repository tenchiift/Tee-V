###### Class cg.i (cg.i)
.class public final synthetic Lcg/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lcg/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lcg/i;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_272

    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130403

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_17
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130491

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_27
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300c4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_37
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13012d

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_47
    check-cast p1, Lkg/k;

    const-string p1, "Chromecast"

    return-object p1

    :pswitch_4c
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300d8

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_5c
    check-cast p1, Lkg/k;

    const/16 p1, 0x18e

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_65
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->r1:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->l(Z)Z

    move-result p1

    sput-boolean p1, Lvh/c0;->a:Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_72
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130150

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_82
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130485

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_92
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1301f2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_a2
    check-cast p1, Lkg/k;

    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_af
    check-cast p1, Lkg/k;

    sget-boolean p1, Lkg/a;->a:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_b8
    check-cast p1, Lkg/k;

    sget-object v0, Log/a0;->c:Ljava/util/List;

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/a0$a;

    if-eqz v0, :cond_d0

    new-instance v2, Lsh/a;

    const/16 v3, 0xc

    invoke-direct {v2, v0, v1, v1, v3}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v2, p1}, Lsh/a;->m(Landroid/app/Activity;)V

    :cond_d0
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_d3
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304ca

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_e3
    check-cast p1, Lkg/k;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0x882100000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300ca

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x882500000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v1, 0x7f1300cb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x883500000000L

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string p1, ", "

    invoke-static {v0, p1, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_11e
    check-cast p1, Lkg/k;

    const-wide v0, 0x89a700000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_135
    check-cast p1, Lkg/k;

    const-wide v0, 0x872000000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->k()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v0, v3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x19d4099f116L

    sub-long/2addr v0, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v2

    div-long/2addr v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " released "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " days ago"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_184
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1303a2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_194
    check-cast p1, Lkg/k;

    const/16 p1, 0x8fe

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_19d
    check-cast p1, Lkg/k;

    const/16 p1, 0x4ab

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1a6
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13039e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v1, ""

    invoke-direct {v0, v1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, Lcc/j;

    const-string v1, "sd"

    const-string v3, "SD (480p)"

    invoke-direct {p1, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/j;

    const-string v3, "hd"

    const-string v4, "HD (720p)"

    invoke-direct {v1, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lcc/j;

    const-string v4, "fhd"

    const-string v5, "Full HD (1080p)"

    invoke-direct {v3, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Lcc/j;

    const-string v5, "4k"

    const-string v6, "4K (1440p, 2160p, 4320p)"

    invoke-direct {v4, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x5

    new-array v5, v5, [Lcc/j;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    aput-object p1, v5, v2

    const/4 p1, 0x2

    aput-object v1, v5, p1

    const/4 p1, 0x3

    aput-object v3, v5, p1

    const/4 p1, 0x4

    aput-object v4, v5, p1

    invoke-static {v5}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_1f6
    check-cast p1, Lkg/k;

    sget-object p1, Lhg/b;->a:Lcc/n;

    sget-object p1, Lhg/b;->f:Lorg/videolan/libvlc/LibVLC;

    if-eqz p1, :cond_201

    invoke-virtual {p1}, Lorg/videolan/libvlc/LibVLC;->release()V

    :cond_201
    sput-object v1, Lhg/b;->f:Lorg/videolan/libvlc/LibVLC;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_206
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300ad

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_216
    check-cast p1, Lkg/k;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0xb85900000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130062

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0xb85d00000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_238
    check-cast p1, Lkg/k;

    const-wide v0, 0xb92a00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x24c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_24b
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300ed

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_25b
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->h:Z

    xor-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_265
    check-cast p1, Ljava/lang/String;

    return-object p1

    :pswitch_268
    check-cast p1, Lcg/l;

    iget-boolean p1, p1, Lcg/l;->b:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_272
    .packed-switch 0x0
        :pswitch_268
        :pswitch_265
        :pswitch_25b
        :pswitch_24b
        :pswitch_238
        :pswitch_216
        :pswitch_206
        :pswitch_1f6
        :pswitch_1a6
        :pswitch_19d
        :pswitch_194
        :pswitch_184
        :pswitch_135
        :pswitch_11e
        :pswitch_e3
        :pswitch_d3
        :pswitch_b8
        :pswitch_af
        :pswitch_a2
        :pswitch_92
        :pswitch_82
        :pswitch_72
        :pswitch_65
        :pswitch_5c
        :pswitch_4c
        :pswitch_47
        :pswitch_37
        :pswitch_27
        :pswitch_17
    .end packed-switch
.end method
