###### Class lg.a (lg.a)
.class public final Llg/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lag/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/x<",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static volatile b:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lag/x;

    new-instance v1, Lag/d;

    const/16 v2, 0xb

    invoke-direct {v1, v2}, Lag/d;-><init>(I)V

    invoke-direct {v0, v1}, Lag/x;-><init>(Lpc/a;)V

    sput-object v0, Llg/a;->a:Lag/x;

    return-void
.end method

.method public static a(I)Ljava/lang/String;
    .registers 4

    sget-object v0, Lnl;->a:Lnl;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Llg/a;->a:Lag/x;

    iget-object v0, v0, Lag/x;->b:Lag/x$a;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-boolean v2, Llg/a;->b:Z

    if-nez v2, :cond_1d

    if-nez v1, :cond_1c

    goto :goto_1d

    :cond_1c
    return-object v1

    :cond_1d
    :goto_1d
    invoke-static {p0}, Lnl;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v1
.end method
