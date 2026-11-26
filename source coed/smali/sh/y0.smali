###### Class sh.y0 (sh.y0)
.class public final synthetic Lsh/y0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/y0;->a:I

    iput-object p1, p0, Lsh/y0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lsh/y0;->a:I

    iget-object v1, p0, Lsh/y0;->b:Lsh/q1;

    packed-switch v0, :pswitch_data_44

    invoke-virtual {v1}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130326

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0, v2}, Lsh/q1;->C(ILjava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_21
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    iget-object v2, v1, Lsh/q1;->e:Lnh/u;

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    const/4 v4, 0x6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v5}, Lah/p2;->n(Lng/e;Ljava/lang/Integer;)V

    new-instance v0, Lch/g;

    const/4 v3, 0x7

    invoke-direct {v0, v1, v3}, Lch/g;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v2, v0}, Log/i0$a;->c(ILnh/u;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_21
        :pswitch_d
    .end packed-switch
.end method
