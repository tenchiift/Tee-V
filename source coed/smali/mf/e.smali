###### Class mf.e (mf.e)
.class public final Lmf/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lmf/g;

.field public final b:Lqf/b;

.field public final c:Lqf/c;

.field public final d:Lmf/l;

.field public final e:Lmf/n;

.field public final f:Landroidx/lifecycle/s;

.field public final g:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Lmf/g;Lqf/b;Lqf/c;Lmf/l;Lmf/n;Landroidx/lifecycle/s;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmf/e;->a:Lmf/g;

    iput-object p2, p0, Lmf/e;->b:Lqf/b;

    iput-object p3, p0, Lmf/e;->c:Lqf/c;

    iput-object p4, p0, Lmf/e;->d:Lmf/l;

    iput-object p5, p0, Lmf/e;->e:Lmf/n;

    iput-object p6, p0, Lmf/e;->f:Landroidx/lifecycle/s;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object p1, p0, Lmf/e;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method
