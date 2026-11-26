###### Class za.l (za.l)
.class public final enum Lza/l;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lza/l;

.field public static final synthetic b:[Lza/l;

.field public static final synthetic c:Ljc/a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lza/l;

    const-string v1, "STANDARD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lza/l;->a:Lza/l;

    new-instance v1, Lza/l;

    const-string v3, "CIRCULAR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lza/l;

    const-string v5, "CONTINUOUS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 v5, 0x3

    new-array v5, v5, [Lza/l;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lza/l;->b:[Lza/l;

    new-instance v0, Ljc/a;

    invoke-direct {v0, v5}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v0, Lza/l;->c:Ljc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lza/l;
    .registers 2

    const-class v0, Lza/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lza/l;

    return-object p0
.end method

.method public static values()[Lza/l;
    .registers 1

    sget-object v0, Lza/l;->b:[Lza/l;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lza/l;

    return-object v0
.end method
