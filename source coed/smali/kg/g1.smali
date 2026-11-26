###### Class kg.g1 (kg.g1)
.class public final synthetic Lkg/g1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;I)V
    .registers 3

    iput p2, p0, Lkg/g1;->a:I

    iput-object p1, p0, Lkg/g1;->b:Lkg/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lkg/g1;->a:I

    packed-switch v0, :pswitch_data_2e

    iget-object v0, p0, Lkg/g1;->b:Lkg/k;

    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11
    sget-object v0, Lkg/f3;->F:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    iget-object v0, p0, Lkg/g1;->b:Lkg/k;

    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_2c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x0

    :goto_2d
    return-object v0

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
