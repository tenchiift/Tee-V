###### Class wh.t (wh.t)
.class public final Lwh/t;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Lwh/e;


# direct methods
.method public constructor <init>(Log/a0$a;Lwh/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/t;->a:Log/a0$a;

    iput-object p2, p0, Lwh/t;->b:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    new-instance v0, Lwh/s;

    iget-object v1, p0, Lwh/t;->a:Log/a0$a;

    iget-object v2, p0, Lwh/t;->b:Lwh/e;

    invoke-direct {v0, v1, v2}, Lwh/s;-><init>(Log/a0$a;Lwh/e;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
