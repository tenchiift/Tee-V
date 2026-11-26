###### Class m3.f (m3.f)
.class public final Lm3/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/d;


# instance fields
.field public final synthetic a:Lzc/i;


# direct methods
.method public constructor <init>(Lzc/i;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm3/f;->a:Lzc/i;

    return-void
.end method


# virtual methods
.method public final synthetic b()V
    .registers 1

    return-void
.end method

.method public final synthetic c()V
    .registers 1

    return-void
.end method

.method public final synthetic i()V
    .registers 1

    return-void
.end method

.method public final onStart()V
    .registers 3

    iget-object v0, p0, Lm3/f;->a:Lzc/i;

    sget-object v1, Lcc/r;->a:Lcc/r;

    invoke-virtual {v0, v1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method
