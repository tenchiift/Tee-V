###### Class com.google.android.gms.internal.cast.p6 (com.google.android.gms.internal.cast.p6)
.class public final Lcom/google/android/gms/internal/cast/p6;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/nio/charset/Charset;

.field public static final b:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "US-ASCII"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/google/android/gms/internal/cast/p6;->b:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static a(J)I
    .registers 4

    const/16 v0, 0x20

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static b(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/i6;
    .registers 3

    check-cast p0, Lcom/google/android/gms/internal/cast/i7;

    invoke-interface {p0}, Lcom/google/android/gms/internal/cast/i7;->n()Lcom/google/android/gms/internal/cast/g6;

    move-result-object p0

    check-cast p1, Lcom/google/android/gms/internal/cast/i7;

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->a:Lcom/google/android/gms/internal/cast/i6;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    check-cast p1, Lcom/google/android/gms/internal/cast/n5;

    check-cast p1, Lcom/google/android/gms/internal/cast/i6;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/g6;->c(Lcom/google/android/gms/internal/cast/i6;)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/g6;->e()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p0

    return-object p0

    :cond_20
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "mergeFrom(MessageLite) can only merge messages of the same type."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
