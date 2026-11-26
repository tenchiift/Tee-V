###### Class i7.n (i7.n)
.class public final synthetic Li7/n;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;


# static fields
.field public static final synthetic a:Li7/n;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Li7/n;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Li7/n;->a:Li7/n;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    sget-object v0, Li7/c0;->F:Lo7/b;

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    const/16 v0, 0x13

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method
