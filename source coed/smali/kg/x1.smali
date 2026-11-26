###### Class kg.x1 (kg.x1)
.class public final synthetic Lkg/x1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/x1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lkg/x1;->a:I

    const/16 v1, 0x2f

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_228

    check-cast p1, Log/a0$a;

    const-wide v0, 0x5b6e00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/x;

    new-instance v1, Lah/p1;

    const/4 v2, 0x4

    invoke-direct {v1, p1, v2}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    const/4 p1, 0x7

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object v0

    :pswitch_23
    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object p1, Lstudio/scillarium/ottnavigator/c$b;->j:Lstudio/scillarium/ottnavigator/c$b;

    iget-boolean p1, p1, Lstudio/scillarium/ottnavigator/c$b;->c:Z

    if-nez p1, :cond_2c

    goto :goto_6d

    :cond_2c
    sget p1, Ljg/a;->b:I

    const/16 v0, 0x80

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_6d

    sget-object p1, Lkg/g3;->H1:Lkg/g3;

    invoke-virtual {p1, v3}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_3c

    goto :goto_6d

    :cond_3c
    sget-object p1, Lkg/g3;->I1:Lkg/g3;

    invoke-virtual {p1, v3}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_45

    goto :goto_6d

    :cond_45
    sget-object p1, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz p1, :cond_4e

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_5a

    :cond_4e
    sget-object p1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p1, v3}, Lkg/g3;->l(Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_5a
    if-eqz p1, :cond_5d

    goto :goto_6d

    :cond_5d
    sget-boolean p1, Lkg/a;->j:Z

    if-nez p1, :cond_62

    goto :goto_6d

    :cond_62
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->h:Lah/d5;

    invoke-virtual {p1}, Lah/d5;->v()Z

    move-result v2

    :cond_6d
    :goto_6d
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_72
    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    iget-object v1, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->a:Ljava/lang/String;

    iget-object v4, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    if-nez v4, :cond_86

    const-wide v4, 0x69fb00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_a1

    :cond_86
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_98

    const-wide v4, 0x69fd00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_a1

    :cond_98
    const-wide v4, 0x69ff00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_a1
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->c:Ljava/lang/Integer;

    if-nez p1, :cond_ae

    const-wide v5, 0x6a0100000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_ae
    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v2

    aput-object v4, v5, v3

    const/4 v1, 0x2

    aput-object p1, v5, v1

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    const-wide v2, 0x6a0300000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/16 v6, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_d2
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x26

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_dc
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13052e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_ec
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->d:Z

    xor-int/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_f6
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x49

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_100
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304f0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_110
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13050c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_120
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_127
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130424

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_137
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_13e
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304a1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_14e
    check-cast p1, Lkg/k;

    const-wide v0, 0xb9fc00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-boolean p1, Lkg/v0$a;->o:Z

    if-eqz p1, :cond_165

    sget-boolean p1, Lkg/v0$a;->p:Z

    if-eqz p1, :cond_165

    const/4 v2, 0x1

    :cond_165
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_16a
    check-cast p1, Lkg/k;

    sget-object p1, Lah/x3;->a:Lcc/n;

    const-wide/16 v0, 0x0

    sput-wide v0, Lah/x3;->e:J

    sput-wide v0, Lah/x3;->f:J

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_177
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302c3

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_187
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_18f
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->B1:Lkg/g3;

    invoke-virtual {p1, v3}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_1a2

    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result p1

    if-eqz p1, :cond_1a2

    const/4 v2, 0x1

    :cond_1a2
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1a7
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_1ae
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1b6
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_1bd
    check-cast p1, Lkg/k;

    const-string p1, "\ud83c\udd97 OK"

    return-object p1

    :pswitch_1c2
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1ca
    check-cast p1, Lkg/k;

    const-wide v0, 0x866900000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x5e7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1dd
    check-cast p1, Lkg/k;

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    invoke-static {v0, p1}, Lah/b3;->h(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1eb
    check-cast p1, Lkg/k;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    return-object p1

    :pswitch_1f5
    check-cast p1, Lkg/k;

    const/16 p1, 0x6c5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1fe
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13010e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_20e
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304a3

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_21e
    check-cast p1, Lkg/k;

    const/16 p1, 0x754

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_228
    .packed-switch 0x0
        :pswitch_21e
        :pswitch_20e
        :pswitch_1fe
        :pswitch_1f5
        :pswitch_1eb
        :pswitch_1dd
        :pswitch_1ca
        :pswitch_1c2
        :pswitch_1bd
        :pswitch_1b6
        :pswitch_1ae
        :pswitch_1a7
        :pswitch_18f
        :pswitch_187
        :pswitch_177
        :pswitch_16a
        :pswitch_14e
        :pswitch_13e
        :pswitch_137
        :pswitch_127
        :pswitch_120
        :pswitch_110
        :pswitch_100
        :pswitch_f6
        :pswitch_ec
        :pswitch_dc
        :pswitch_d2
        :pswitch_72
        :pswitch_23
    .end packed-switch
.end method
