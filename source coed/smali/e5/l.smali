###### Class e5.l (e5.l)
.class public interface abstract Le5/l;
.super Ljava/lang/Object;


# virtual methods
.method public abstract D(JJLjava/lang/String;)V
.end method

.method public abstract N(Lcom/google/android/exoplayer2/Format;Lf5/h;)V
.end method

.method public abstract T(Lf5/e;)V
.end method

.method public abstract U(Ljava/lang/Exception;)V
.end method

.method public abstract W(IJJ)V
.end method

.method public abstract a(Z)V
.end method

.method public abstract d(Ljava/lang/Exception;)V
.end method

.method public abstract o(Ljava/lang/String;)V
.end method

.method public abstract y(J)V
.end method

.method public abstract z(Lf5/e;)V
.end method

###### Class e5.l.a (e5.l$a)
.class public final Le5/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Le5/l;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Le5/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    iput-object p1, p0, Le5/l$a;->a:Landroid/os/Handler;

    iput-object p2, p0, Le5/l$a;->b:Le5/l;

    return-void
.end method


# virtual methods
.method public final a(Lf5/e;)V
    .registers 5

    monitor-enter p1

    monitor-exit p1

    iget-object v0, p0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v0, :cond_f

    new-instance v1, Lcom/applovin/impl/ka;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p0, p1}, Lcom/applovin/impl/ka;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f
    return-void
.end method
