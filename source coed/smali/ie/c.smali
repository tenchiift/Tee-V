###### Class ie.c (ie.c)
.class public final Lie/c;
.super Lie/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lie/c;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-direct {v0, v1}, Lie/b;-><init>([B)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/StringBuilder;
    .registers 2

    iget-object v0, p0, Lie/b;->c:[B

    invoke-static {v0}, Lb5/i;->b([B)Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method

.method public final b()Lie/a$b;
    .registers 2

    sget-object v0, Lie/a$b;->c:Lie/a$b;

    return-object v0
.end method

.method public final c()Ljava/lang/CharSequence;
    .registers 5

    sget-object v0, Lie/a$b;->c:Lie/a$b;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lie/b;->c:[B

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
