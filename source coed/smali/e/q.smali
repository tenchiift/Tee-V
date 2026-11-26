###### Class e.q (e.q)
.class public final Le/q;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Le/q;->a:I

    iput-object p1, p0, Le/q;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Le/q;->a:I

    packed-switch v0, :pswitch_data_36

    sget-object v0, Lld/x;->g:Lld/x$b;

    iget-object v1, p0, Le/q;->b:Ljava/lang/Object;

    check-cast v1, Lld/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lld/a0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, v1, Lld/x;->c:Lld/v;

    iget-object v1, v1, Lld/v;->f:Lld/m;

    return-object v0

    :pswitch_18
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "action receive:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Le/q;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_2b
    iget-object v0, p0, Le/q;->b:Ljava/lang/Object;

    check-cast v0, Le/u;

    invoke-virtual {v0}, Le/u;->c()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_2b
        :pswitch_18
    .end packed-switch
.end method
