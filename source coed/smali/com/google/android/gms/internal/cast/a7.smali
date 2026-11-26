###### Class com.google.android.gms.internal.cast.a7 (com.google.android.gms.internal.cast.a7)
.class public final Lcom/google/android/gms/internal/cast/a7;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lcom/google/android/gms/internal/cast/y6;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/z6;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/cast/y6;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/a7;->b:Lcom/google/android/gms/internal/cast/y6;

    return-void
.end method

.method public constructor <init>()V
    .registers 6

    new-instance v0, Lcom/google/android/gms/internal/cast/z6;

    :try_start_2
    const-string v1, "com.google.protobuf.DescriptorMessageInfoFactory"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/h7;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_15} :catch_16

    goto :goto_18

    :catch_16
    sget-object v1, Lcom/google/android/gms/internal/cast/a7;->b:Lcom/google/android/gms/internal/cast/y6;

    :goto_18
    const/4 v2, 0x2

    new-array v2, v2, [Lcom/google/android/gms/internal/cast/h7;

    sget-object v3, Lcom/google/android/gms/internal/cast/f6;->a:Lcom/google/android/gms/internal/cast/f6;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v1, v2, v3

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/cast/z6;-><init>([Lcom/google/android/gms/internal/cast/h7;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/a7;->a:Lcom/google/android/gms/internal/cast/z6;

    return-void
.end method
