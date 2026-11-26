###### Class t3.j (t3.j)
.class public final Lt3/j;
.super Ljava/lang/Object;

# interfaces
.implements Lu3/b;


# instance fields
.field public final a:Lu3/c;

.field public final b:Lo7/t;


# direct methods
.method public constructor <init>(Lu3/c;Lo7/t;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt3/j;->a:Lu3/c;

    iput-object p2, p0, Lt3/j;->b:Lo7/t;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lt3/j;->a:Lu3/c;

    iget-object v0, v0, Lu3/c;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lt3/j;->b:Lo7/t;

    invoke-virtual {v1}, Lo7/t;->get()Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Lt3/i;

    check-cast v1, Lt3/h;

    invoke-direct {v2, v0, v1}, Lt3/i;-><init>(Landroid/content/Context;Lt3/h;)V

    return-object v2
.end method
