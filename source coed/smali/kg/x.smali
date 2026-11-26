###### Class kg.x (kg.x)
.class public final synthetic Lkg/x;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;I)V
    .registers 3

    iput p2, p0, Lkg/x;->a:I

    iput-object p1, p0, Lkg/x;->b:Lkg/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lkg/x;->a:I

    packed-switch v0, :pswitch_data_2a

    iget-object v0, p0, Lkg/x;->b:Lkg/k;

    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->n4:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v3

    xor-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, p0, Lkg/x;->b:Lkg/k;

    invoke-static {v0}, Lkg/d0;->b(Lkg/k;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
