###### Class ff.a (ff.a)
.class public final Lff/a;
.super Ljava/lang/Object;

# interfaces
.implements Lff/i;
.implements Ljava/io/Closeable;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:[B


# direct methods
.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lff/a;->a:Ljava/lang/String;

    iput-object p2, p0, Lff/a;->b:[B

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 1

    return-void
.end method

.method public final getContentLength()J
    .registers 3

    iget-object v0, p0, Lff/a;->b:[B

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public final getContentType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lff/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final writeTo(Ljava/io/OutputStream;)V
    .registers 3

    iget-object v0, p0, Lff/a;->b:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
