###### Class g3.a (g3.a)
.class public final Lg3/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:J

.field public final d:J

.field public final e:Z

.field public final f:Lokhttp3/Headers;


# direct methods
.method public constructor <init>(Lokhttp3/Response;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lah/l5;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    sget-object v1, Lcc/g;->a:Lcc/g;

    invoke-static {v1, v0}, Lcc/f;->h(Lcc/g;Lpc/a;)Lcc/e;

    move-result-object v0

    iput-object v0, p0, Lg3/a;->a:Ljava/lang/Object;

    new-instance v0, Lah/a1;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v0}, Lcc/f;->h(Lcc/g;Lpc/a;)Lcc/e;

    move-result-object v0

    iput-object v0, p0, Lg3/a;->b:Ljava/lang/Object;

    invoke-virtual {p1}, Lokhttp3/Response;->sentRequestAtMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lg3/a;->c:J

    invoke-virtual {p1}, Lokhttp3/Response;->receivedResponseAtMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lg3/a;->d:J

    invoke-virtual {p1}, Lokhttp3/Response;->handshake()Lokhttp3/Handshake;

    move-result-object v0

    if-eqz v0, :cond_31

    const/4 v0, 0x1

    goto :goto_32

    :cond_31
    const/4 v0, 0x0

    :goto_32
    iput-boolean v0, p0, Lg3/a;->e:Z

    invoke-virtual {p1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object p1

    iput-object p1, p0, Lg3/a;->f:Lokhttp3/Headers;

    return-void
.end method

.method public constructor <init>(Lvd/c0;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lah/l5;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    sget-object v2, Lcc/g;->a:Lcc/g;

    invoke-static {v2, v0}, Lcc/f;->h(Lcc/g;Lpc/a;)Lcc/e;

    move-result-object v0

    iput-object v0, p0, Lg3/a;->a:Ljava/lang/Object;

    new-instance v0, Lah/a1;

    invoke-direct {v0, p0, v1}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v0}, Lcc/f;->h(Lcc/g;Lpc/a;)Lcc/e;

    move-result-object v0

    iput-object v0, p0, Lg3/a;->b:Ljava/lang/Object;

    const-wide v2, 0x7fffffffffffffffL

    invoke-virtual {p1, v2, v3}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, p0, Lg3/a;->c:J

    invoke-virtual {p1, v2, v3}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, p0, Lg3/a;->d:J

    invoke-virtual {p1, v2, v3}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v4, 0x0

    if-lez v0, :cond_41

    goto :goto_42

    :cond_41
    const/4 v1, 0x0

    :goto_42
    iput-boolean v1, p0, Lg3/a;->e:Z

    invoke-virtual {p1, v2, v3}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lokhttp3/Headers$Builder;

    invoke-direct {v1}, Lokhttp3/Headers$Builder;-><init>()V

    const/4 v5, 0x0

    :goto_52
    if-ge v5, v0, :cond_8c

    invoke-virtual {p1, v2, v3}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    const/16 v7, 0x3a

    const/4 v8, 0x6

    invoke-static {v6, v7, v4, v8}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_7c

    invoke-virtual {v6, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v8, v6}, Lokhttp3/Headers$Builder;->addUnsafeNonAscii(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_52

    :cond_7c
    const-string p1, "Unexpected header: "

    invoke-virtual {p1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8c
    invoke-virtual {v1}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object p1

    iput-object p1, p0, Lg3/a;->f:Lokhttp3/Headers;

    return-void
.end method


# virtual methods
.method public final a(Lvd/b0;)V
    .registers 7

    iget-wide v0, p0, Lg3/a;->c:J

    invoke-virtual {p1, v0, v1}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-wide v1, p0, Lg3/a;->d:J

    invoke-virtual {p1, v1, v2}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    invoke-virtual {p1, v0}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-boolean v1, p0, Lg3/a;->e:Z

    if-eqz v1, :cond_19

    const-wide/16 v1, 0x1

    goto :goto_1b

    :cond_19
    const-wide/16 v1, 0x0

    :goto_1b
    invoke-virtual {p1, v1, v2}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    invoke-virtual {p1, v0}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-object v1, p0, Lg3/a;->f:Lokhttp3/Headers;

    invoke-virtual {v1}, Lokhttp3/Headers;->size()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1, v2, v3}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    invoke-virtual {p1, v0}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v1}, Lokhttp3/Headers;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_33
    if-ge v3, v2, :cond_4e

    invoke-virtual {v1, v3}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    const-string v4, ": "

    invoke-virtual {p1, v4}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {v1, v3}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Lvd/f;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-interface {p1, v0}, Lvd/f;->writeByte(I)Lvd/f;

    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_4e
    return-void
.end method
