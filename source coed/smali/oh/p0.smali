###### Class oh.p0 (oh.p0)
.class public final synthetic Loh/p0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lng/e;


# direct methods
.method public synthetic constructor <init>(ILng/e;)V
    .registers 3

    iput p1, p0, Loh/p0;->a:I

    iput-object p2, p0, Loh/p0;->b:Lng/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Loh/p0;->a:I

    iget-object v1, p0, Loh/p0;->b:Lng/e;

    packed-switch v0, :pswitch_data_4e

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v1, v1, Lah/m1;->g:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v2, v1, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    if-nez v1, :cond_23

    goto :goto_24

    :cond_23
    const/4 v2, 0x0

    :goto_24
    iput-object v2, v0, Lah/m1;->g:Ljava/lang/Boolean;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3c
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {v1, v0}, Lah/v1;->i(Lng/e;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_3c
    .end packed-switch
.end method
