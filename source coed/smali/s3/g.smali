###### Class s3.g (s3.g)
.class public final Ls3/g;
.super Ljava/lang/Object;

# interfaces
.implements Lu3/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lu3/b<",
        "Ljava/util/concurrent/Executor;",
        ">;"
    }
.end annotation


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    new-instance v0, Ls3/h;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-direct {v0, v1}, Ls3/h;-><init>(Ljava/util/concurrent/ExecutorService;)V

    return-object v0
.end method

###### Class s3.g.a (s3.g$a)
.class public final Ls3/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final a:Ls3/g;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ls3/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ls3/g$a;->a:Ls3/g;

    return-void
.end method
