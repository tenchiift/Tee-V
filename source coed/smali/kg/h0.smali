###### Class kg.h0 (kg.h0)
.class public final synthetic Lkg/h0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lkg/h0;->a:I

    iput-object p1, p0, Lkg/h0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/h0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/h0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lkg/h0;->a:I

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_108

    iget-object v0, p0, Lkg/h0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lkg/h0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v6, p0, Lkg/h0;->d:Ljava/lang/Object;

    check-cast v6, Lhh/i;

    sget-object v7, Lwh/a;->a:Lwh/t0;

    if-eqz v7, :cond_7d

    iget-object v7, v7, Lwh/t0;->a:Ljava/lang/String;

    if-nez v7, :cond_1e

    goto :goto_7d

    :cond_1e
    new-instance v8, Lzf/a;

    sget-object v9, Lxa/j;->a:[Ljava/lang/String;

    const-wide v10, 0x2e900000000L

    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x2f100000000L

    invoke-static {v11, v12, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2f800000000L

    invoke-static {v12, v13, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcc/j;

    invoke-direct {v13, v12, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v7, 0x2

    const/4 v12, 0x0

    const-wide v3, 0x30000000000L

    invoke-static {v3, v4, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, v13

    const/4 v3, 0x0

    const-wide v12, 0x30400000000L

    invoke-static {v12, v13, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v12, Lcc/j;

    invoke-direct {v12, v9, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    new-array v1, v1, [Lcc/j;

    aput-object v0, v1, v3

    aput-object v4, v1, v5

    aput-object v12, v1, v7

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    invoke-direct {v8, v10, v11, v0, v5}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v0, Lah/b0;

    invoke-direct {v0, v6, v2}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v8}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_7f

    :cond_7d
    :goto_7d
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_7f
    return-object v0

    :pswitch_80
    const/4 v3, 0x0

    iget-object v0, p0, Lkg/h0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/r2;

    iget-object v1, p0, Lkg/h0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lkg/h0;->d:Ljava/lang/Object;

    check-cast v2, Lsh/r2$c;

    iget-object v4, v0, Lsh/r2;->h:Lsh/r2$c;

    iput-object v1, v4, Lsh/r2$c;->d:Ljava/lang/String;

    iget-object v4, v4, Lsh/r2$c;->e:Landroid/widget/TextView;

    iget-object v2, v2, Lsh/r2$c;->d:Ljava/lang/String;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const/4 v12, 0x0

    invoke-virtual {v0, v1, v12}, Lsh/r2;->d(Ljava/util/List;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_a3
    const/4 v7, 0x2

    iget-object v0, p0, Lkg/h0;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    iget-object v2, p0, Lkg/h0;->c:Ljava/lang/Object;

    check-cast v2, Landroid/app/Activity;

    iget-object v3, p0, Lkg/h0;->d:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    new-instance v4, Lsh/a3;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v8, 0x7f130136

    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0xe

    const/4 v12, 0x0

    invoke-direct {v4, v6, v12, v1, v8}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v6, v0, Lng/e;->c:Ljava/lang/String;

    invoke-static {v4, v6, v7}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v6, Lgh/g;

    invoke-direct {v6, v5, v0, v3}, Lgh/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v2, v1, v6}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d5
    iget-object v0, p0, Lkg/h0;->b:Ljava/lang/Object;

    check-cast v0, Lkg/k;

    iget-object v3, p0, Lkg/h0;->c:Ljava/lang/Object;

    check-cast v3, Lkg/z0;

    iget-object v4, p0, Lkg/h0;->d:Ljava/lang/Object;

    check-cast v4, Lkg/z0;

    iget-object v5, v0, Lkg/k;->a:Landroid/app/Activity;

    const-wide v6, 0x180a00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v6, Lkg/v0;->d:Lwh/n0;

    if-eqz v6, :cond_f5

    invoke-virtual {v6, v5}, Lwh/n0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_105

    :cond_f5
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v5

    invoke-virtual {v5}, Ldh/j;->b()I

    sget-object v5, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    invoke-static {v0, v3, v4, v1, v2}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_105
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_108
    .packed-switch 0x0
        :pswitch_d5
        :pswitch_a3
        :pswitch_80
    .end packed-switch
.end method
