###### Class com.google.android.gms.internal.cast.d (com.google.android.gms.internal.cast.d)
.class public final Lcom/google/android/gms/internal/cast/d;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lo7/b;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/i;

.field public final b:Lcom/google/android/gms/internal/cast/i0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "MediaRouterOPTListener"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/d;->c:Lo7/b;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/cast/i;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/d;->a:Lcom/google/android/gms/internal/cast/i;

    new-instance p1, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/d;->b:Lcom/google/android/gms/internal/cast/i0;

    return-void
.end method
