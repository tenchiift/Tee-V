###### Class ea.e (ea.e)
.class public final Lea/e;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lea/e;


# instance fields
.field public final a:Ljava/util/concurrent/ThreadPoolExecutor;

.field public final b:Lfa/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lea/e;

    invoke-direct {v0}, Lea/e;-><init>()V

    sput-object v0, Lea/e;->c:Lea/e;

    return-void
.end method

.method public constructor <init>()V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lfa/a;->b:Lfa/a;

    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget v2, Lfa/a;->c:I

    sget v3, Lfa/a;->d:I

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const-wide/16 v4, 0x1

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    iput-object v1, p0, Lea/e;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v0, Lfa/a;->b:Lfa/a;

    iget-object v0, v0, Lfa/a;->a:Lfa/a$a;

    iput-object v0, p0, Lea/e;->b:Lfa/a$a;

    return-void
.end method
