###### Class i7.o (i7.o)
.class public final synthetic Li7/o;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;


# static fields
.field public static final synthetic a:Li7/o;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Li7/o;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Li7/o;->a:Li7/o;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    sget-object v0, Li7/c0;->F:Lo7/b;

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    invoke-virtual {p1}, Lo7/e;->v1()V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method
