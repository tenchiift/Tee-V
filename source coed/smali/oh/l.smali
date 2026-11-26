###### Class oh.l (oh.l)
.class public final synthetic Loh/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;I)V
    .registers 3

    iput p2, p0, Loh/l;->a:I

    iput-object p1, p0, Loh/l;->b:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Loh/l;->a:I

    iget-object v1, p0, Loh/l;->b:Landroid/app/Activity;

    packed-switch v0, :pswitch_data_1c

    const/4 v0, 0x0

    invoke-static {v1, v0}, Lvh/m1;->t(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e
    sget-object v0, Lah/x3;->a:Lcc/n;

    new-instance v0, Lch/f;

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lch/f;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v0}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method
