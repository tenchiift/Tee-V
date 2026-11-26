###### Class qd.b (qd.b)
.class public final Lqd/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lpc/a;)V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lqd/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, Lkotlin/jvm/internal/m;

    iput-object p1, p0, Lqd/b;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lx3/l;)V
    .registers 3

    const/4 v0, 0x1

    iput v0, p0, Lqd/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqd/b;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lqd/b;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lqd/b;->b:Ljava/lang/Object;

    check-cast v0, Lx3/l;

    iget-object v1, v0, Lx3/l;->d:Lz3/b;

    new-instance v2, Le8/m;

    invoke-direct {v2, v0}, Le8/m;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Lz3/b;->a(Lz3/b$a;)Ljava/lang/Object;

    return-void

    :pswitch_14
    iget-object v0, p0, Lqd/b;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/m;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
