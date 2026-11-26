###### Class sh.u0 (sh.u0)
.class public final synthetic Lsh/u0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/u0;->a:I

    iput-object p1, p0, Lsh/u0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lsh/u0;->a:I

    iget-object v1, p0, Lsh/u0;->b:Lsh/q1;

    packed-switch v0, :pswitch_data_32

    invoke-virtual {v1}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d
    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, v1, Lsh/q1;->e:Lnh/u;

    iget-object v1, v0, Lnh/u;->b:Lng/e;

    invoke-static {v1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v1

    iget v2, v0, Lnh/u;->c:I

    if-nez v2, :cond_24

    if-eqz v1, :cond_30

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v1, v0}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_24
    if-eqz v1, :cond_30

    iget-object v2, v0, Lnh/u;->b:Lng/e;

    iget-object v0, v0, Lnh/u;->d:Lng/h;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Log/m;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    return-object v0

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
