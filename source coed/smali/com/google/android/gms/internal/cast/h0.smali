###### Class com.google.android.gms.internal.cast.h0 (com.google.android.gms.internal.cast.h0)
.class public final Lcom/google/android/gms/internal/cast/h0;
.super Ljava/lang/Object;


# static fields
.field public static final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x0

    if-lt v0, v1, :cond_a

    const/high16 v1, 0x4000000

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    sput v1, Lcom/google/android/gms/internal/cast/h0;->a:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_12

    goto :goto_2a

    :cond_12
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2a

    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2a

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x53

    if-lt v1, v3, :cond_2a

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    :cond_2a
    :goto_2a
    return-void
.end method
