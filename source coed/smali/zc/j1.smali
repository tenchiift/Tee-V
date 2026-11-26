###### Class zc.j1 (zc.j1)
.class public interface abstract Lzc/j1;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f$b;


# virtual methods
.method public abstract K(ZZLzc/n1;)Lzc/s0;
.end method

.method public abstract a(Ljava/util/concurrent/CancellationException;)V
.end method

.method public abstract getParent()Lzc/j1;
.end method

.method public abstract isActive()Z
.end method

.method public abstract isCancelled()Z
.end method

.method public abstract q()Ljava/util/concurrent/CancellationException;
.end method

.method public abstract s(Lzc/p1;)Lzc/m;
.end method

.method public abstract start()Z
.end method

.method public abstract w(Lpc/l;)Lzc/s0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lcc/r;",
            ">;)",
            "Lzc/s0;"
        }
    .end annotation
.end method

.method public abstract x()Z
.end method

###### Class zc.j1.a (zc.j1$a)
.class public final Lzc/j1$a;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lgc/f$c<",
        "Lzc/j1;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic a:Lzc/j1$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzc/j1$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lzc/j1$a;->a:Lzc/j1$a;

    return-void
.end method
