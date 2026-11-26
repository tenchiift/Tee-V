###### Class q0.d (q0.d)
.class public final Lq0/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Lq0/c;

.field public final synthetic d:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Lq0/c;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/d;->a:Ljava/lang/String;

    iput-object p2, p0, Lq0/d;->b:Landroid/content/Context;

    iput-object p3, p0, Lq0/d;->c:Lq0/c;

    iput p4, p0, Lq0/d;->d:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lq0/d;->c:Lq0/c;

    aput-object v3, v1, v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    aget-object v0, v1, v2

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lq0/d;->d:I

    iget-object v2, p0, Lq0/d;->b:Landroid/content/Context;

    iget-object v3, p0, Lq0/d;->a:Ljava/lang/String;

    invoke-static {v2, v1, v0, v3}, Lq0/h;->b(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)Lq0/h$a;

    move-result-object v0

    return-object v0
.end method
