###### Class le.o (le.o)
.class public final Lle/o;
.super Lle/h;


# static fields
.field public static final f:Ljava/util/logging/Logger;


# instance fields
.field public final c:Lde/a;

.field public final d:[B

.field public final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lle/u$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lle/o;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lle/o;->f:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Lde/a;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Lle/h;-><init>()V

    iput-object p1, p0, Lle/o;->c:Lde/a;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lle/o;->e:Ljava/util/List;

    invoke-static {p2}, Lle/o;->c(Ljava/util/ArrayList;)[B

    move-result-object p1

    iput-object p1, p0, Lle/o;->d:[B

    return-void
.end method

.method public static c(Ljava/util/ArrayList;)[B
    .registers 12

    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v1, :cond_23

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lle/u$b;

    iget v4, v4, Lle/u$b;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_23
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, p0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_30
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    :goto_37
    if-ge v2, v3, :cond_76

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v2, v2, 0x1

    check-cast v7, Ljava/lang/Integer;

    const/16 v8, 0x20

    if-eq v6, v4, :cond_4d

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v9

    shr-int/lit8 v9, v9, 0x8

    if-eq v9, v6, :cond_5d

    :cond_4d
    if-eq v6, v4, :cond_52

    invoke-static {v5, v1}, Lle/o;->e([BLjava/io/DataOutputStream;)V

    :cond_52
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v5

    shr-int/lit8 v6, v5, 0x8

    invoke-virtual {v1, v6}, Ljava/io/DataOutputStream;->writeByte(I)V

    new-array v5, v8, [B

    :cond_5d
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v9

    shr-int/lit8 v9, v9, 0x3

    rem-int/2addr v9, v8

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    rem-int/lit8 v7, v7, 0x8

    aget-byte v8, v5, v9

    const/16 v10, 0x80

    shr-int v7, v10, v7

    int-to-byte v7, v7

    or-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, v5, v9

    goto :goto_37

    :cond_76
    if-eq v6, v4, :cond_7b

    invoke-static {v5, v1}, Lle/o;->e([BLjava/io/DataOutputStream;)V
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_7b} :catch_80

    :cond_7b
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catch_80
    move-exception p0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static d([B)Ljava/util/ArrayList;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_11
    array-length v4, p0

    if-le v4, v3, :cond_5f

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    const/4 v6, 0x0

    :goto_1d
    if-ge v6, v5, :cond_5b

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v7

    const/4 v8, 0x0

    :goto_24
    const/16 v9, 0x8

    if-ge v8, v9, :cond_58

    shr-int v10, v7, v8

    and-int/lit8 v10, v10, 0x1

    if-lez v10, :cond_55

    shl-int/lit8 v9, v4, 0x8

    mul-int/lit8 v10, v6, 0x8

    add-int/2addr v10, v9

    rsub-int/lit8 v9, v8, 0x7

    add-int/2addr v9, v10

    invoke-static {v9}, Lle/u$b;->a(I)Lle/u$b;

    move-result-object v10

    sget-object v11, Lle/u$b;->c:Lle/u$b;

    if-ne v10, v11, :cond_52

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Skipping unknown type in type bitmap: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lle/o;->f:Ljava/util/logging/Logger;

    invoke-virtual {v10, v9}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    goto :goto_55

    :cond_52
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_55
    :goto_55
    add-int/lit8 v8, v8, 0x1

    goto :goto_24

    :cond_58
    add-int/lit8 v6, v6, 0x1

    goto :goto_1d

    :cond_5b
    add-int/lit8 v5, v5, 0x2

    add-int/2addr v3, v5

    goto :goto_11

    :cond_5f
    return-object v1
.end method

.method public static e([BLjava/io/DataOutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    array-length v3, p0

    if-ge v1, v3, :cond_f

    aget-byte v3, p0, v1

    if-eqz v3, :cond_c

    add-int/lit8 v2, v1, 0x1

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_f
    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    :goto_12
    if-ge v0, v2, :cond_1c

    aget-byte v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_1c
    return-void
.end method


# virtual methods
.method public final a(Ljava/io/DataOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lle/o;->c:Lde/a;

    invoke-virtual {v0, p1}, Lde/a;->z(Ljava/io/DataOutputStream;)V

    iget-object v0, p0, Lle/o;->d:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lle/o;->c:Lde/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lle/o;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle/u$b;

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_15

    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
