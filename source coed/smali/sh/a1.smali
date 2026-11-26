###### Class sh.a1 (sh.a1)
.class public final synthetic Lsh/a1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/a1;->a:I

    iput-object p1, p0, Lsh/a1;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lsh/a1;->a:I

    const/4 v1, 0x3

    iget-object v2, p0, Lsh/a1;->b:Lsh/q1;

    packed-switch v0, :pswitch_data_44

    invoke-virtual {v2}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f130327

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v0, v3}, Lsh/q1;->C(ILjava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_22
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    iget-object v3, v2, Lsh/q1;->e:Lnh/u;

    iget-object v4, v3, Lnh/u;->b:Lng/e;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v5}, Lah/p2;->n(Lng/e;Ljava/lang/Integer;)V

    new-instance v0, Ljh/e;

    const/4 v4, 0x5

    invoke-direct {v0, v2, v4}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v3, v0}, Log/i0$a;->c(ILnh/u;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_22
        :pswitch_e
    .end packed-switch
.end method
