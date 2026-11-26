###### Class wh.a0 (wh.a0)
.class public final Lwh/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/a0;->a:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lwh/a0;->a:Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
