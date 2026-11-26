###### Class fh.q (fh.q)
.class public final Lfh/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lfh/q;->a:I

    iput-object p1, p0, Lfh/q;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lfh/q;->a:I

    iget-object v1, p0, Lfh/q;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_20

    check-cast v1, Lwh/e;

    invoke-virtual {v1}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f
    sget-object v0, Lag/g0;->c:Lcc/n;

    new-instance v0, Lfh/p;

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lfh/p;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
