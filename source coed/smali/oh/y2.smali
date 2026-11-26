###### Class oh.y2 (oh.y2)
.class public final synthetic Loh/y2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lpc/a;Lpc/a;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Loh/y2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Loh/y2;->c:Ljava/lang/Object;

    iput-object p1, p0, Loh/y2;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/y2;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Loh/y2;->a:I

    iput-object p1, p0, Loh/y2;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/y2;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/y2;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    iget v0, p0, Loh/y2;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    packed-switch v0, :pswitch_data_104

    iget-object v0, p0, Loh/y2;->b:Ljava/lang/Object;

    check-cast v0, Lwh/t0;

    iget-object v2, p0, Loh/y2;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Loh/y2;->d:Ljava/lang/Object;

    check-cast v3, Lwh/e;

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    iget v5, v0, Lwh/t0;->c:I

    iget v6, v0, Lwh/t0;->e:I

    sub-int/2addr v5, v6

    iget-object v0, v0, Lwh/t0;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v6, 0x10

    if-le v5, v0, :cond_5a

    new-instance v0, Lwh/b;

    const/4 v1, 0x0

    invoke-direct {v0, v3, v1}, Lwh/b;-><init>(Lwh/e;I)V

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    invoke-virtual {v0}, Lwh/b;->invoke()Ljava/lang/Object;

    goto :goto_7e

    :cond_38
    sget-object v1, Lwh/a;->a:Lwh/t0;

    new-instance v1, Lah/a1;

    invoke-direct {v1, v0, v6}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    const-wide v5, 0x1b600000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x1bd00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lah/z4;

    const/16 v3, 0x8

    invoke-direct {v0, v3, v2, v1}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    goto :goto_7e

    :cond_5a
    new-instance v0, Lsh/o;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v5, 0x7f130192

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v7, 0x7f400000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lah/u1;

    invoke-direct {v4, v3, v6}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1, v2, v4}, Lsh/o;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;)V

    iget-object v1, v3, Lwh/e;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/o;->m(Landroid/app/Activity;)V

    :goto_7e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_81
    iget-object v0, p0, Loh/y2;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Loh/y2;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v3, p0, Loh/y2;->d:Ljava/lang/Object;

    check-cast v3, Lhh/i;

    new-instance v4, Lkg/h0;

    invoke-direct {v4, v0, v1, v3, v2}, Lkg/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v4}, Lwh/a;->c(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_98
    iget-object v0, p0, Loh/y2;->c:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    iget-object v3, p0, Loh/y2;->b:Ljava/lang/Object;

    check-cast v3, Landroid/app/Activity;

    iget-object v4, p0, Loh/y2;->d:Ljava/lang/Object;

    check-cast v4, Lpc/a;

    if-eqz v0, :cond_a9

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_a9
    new-instance v0, Lsh/w;

    new-instance v5, Lth/a;

    new-instance v6, Lah/y2;

    const/4 v7, 0x1

    invoke-direct {v6, v7, v3, v4}, Lah/y2;-><init>(ILandroid/app/Activity;Lpc/a;)V

    invoke-direct {v5, v3, v6}, Lth/a;-><init>(Landroid/app/Activity;Lah/y2;)V

    new-instance v4, Lcom/unity3d/services/core/configuration/b;

    invoke-direct {v4, v3, v2}, Lcom/unity3d/services/core/configuration/b;-><init>(Ljava/lang/Object;I)V

    const/4 v2, 0x4

    invoke-direct {v0, v5, v4, v1, v2}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {v0, v3}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_c5
    iget-object v0, p0, Loh/y2;->b:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/app/Activity;

    iget-object v0, p0, Loh/y2;->c:Ljava/lang/Object;

    check-cast v0, Log/a0$a;

    iget-object v1, p0, Loh/y2;->d:Ljava/lang/Object;

    check-cast v1, Loh/h3;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13006a

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x76b400000000L

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v5, v0, Log/a0$a;->d:Ljava/lang/String;

    const-string v6, " "

    const-string v7, "?"

    invoke-static {v4, v6, v5, v7}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lah/z4;

    invoke-direct {v9, v2, v0, v1}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v10, 0x3c

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v10}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_104
    .packed-switch 0x0
        :pswitch_c5
        :pswitch_98
        :pswitch_81
    .end packed-switch
.end method
