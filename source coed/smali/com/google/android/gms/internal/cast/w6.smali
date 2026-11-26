###### Class com.google.android.gms.internal.cast.w6 (com.google.android.gms.internal.cast.w6)
.class public abstract Lcom/google/android/gms/internal/cast/w6;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/google/android/gms/internal/cast/u6;

.field public static final b:Lcom/google/android/gms/internal/cast/v6;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/cast/u6;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/w6;->a:Lcom/google/android/gms/internal/cast/u6;

    new-instance v0, Lcom/google/android/gms/internal/cast/v6;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/w6;->b:Lcom/google/android/gms/internal/cast/v6;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/Object;J)V
.end method

.method public abstract b(JLjava/lang/Object;Ljava/lang/Object;)V
.end method
