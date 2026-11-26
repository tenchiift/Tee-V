###### Class og.k0 (og.k0)
.class public final Log/k0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lah/m1;

.field public final synthetic b:Log/i0;

.field public final synthetic c:Lqg/d;


# direct methods
.method public constructor <init>(Lah/m1;Log/i0;Lqg/d;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/k0;->a:Lah/m1;

    iput-object p2, p0, Log/k0;->b:Log/i0;

    iput-object p3, p0, Log/k0;->c:Lqg/d;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Log/k0;->c:Lqg/d;

    iget v0, v0, Lqg/d;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Log/k0;->a:Lah/m1;

    invoke-virtual {v2, v1}, Lah/m1;->f(Ljava/lang/Integer;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    iget-object v1, p0, Log/k0;->b:Log/i0;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Log/i0;->E(II)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
