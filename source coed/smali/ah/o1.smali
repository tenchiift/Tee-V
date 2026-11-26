###### Class ah.o1 (ah.o1)
.class public final synthetic Lah/o1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lng/e;


# direct methods
.method public synthetic constructor <init>(ILng/e;)V
    .registers 3

    iput p1, p0, Lah/o1;->a:I

    iput-object p2, p0, Lah/o1;->b:Lng/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lah/o1;->a:I

    iget-object v1, p0, Lah/o1;->b:Lng/e;

    packed-switch v0, :pswitch_data_38

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v1, v0, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_2d

    :cond_16
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, v0, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    :goto_2d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_30
    new-instance v0, Lah/m1;

    iget-object v1, v1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v0, v1}, Lah/m1;-><init>(Ljava/lang/String;)V

    return-object v0

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_30
    .end packed-switch
.end method
