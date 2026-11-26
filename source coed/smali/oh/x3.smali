###### Class oh.x3 (oh.x3)
.class public final synthetic Loh/x3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/d4;


# direct methods
.method public synthetic constructor <init>(Loh/d4;I)V
    .registers 3

    iput p2, p0, Loh/x3;->a:I

    iput-object p1, p0, Loh/x3;->b:Loh/d4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Loh/x3;->a:I

    packed-switch v0, :pswitch_data_24

    iget-object v0, p0, Loh/x3;->b:Loh/d4;

    iget-object v1, v0, Loh/d4;->l0:Ljh/j;

    const/4 v2, 0x0

    if-nez v1, :cond_d

    move-object v1, v2

    :cond_d
    const/4 v3, 0x6

    invoke-static {v0, v1, v2, v3}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14
    iget-object v0, p0, Loh/x3;->b:Loh/d4;

    iget-object v1, v0, Loh/d4;->l0:Ljh/j;

    const/4 v2, 0x0

    if-nez v1, :cond_1c

    move-object v1, v2

    :cond_1c
    const/4 v3, 0x6

    invoke-static {v0, v1, v2, v3}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
