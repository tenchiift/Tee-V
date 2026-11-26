###### Class oh.t0 (oh.t0)
.class public final synthetic Loh/t0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lng/e;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lng/e;I)V
    .registers 4

    iput p3, p0, Loh/t0;->a:I

    iput-object p1, p0, Loh/t0;->b:Landroid/app/Activity;

    iput-object p2, p0, Loh/t0;->c:Lng/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Loh/t0;->a:I

    iget-object v1, p0, Loh/t0;->c:Lng/e;

    iget-object v2, p0, Loh/t0;->b:Landroid/app/Activity;

    packed-switch v0, :pswitch_data_56

    new-instance v0, Lig/a;

    const/4 v3, 0x4

    invoke-direct {v0, v3, v1, v2}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lkg/g3;->Y:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_47

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_47

    sget-object v1, Lah/x3;->a:Lcc/n;

    const/4 v1, 0x2

    invoke-static {v1}, Lah/x3;->c(I)Z

    move-result v4

    if-eqz v4, :cond_47

    sget-boolean v4, Lvh/m1;->a:Z

    const v4, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v4, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v4, Lng/a;

    invoke-direct {v4, v0, v3}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v2, v1, v3, v4}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_4a

    :cond_47
    invoke-virtual {v0}, Lig/a;->invoke()Ljava/lang/Object;

    :goto_4a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4d
    new-instance v0, Loh/i1;

    invoke-direct {v0, v2, v1}, Loh/i1;-><init>(Landroid/app/Activity;Lng/e;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_4d
    .end packed-switch
.end method
