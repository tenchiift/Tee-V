###### Class ae.b (ae.b)
.class public final Lae/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/HashMap;

.field public static final b:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lae/b;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lae/b;->b:Ljava/util/HashMap;

    return-void
.end method

###### Class ae.b.a (ae.b$a)
.class public final enum Lae/b$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lae/b$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lae/b$a;

.field public static final enum c:Lae/b$a;

.field public static final enum d:Lae/b$a;

.field public static final synthetic e:[Lae/b$a;


# instance fields
.field public final a:B


# direct methods
.method static constructor <clinit>()V
    .registers 10

    new-instance v0, Lae/b$a;

    const-string v1, "SHA1"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lae/b$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lae/b$a;->b:Lae/b$a;

    new-instance v1, Lae/b$a;

    const-string v4, "SHA256"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lae/b$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lae/b$a;->c:Lae/b$a;

    new-instance v4, Lae/b$a;

    const-string v6, "GOST"

    const/4 v7, 0x3

    invoke-direct {v4, v6, v5, v7}, Lae/b$a;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lae/b$a;

    const-string v8, "SHA384"

    const/4 v9, 0x4

    invoke-direct {v6, v8, v7, v9}, Lae/b$a;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lae/b$a;->d:Lae/b$a;

    new-array v8, v9, [Lae/b$a;

    aput-object v0, v8, v2

    aput-object v1, v8, v3

    aput-object v4, v8, v5

    aput-object v6, v8, v7

    sput-object v8, Lae/b$a;->e:[Lae/b$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    if-ltz p3, :cond_16

    const/16 p1, 0xff

    if-gt p3, p1, :cond_16

    int-to-byte p1, p3

    iput-byte p1, p0, Lae/b$a;->a:B

    sget-object p2, Lae/b;->b:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p2, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static valueOf(Ljava/lang/String;)Lae/b$a;
    .registers 2

    const-class v0, Lae/b$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lae/b$a;

    return-object p0
.end method

.method public static values()[Lae/b$a;
    .registers 1

    sget-object v0, Lae/b$a;->e:[Lae/b$a;

    invoke-virtual {v0}, [Lae/b$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lae/b$a;

    return-object v0
.end method

###### Class ae.b.EnumC0005b (ae.b$b)
.class public final enum Lae/b$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lae/b$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lae/b$b;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final enum b:Lae/b$b;

.field public static final enum c:Lae/b$b;

.field public static final enum d:Lae/b$b;

.field public static final enum e:Lae/b$b;

.field public static final enum f:Lae/b$b;

.field public static final enum g:Lae/b$b;

.field public static final enum h:Lae/b$b;

.field public static final enum i:Lae/b$b;

.field public static final enum j:Lae/b$b;

.field public static final synthetic k:[Lae/b$b;


# direct methods
.method static constructor <clinit>()V
    .registers 31

    new-instance v0, Lae/b$b;

    const-string v1, "RSAMD5"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lae/b$b;->a:Lae/b$b;

    new-instance v1, Lae/b$b;

    const-string v4, "DH"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    new-instance v4, Lae/b$b;

    const-string v6, "DSA"

    const/4 v7, 0x3

    invoke-direct {v4, v6, v5, v7}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lae/b$b;->b:Lae/b$b;

    new-instance v6, Lae/b$b;

    const-string v8, "RSASHA1"

    const/4 v9, 0x5

    invoke-direct {v6, v8, v7, v9}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lae/b$b;->c:Lae/b$b;

    new-instance v8, Lae/b$b;

    const-string v10, "DSA_NSEC3_SHA1"

    const/4 v11, 0x4

    const/4 v12, 0x6

    invoke-direct {v8, v10, v11, v12}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lae/b$b;->d:Lae/b$b;

    new-instance v10, Lae/b$b;

    const-string v13, "RSASHA1_NSEC3_SHA1"

    const/4 v14, 0x7

    invoke-direct {v10, v13, v9, v14}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lae/b$b;->e:Lae/b$b;

    new-instance v13, Lae/b$b;

    const-string v15, "RSASHA256"

    const/16 v16, 0x0

    const/16 v2, 0x8

    invoke-direct {v13, v15, v12, v2}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lae/b$b;->f:Lae/b$b;

    new-instance v15, Lae/b$b;

    const/16 v17, 0x1

    const-string v3, "RSASHA512"

    const/16 v18, 0x2

    const/16 v5, 0xa

    invoke-direct {v15, v3, v14, v5}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lae/b$b;->g:Lae/b$b;

    new-instance v3, Lae/b$b;

    const/16 v19, 0x3

    const-string v7, "ECC_GOST"

    const/16 v20, 0x5

    const/16 v9, 0xc

    invoke-direct {v3, v7, v2, v9}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lae/b$b;->h:Lae/b$b;

    new-instance v7, Lae/b$b;

    const/16 v21, 0x8

    const-string v2, "ECDSAP256SHA256"

    const/16 v22, 0x4

    const/16 v11, 0x9

    const/16 v23, 0x6

    const/16 v12, 0xd

    invoke-direct {v7, v2, v11, v12}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lae/b$b;->i:Lae/b$b;

    new-instance v2, Lae/b$b;

    const/16 v24, 0x9

    const-string v11, "ECDSAP384SHA384"

    const/16 v25, 0x7

    const/16 v14, 0xe

    invoke-direct {v2, v11, v5, v14}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lae/b$b;->j:Lae/b$b;

    new-instance v11, Lae/b$b;

    const/16 v26, 0xa

    const/16 v5, 0xfc

    const-string v14, "INDIRECT"

    const/16 v12, 0xb

    invoke-direct {v11, v14, v12, v5}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    new-instance v5, Lae/b$b;

    const-string v14, "PRIVATEDNS"

    const/16 v28, 0xb

    const/16 v12, 0xfd

    invoke-direct {v5, v14, v9, v12}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lae/b$b;

    const-string v14, "PRIVATEOID"

    const/16 v29, 0xc

    const/16 v9, 0xfe

    move-object/from16 v30, v0

    const/16 v0, 0xd

    invoke-direct {v12, v14, v0, v9}, Lae/b$b;-><init>(Ljava/lang/String;II)V

    const/16 v0, 0xe

    new-array v0, v0, [Lae/b$b;

    aput-object v30, v0, v16

    aput-object v1, v0, v17

    aput-object v4, v0, v18

    aput-object v6, v0, v19

    aput-object v8, v0, v22

    aput-object v10, v0, v20

    aput-object v13, v0, v23

    aput-object v15, v0, v25

    aput-object v3, v0, v21

    aput-object v7, v0, v24

    aput-object v2, v0, v26

    aput-object v11, v0, v28

    aput-object v5, v0, v29

    const/16 v27, 0xd

    aput-object v12, v0, v27

    sput-object v0, Lae/b$b;->k:[Lae/b$b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    if-ltz p3, :cond_14

    const/16 p1, 0xff

    if-gt p3, p1, :cond_14

    int-to-byte p1, p3

    sget-object p2, Lae/b;->a:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p2, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static a(B)Lae/b$b;
    .registers 2

    sget-object v0, Lae/b;->a:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lae/b$b;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lae/b$b;
    .registers 2

    const-class v0, Lae/b$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lae/b$b;

    return-object p0
.end method

.method public static values()[Lae/b$b;
    .registers 1

    sget-object v0, Lae/b$b;->k:[Lae/b$b;

    invoke-virtual {v0}, [Lae/b$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lae/b$b;

    return-object v0
.end method
