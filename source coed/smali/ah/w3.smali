###### Class ah.w3 (ah.w3)
.class public final synthetic Lah/w3;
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

    iput p1, p0, Lah/w3;->a:I

    iput-object p2, p0, Lah/w3;->b:Landroid/app/Activity;

    iput-object p3, p0, Lah/w3;->c:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lah/w3;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lah/w3;->c:Lpc/a;

    const/16 v1, 0xc

    iget-object v2, p0, Lah/w3;->b:Landroid/app/Activity;

    invoke-static {v1, v2, v0}, Lsh/f2;->b(ILandroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11
    iget-object v0, p0, Lah/w3;->c:Lpc/a;

    const/4 v1, 0x1

    iget-object v2, p0, Lah/w3;->b:Landroid/app/Activity;

    invoke-static {v1, v2, v0}, Lah/x3;->g(ILandroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
