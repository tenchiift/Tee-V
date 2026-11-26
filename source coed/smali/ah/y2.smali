###### Class ah.y2 (ah.y2)
.class public final synthetic Lah/y2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lpc/a;)V
    .registers 4

    iput p1, p0, Lah/y2;->a:I

    iput-object p2, p0, Lah/y2;->b:Landroid/app/Activity;

    iput-object p3, p0, Lah/y2;->c:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lah/y2;->a:I

    iget-object v1, p0, Lah/y2;->c:Lpc/a;

    iget-object v2, p0, Lah/y2;->b:Landroid/app/Activity;

    packed-switch v0, :pswitch_data_40

    const/16 v0, 0xc

    invoke-static {v0, v2, v1}, Lsh/f2;->b(ILandroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11
    new-instance v0, Ldg/a;

    sget-object v3, Lsc/d;->a:Lsc/d$a;

    new-instance v4, Luc/f;

    const/4 v5, 0x1

    const/16 v6, 0x270f

    invoke-direct {v4, v5, v6, v5}, Luc/d;-><init>(III)V

    invoke-static {v3, v4}, Lh3/k;->c(Lsc/d;Luc/f;)I

    move-result v4

    sget-object v5, Lvh/b0;->a:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-static {v5, v3}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v6, 0x1c

    invoke-direct {v0, v3, v4, v6, v5}, Ldg/a;-><init>(Ljava/lang/String;IIZ)V

    sget-object v3, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Lah/b3;->e(Ldg/a;)V

    invoke-static {v2, v0, v1}, Lah/b3;->f(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
