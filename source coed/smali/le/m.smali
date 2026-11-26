###### Class le.m (le.m)
.class public final Lle/m;
.super Lle/h;


# static fields
.field public static final k:Ljava/util/HashMap;


# instance fields
.field public final c:Lle/m$a;

.field public final d:B

.field public final e:B

.field public final f:I

.field public final g:[B

.field public final h:[B

.field public final i:[B

.field public final j:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lle/m;->k:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(BBI[B[BLjava/util/ArrayList;)V
    .registers 8

    invoke-direct {p0}, Lle/h;-><init>()V

    iput-byte p1, p0, Lle/m;->d:B

    sget-object v0, Lle/m$a;->a:Lle/m$a;

    sget-object v0, Lle/m;->k:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lle/m$a;

    iput-object p1, p0, Lle/m;->c:Lle/m$a;

    iput-byte p2, p0, Lle/m;->e:B

    iput p3, p0, Lle/m;->f:I

    iput-object p4, p0, Lle/m;->g:[B

    iput-object p5, p0, Lle/m;->h:[B

    iput-object p6, p0, Lle/m;->j:Ljava/util/ArrayList;

    invoke-static {p6}, Lle/o;->c(Ljava/util/ArrayList;)[B

    move-result-object p1

    iput-object p1, p0, Lle/m;->i:[B

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/DataOutputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-byte v0, p0, Lle/m;->d:B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget-byte v0, p0, Lle/m;->e:B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v0, p0, Lle/m;->f:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget-object v0, p0, Lle/m;->g:[B

    array-length v1, v0

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    iget-object v0, p0, Lle/m;->h:[B

    array-length v1, v0

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    iget-object v0, p0, Lle/m;->i:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lle/m;->c:Lle/m$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-byte v2, p0, Lle/m;->e:B

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, p0, Lle/m;->f:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lle/m;->g:[B

    array-length v3, v2

    if-nez v3, :cond_27

    const-string v2, "-"

    goto :goto_39

    :cond_27
    new-instance v3, Ljava/math/BigInteger;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v2}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 v2, 0x10

    invoke-virtual {v3, v2}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    :goto_39
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lle/m;->h:[B

    invoke-static {v2}, Lne/a;->a([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lle/m;->j:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_4f
    if-ge v4, v3, :cond_60

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lle/u$b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_4f

    :cond_60
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class le.m.a (le.m$a)
.class public final enum Lle/m$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lle/m$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lle/m$a;

.field public static final synthetic b:[Lle/m$a;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lle/m$a;

    const-string v1, "RESERVED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lle/m$a;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lle/m$a;

    const-string v3, "SHA1"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lle/m$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lle/m$a;->a:Lle/m$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lle/m$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lle/m$a;->b:[Lle/m$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    if-ltz p3, :cond_14

    const/16 p1, 0xff

    if-gt p3, p1, :cond_14

    int-to-byte p1, p3

    sget-object p2, Lle/m;->k:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p2, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static valueOf(Ljava/lang/String;)Lle/m$a;
    .registers 2

    const-class v0, Lle/m$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lle/m$a;

    return-object p0
.end method

.method public static values()[Lle/m$a;
    .registers 1

    sget-object v0, Lle/m$a;->b:[Lle/m$a;

    invoke-virtual {v0}, [Lle/m$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lle/m$a;

    return-object v0
.end method
