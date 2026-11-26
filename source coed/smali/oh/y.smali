###### Class oh.y (oh.y)
.class public final synthetic Loh/y;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/b0;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Loh/b0;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Loh/y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/y;->c:Landroid/app/Activity;

    iput-object p2, p0, Loh/y;->b:Loh/b0;

    return-void
.end method

.method public synthetic constructor <init>(Loh/b0;Landroid/app/Activity;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Loh/y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/y;->b:Loh/b0;

    iput-object p2, p0, Loh/y;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Loh/y;->a:I

    packed-switch v0, :pswitch_data_28

    iget-object v0, p0, Loh/y;->b:Loh/b0;

    iget-object v1, p0, Loh/y;->c:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f
    new-instance v1, Loh/n1;

    new-instance v5, Lah/w0;

    const/4 v0, 0x2

    iget-object v2, p0, Loh/y;->b:Loh/b0;

    move-object v3, v2

    iget-object v2, p0, Loh/y;->c:Landroid/app/Activity;

    invoke-direct {v5, v0, v3, v2}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x0

    const/16 v7, 0x26

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v7}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
