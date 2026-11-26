###### Class o7.y (o7.y)
.class public final Lo7/y;
.super Lo7/c;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/tasks/TaskCompletionSource;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/tasks/TaskCompletionSource;)V
    .registers 2

    iput-object p1, p0, Lo7/y;->a:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {p0}, Lo7/c;-><init>()V

    return-void
.end method


# virtual methods
.method public final W0(Landroid/os/Bundle;)V
    .registers 3

    iget-object v0, p0, Lo7/y;->a:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method
