###### Class kg.c0 (kg.c0)
.class public final synthetic Lkg/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;I)V
    .registers 3

    iput p2, p0, Lkg/c0;->a:I

    iput-object p1, p0, Lkg/c0;->b:Lkg/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget v0, p0, Lkg/c0;->a:I

    packed-switch v0, :pswitch_data_16

    iget-object v0, p0, Lkg/c0;->b:Lkg/k;

    invoke-static {v0}, Lkg/n1;->a(Lkg/k;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d
    iget-object v0, p0, Lkg/c0;->b:Lkg/k;

    invoke-static {v0}, Lkg/d0;->b(Lkg/k;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
