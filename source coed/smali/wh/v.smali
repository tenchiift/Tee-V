###### Class wh.v (wh.v)
.class public final Lwh/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lwh/e;

.field public final synthetic b:Lwh/t0$b;


# direct methods
.method public constructor <init>(Lwh/e;Lwh/t0$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/v;->a:Lwh/e;

    iput-object p2, p0, Lwh/v;->b:Lwh/t0$b;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    sget-object v0, Lvh/g;->a:Ljava/lang/Object;

    iget-object v0, p0, Lwh/v;->a:Lwh/e;

    iget-object v4, v0, Lwh/e;->a:Landroid/app/Activity;

    iget-object v1, p0, Lwh/v;->b:Lwh/t0$b;

    iget-object v2, v1, Lwh/t0$b;->b:Ljava/lang/String;

    iget-object v5, v1, Lwh/t0$b;->a:Ljava/lang/String;

    new-instance v6, Lfh/p;

    const/4 v1, 0x1

    invoke-direct {v6, v0, v1}, Lfh/p;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lvh/f;

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lvh/f;-><init>(Ljava/lang/String;ZLandroid/app/Activity;Ljava/lang/String;Lpc/a;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
