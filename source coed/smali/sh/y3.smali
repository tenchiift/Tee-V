###### Class sh.y3 (sh.y3)
.class public final synthetic Lsh/y3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lsh/y3;->a:I

    iput-object p2, p0, Lsh/y3;->b:Ljava/lang/Object;

    iput-object p3, p0, Lsh/y3;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 15

    iget p1, p0, Lsh/y3;->a:I

    iget-object v0, p0, Lsh/y3;->c:Ljava/lang/Object;

    iget-object v1, p0, Lsh/y3;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_c0

    check-cast v1, Lth/h;

    iget-object p1, v1, Lth/o;->d:Lpc/l;

    check-cast v0, Lng/e;

    invoke-interface {p1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_13
    check-cast v1, Landroidx/fragment/app/FragmentActivity;

    check-cast v0, Lsh/i4;

    iget-object v2, v0, Lsh/i4;->e:Ljh/j;

    iget-boolean v4, v0, Lsh/i4;->f:Z

    const/4 v5, 0x0

    const/16 v6, 0x14

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    return-void

    :pswitch_23
    check-cast v1, Lsh/p3;

    iget-object p1, v1, Lsh/p3;->a:Landroid/app/Activity;

    check-cast v0, Lng/h;

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget-object v3, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-static {}, Lsh/p3$a;->a()V

    iget-object v3, v1, Lsh/p3;->n:Lcc/j;

    iget-object v4, v1, Lsh/p3;->e:Lpc/r;

    iget-object v5, v1, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Lng/e;

    if-nez v3, :cond_42

    goto/16 :goto_be

    :cond_42
    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v6

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    const-string v10, "archive_show"

    cmp-long v11, v6, v8

    if-gez v11, :cond_80

    sget-object v6, Lah/r0;->a:Lah/r0$b;

    invoke-virtual {v0}, Lng/h;->A()Lfg/c;

    move-result-object v0

    invoke-static {p1, v3, v0}, Lah/r0;->b(Landroid/app/Activity;Lng/e;Lfg/c;)Lcc/j;

    move-result-object p1

    if-eqz p1, :cond_be

    iget-object v0, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Lfg/c;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Lng/e;

    iget-object v3, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v10, v3}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_73

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    :cond_73
    iget-object v1, v1, Lsh/p3;->n:Lcc/j;

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    new-instance v3, Lng/h;

    invoke-direct {v3, v0}, Lng/h;-><init>(Lfg/c;)V

    invoke-interface {v4, v1, p1, v3, v2}, Lpc/r;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_be

    :cond_80
    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v8, v11

    cmp-long v11, v6, v8

    if-gez v11, :cond_b6

    iget-boolean p1, v3, Lng/e;->k:Z

    if-eqz p1, :cond_a7

    invoke-virtual {v0}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    invoke-static {v10, p1}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_9f

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    :cond_9f
    iget-object p1, v1, Lsh/p3;->n:Lcc/j;

    iget-object p1, p1, Lcc/j;->a:Ljava/lang/Object;

    invoke-interface {v4, p1, v3, v0, v2}, Lpc/r;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_be

    :cond_a7
    if-eqz v5, :cond_ac

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    :cond_ac
    iget-object p1, v1, Lsh/p3;->d:Lpc/p;

    iget-object v0, v1, Lsh/p3;->n:Lcc/j;

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    invoke-interface {p1, v0, v3}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_be

    :cond_b6
    new-instance v1, Lsh/r;

    invoke-direct {v1, v0, p1}, Lsh/r;-><init>(Lng/h;Landroid/app/Activity;)V

    invoke-virtual {v1}, Lsh/r;->a()V

    :cond_be
    :goto_be
    return-void

    nop

    :pswitch_data_c0
    .packed-switch 0x0
        :pswitch_23
        :pswitch_13
    .end packed-switch
.end method
