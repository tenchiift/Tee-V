###### Class oh.z2 (oh.z2)
.class public final synthetic Loh/z2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/h3;


# direct methods
.method public synthetic constructor <init>(Loh/h3;I)V
    .registers 3

    iput p2, p0, Loh/z2;->a:I

    iput-object p1, p0, Loh/z2;->b:Loh/h3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Loh/z2;->a:I

    iget-object v1, p0, Loh/z2;->b:Loh/h3;

    packed-switch v0, :pswitch_data_30

    invoke-virtual {v1}, Loh/h3;->r()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {v0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-wide v1, 0x762a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v1, 0x7f04027b

    invoke-static {v1, v0}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
