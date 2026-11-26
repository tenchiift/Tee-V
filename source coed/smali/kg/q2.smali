###### Class kg.q2 (kg.q2)
.class public final synthetic Lkg/q2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;I)V
    .registers 3

    iput p2, p0, Lkg/q2;->a:I

    iput-object p1, p0, Lkg/q2;->b:Lkg/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lkg/q2;->a:I

    iget-object v1, p0, Lkg/q2;->b:Lkg/k;

    packed-switch v0, :pswitch_data_30

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ldh/j;->d()Z

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1a

    const/4 v2, 0x1

    :cond_1a
    iput-boolean v2, v1, Lkg/k;->c:Z

    iget-object v0, v1, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_23

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_23
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_26
    iget-object v0, v1, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_2d

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_2d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_26
    .end packed-switch
.end method
