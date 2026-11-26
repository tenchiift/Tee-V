###### Class oh.l0 (oh.l0)
.class public final synthetic Loh/l0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lng/e;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lng/e;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Loh/l0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/l0;->b:Landroid/app/Activity;

    iput-object p2, p0, Loh/l0;->c:Lng/e;

    return-void
.end method

.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Loh/l0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/l0;->c:Lng/e;

    iput-object p2, p0, Loh/l0;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Loh/l0;->a:I

    packed-switch v0, :pswitch_data_5e

    new-instance v0, Lah/u1;

    const/16 v1, 0x8

    iget-object v2, p0, Loh/l0;->c:Lng/e;

    invoke-direct {v0, v2, v1}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    sget-object v1, Lkg/g3;->Y:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_48

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_48

    sget-object v1, Lah/x3;->a:Lcc/n;

    const/4 v1, 0x2

    invoke-static {v1}, Lah/x3;->c(I)Z

    move-result v3

    if-eqz v3, :cond_48

    sget-boolean v3, Lvh/m1;->a:Z

    const v3, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    iget-object v5, p0, Loh/l0;->b:Landroid/app/Activity;

    invoke-static {v5, v3, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v3, Lng/a;

    invoke-direct {v3, v0, v2}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v5, v1, v2, v3}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_4b

    :cond_48
    invoke-virtual {v0}, Lah/u1;->invoke()Ljava/lang/Object;

    :goto_4b
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4e
    const/4 v5, 0x0

    const/16 v6, 0x1c

    iget-object v1, p0, Loh/l0;->c:Lng/e;

    iget-object v2, p0, Loh/l0;->b:Landroid/app/Activity;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_5e
    .packed-switch 0x0
        :pswitch_4e
    .end packed-switch
.end method
