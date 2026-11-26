###### Class zb.b (zb.b)
.class public final Lzb/b;
.super Lzb/h;


# instance fields
.field public final c:[B


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x3

    invoke-direct {p0, v0, p1}, Lzb/h;-><init>(ILjava/lang/String;)V

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    iput-object p1, p0, Lzb/b;->c:[B

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget-object v0, p0, Lzb/b;->c:[B

    array-length v0, v0

    return v0
.end method

.method public final b(Lzb/a;)V
    .registers 7

    iget-object v0, p0, Lzb/b;->c:[B

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_10

    aget-byte v3, v0, v2

    const/16 v4, 0x8

    invoke-virtual {p1, v3, v4}, Lzb/a;->a(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_10
    return-void
.end method
