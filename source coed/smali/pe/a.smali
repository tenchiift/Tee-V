###### Class pe.a (pe.a)
.class public final enum Lpe/a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lpe/a;

.field public static final enum b:Lpe/a;

.field public static final enum c:Lpe/a;

.field public static final enum d:Lpe/a;

.field public static final enum e:Lpe/a;

.field public static final enum f:Lpe/a;

.field public static final enum g:Lpe/a;

.field public static final enum h:Lpe/a;

.field public static final enum i:Lpe/a;

.field public static final synthetic j:[Lpe/a;


# direct methods
.method static constructor <clinit>()V
    .registers 19

    new-instance v0, Lpe/a;

    const-string v1, "NIL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lpe/a;->a:Lpe/a;

    new-instance v1, Lpe/a;

    const-string v3, "BOOLEAN"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lpe/a;->b:Lpe/a;

    new-instance v3, Lpe/a;

    const-string v5, "INTEGER"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lpe/a;->c:Lpe/a;

    new-instance v5, Lpe/a;

    const-string v7, "FLOAT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lpe/a;->d:Lpe/a;

    new-instance v7, Lpe/a;

    const-string v9, "STRING"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lpe/a;->e:Lpe/a;

    new-instance v9, Lpe/a;

    const-string v11, "BINARY"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lpe/a;->f:Lpe/a;

    new-instance v11, Lpe/a;

    const-string v13, "ARRAY"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lpe/a;->g:Lpe/a;

    new-instance v13, Lpe/a;

    const-string v15, "MAP"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lpe/a;->h:Lpe/a;

    new-instance v15, Lpe/a;

    const/16 v17, 0x7

    const-string v2, "EXTENSION"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lpe/a;->i:Lpe/a;

    const/16 v2, 0x9

    new-array v2, v2, [Lpe/a;

    aput-object v0, v2, v16

    aput-object v1, v2, v18

    aput-object v3, v2, v6

    aput-object v5, v2, v8

    aput-object v7, v2, v10

    aput-object v9, v2, v12

    aput-object v11, v2, v14

    aput-object v13, v2, v17

    aput-object v15, v2, v4

    sput-object v2, Lpe/a;->j:[Lpe/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lpe/a;
    .registers 2

    const-class v0, Lpe/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lpe/a;

    return-object p0
.end method

.method public static values()[Lpe/a;
    .registers 1

    sget-object v0, Lpe/a;->j:[Lpe/a;

    invoke-virtual {v0}, [Lpe/a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lpe/a;

    return-object v0
.end method
