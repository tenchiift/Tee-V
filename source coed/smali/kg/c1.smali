###### Class kg.c1 (kg.c1)
.class public final synthetic Lkg/c1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;I)V
    .registers 3

    iput p2, p0, Lkg/c1;->a:I

    iput-object p1, p0, Lkg/c1;->b:Lkg/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget v0, p0, Lkg/c1;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object v0, p0, Lkg/c1;->b:Lkg/k;

    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11
    iget-object v0, p0, Lkg/c1;->b:Lkg/k;

    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_1a

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
