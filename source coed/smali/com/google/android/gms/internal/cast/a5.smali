###### Class com.google.android.gms.internal.cast.a5 (com.google.android.gms.internal.cast.a5)
.class public final Lcom/google/android/gms/internal/cast/a5;
.super Ljava/lang/Object;


# static fields
.field public static final d:Lcom/google/android/gms/internal/cast/a5;


# instance fields
.field public final a:Ljava/lang/Runnable;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field

.field public final b:Ljava/util/concurrent/Executor;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field

.field public c:Lcom/google/android/gms/internal/cast/a5;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/cast/a5;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/a5;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/a5;->d:Lcom/google/android/gms/internal/cast/a5;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/a5;->a:Ljava/lang/Runnable;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/a5;->b:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/a5;->a:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/a5;->b:Ljava/util/concurrent/Executor;

    return-void
.end method
