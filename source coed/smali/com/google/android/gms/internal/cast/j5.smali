###### Class com.google.android.gms.internal.cast.j5 (com.google.android.gms.internal.cast.j5)
.class public final Lcom/google/android/gms/internal/cast/j5;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lcom/google/android/gms/internal/cast/j5;


# instance fields
.field public volatile a:Ljava/lang/Thread;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field

.field public volatile b:Lcom/google/android/gms/internal/cast/j5;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/cast/j5;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/j5;->c:Lcom/google/android/gms/internal/cast/j5;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/google/android/gms/internal/cast/x4;->b(Lcom/google/android/gms/internal/cast/j5;Ljava/lang/Thread;)V

    return-void
.end method
