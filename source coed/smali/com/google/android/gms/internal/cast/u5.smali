###### Class com.google.android.gms.internal.cast.u5 (com.google.android.gms.internal.cast.u5)
.class public abstract Lcom/google/android/gms/internal/cast/u5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/io/Serializable;


# static fields
.field public static final b:Lcom/google/android/gms/internal/cast/t5;


# instance fields
.field public a:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/t5;

    sget-object v1, Lcom/google/android/gms/internal/cast/p6;->b:[B

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cast/t5;-><init>([B)V

    sput-object v0, Lcom/google/android/gms/internal/cast/u5;->b:Lcom/google/android/gms/internal/cast/t5;

    sget v0, Lcom/google/android/gms/internal/cast/p5;->a:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/cast/u5;->a:I

    return-void
.end method

.method public static B(I)V
    .registers 4

    add-int/lit8 v0, p0, -0x2f

    const/16 v1, 0x2f

    or-int/2addr v0, v1

    if-ltz v0, :cond_8

    return-void

    :cond_8
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x25

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "End index: 47 >= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public abstract A()Z
.end method

.method public abstract a(I)B
.end method

.method public abstract b(I)B
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/cast/u5;->a:I

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v0

    invoke-virtual {p0, v0, v0}, Lcom/google/android/gms/internal/cast/u5;->v(II)I

    move-result v0

    if-nez v0, :cond_f

    const/4 v0, 0x1

    :cond_f
    iput v0, p0, Lcom/google/android/gms/internal/cast/u5;->a:I

    :cond_11
    return v0
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/q5;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cast/q5;-><init>(Lcom/google/android/gms/internal/cast/u5;)V

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v2

    const/16 v3, 0x32

    if-gt v2, v3, :cond_1b

    invoke-static {p0}, Lcom/google/android/gms/internal/cast/r1;->a(Lcom/google/android/gms/internal/cast/u5;)Ljava/lang/String;

    move-result-object v2

    goto :goto_29

    :cond_1b
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/u5;->x()Lcom/google/android/gms/internal/cast/t5;

    move-result-object v2

    invoke-static {v2}, Lcom/google/android/gms/internal/cast/r1;->a(Lcom/google/android/gms/internal/cast/u5;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "..."

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_29
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "<ByteString@"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " size="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " contents=\""

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\">"

    invoke-static {v3, v2, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract u()I
.end method

.method public abstract v(II)I
.end method

.method public abstract x()Lcom/google/android/gms/internal/cast/t5;
.end method

.method public abstract y(Ljava/nio/charset/Charset;)Ljava/lang/String;
.end method

.method public abstract z(Lcom/google/android/gms/internal/cast/x5;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
