###### Class j$.time.format.l (j$.time.format.l)
.class public final enum Lj$/time/format/l;
.super Ljava/lang/Enum;

# interfaces
.implements Lj$/time/format/g;


# static fields
.field public static final enum INSENSITIVE:Lj$/time/format/l;

.field public static final enum LENIENT:Lj$/time/format/l;

.field public static final enum SENSITIVE:Lj$/time/format/l;

.field public static final enum STRICT:Lj$/time/format/l;

.field public static final synthetic a:[Lj$/time/format/l;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lj$/time/format/l;

    const-string v1, "SENSITIVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lj$/time/format/l;->SENSITIVE:Lj$/time/format/l;

    new-instance v1, Lj$/time/format/l;

    const-string v3, "INSENSITIVE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lj$/time/format/l;->INSENSITIVE:Lj$/time/format/l;

    new-instance v3, Lj$/time/format/l;

    const-string v5, "STRICT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lj$/time/format/l;->STRICT:Lj$/time/format/l;

    new-instance v5, Lj$/time/format/l;

    const-string v7, "LENIENT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lj$/time/format/l;->LENIENT:Lj$/time/format/l;

    const/4 v7, 0x4

    new-array v7, v7, [Lj$/time/format/l;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lj$/time/format/l;->a:[Lj$/time/format/l;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lj$/time/format/l;
    .registers 2

    const-class v0, Lj$/time/format/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lj$/time/format/l;

    return-object p0
.end method

.method public static values()[Lj$/time/format/l;
    .registers 1

    sget-object v0, Lj$/time/format/l;->a:[Lj$/time/format/l;

    invoke-virtual {v0}, [Lj$/time/format/l;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lj$/time/format/l;

    return-object v0
.end method


# virtual methods
.method public final i(Lj$/time/format/q;Ljava/lang/StringBuilder;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_20

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1d

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1a

    const/4 v1, 0x3

    if-ne v0, v1, :cond_12

    const-string v0, "ParseStrict(false)"

    return-object v0

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unreachable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a
    const-string v0, "ParseStrict(true)"

    return-object v0

    :cond_1d
    const-string v0, "ParseCaseSensitive(false)"

    return-object v0

    :cond_20
    const-string v0, "ParseCaseSensitive(true)"

    return-object v0
.end method
