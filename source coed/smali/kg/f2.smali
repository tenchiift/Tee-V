###### Class kg.f2 (kg.f2)
.class public final synthetic Lkg/f2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/f2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lkg/f2;->a:I

    const/4 v1, 0x0

    const/16 v2, 0x2f

    const/4 v3, 0x1

    const/4 v4, 0x0

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v0, :pswitch_data_200

    check-cast p1, Log/a0$a;

    new-instance p1, Lvg/e1;

    const/16 v0, 0x3f

    invoke-direct {p1, v1, v0}, Lvg/e1;-><init>(Ljava/lang/String;I)V

    return-object p1

    :pswitch_16
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5c1200000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x5c1500000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, La4/b;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_37
    check-cast p1, Log/a0$a;

    const-wide v2, 0x5a8100000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/b0;

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v2, 0xe

    invoke-direct {p1, v0, v1, v1, v2}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object p1

    :pswitch_4e
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5ae300000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/x0;

    const-wide v0, 0x5ae600000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lvg/x0;-><init>(Ljava/lang/String;)V

    return-object p1

    :pswitch_67
    check-cast p1, Lcg/v$a;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, p1, Lcg/v$a;->f:Lfg/c;

    iget-object v1, v1, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v0, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v0

    if-nez v0, :cond_7b

    goto :goto_8b

    :cond_7b
    iget-boolean v1, v0, Lng/e;->k:Z

    if-eqz v1, :cond_8b

    invoke-virtual {v0}, Lng/e;->p()J

    move-result-wide v0

    iget-object p1, p1, Lcg/v$a;->f:Lfg/c;

    iget-wide v5, p1, Lfg/c;->g:J

    cmp-long p1, v0, v5

    if-lez p1, :cond_8c

    :cond_8b
    :goto_8b
    const/4 v3, 0x0

    :cond_8c
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_91
    check-cast p1, Lkg/k;

    const-wide v0, 0x659b00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130152

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x659f00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v0, 0x7f1304bf

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x65af00000000L

    invoke-static {v1, v2, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_c8
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/f3;->C:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->d()I

    move-result p1

    const/16 v0, -0x63

    if-ne p1, v0, :cond_d5

    goto :goto_d6

    :cond_d5
    const/4 v3, 0x0

    :goto_d6
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_db
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x22

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_e5
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1301e0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_f5
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x1b

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_ff
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130052

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_10f
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x30

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_119
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_120
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x32

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_12a
    check-cast p1, Lkg/k;

    const-wide v0, 0xbaa200000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lgg/a;

    const/16 v0, 0x43

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_13c
    check-cast p1, Lkg/k;

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v0, p1, Lstudio/scillarium/ottnavigator/StudioActivity;

    if-eqz v0, :cond_149

    check-cast p1, Lstudio/scillarium/ottnavigator/StudioActivity;

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    :cond_149
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_14c
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130462

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_15c
    check-cast p1, Lkg/k;

    const-string p1, "\ud83d\udd07 Mute"

    return-object p1

    :pswitch_161
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_168
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_16f
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_176
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v2}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_17e
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v2}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_186
    check-cast p1, Lkg/k;

    const-string p1, "\u23e9 FF"

    return-object p1

    :pswitch_18b
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v2}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_193
    check-cast p1, Lkg/k;

    const-wide v0, 0x85f700000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130037

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x85fb00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_1b3
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13012f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1c3
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object p1

    iget-boolean p1, p1, Ldh/j;->a:Z

    if-nez p1, :cond_1d0

    goto :goto_1d9

    :cond_1d0
    sget-boolean p1, Lvf/a;->b:Z

    if-nez p1, :cond_1d5

    goto :goto_1d9

    :cond_1d5
    sget-boolean p1, Lstudio/scillarium/ottnavigator/a;->e:Z

    if-eqz p1, :cond_1da

    :goto_1d9
    const/4 v3, 0x0

    :cond_1da
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1df
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304c4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1ef
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1303f2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_200
    .packed-switch 0x0
        :pswitch_1ef
        :pswitch_1df
        :pswitch_1c3
        :pswitch_1b3
        :pswitch_193
        :pswitch_18b
        :pswitch_186
        :pswitch_17e
        :pswitch_176
        :pswitch_16f
        :pswitch_168
        :pswitch_161
        :pswitch_15c
        :pswitch_14c
        :pswitch_13c
        :pswitch_12a
        :pswitch_120
        :pswitch_119
        :pswitch_10f
        :pswitch_ff
        :pswitch_f5
        :pswitch_e5
        :pswitch_db
        :pswitch_c8
        :pswitch_91
        :pswitch_67
        :pswitch_4e
        :pswitch_37
        :pswitch_16
    .end packed-switch
.end method
