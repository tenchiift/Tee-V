###### Class qf.a (qf.a)
.class public final Lqf/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:J

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Lqf/a$a;

.field public final g:Lze/g;

.field public final h:Z


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lqf/a$a;Lze/g;Z)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lqf/a;->a:J

    iput-object p3, p0, Lqf/a;->b:Ljava/lang/String;

    iput-object p4, p0, Lqf/a;->c:Ljava/lang/String;

    iput-object p5, p0, Lqf/a;->d:Ljava/lang/String;

    iput-object p6, p0, Lqf/a;->e:Ljava/lang/String;

    iput-object p7, p0, Lqf/a;->f:Lqf/a$a;

    iput-object p8, p0, Lqf/a;->g:Lze/g;

    iput-boolean p9, p0, Lqf/a;->h:Z

    return-void
.end method

.method public static a(Lqf/a;Lqf/a$a;Lze/g;ZI)Lqf/a;
    .registers 15

    iget-wide v1, p0, Lqf/a;->a:J

    iget-object v3, p0, Lqf/a;->b:Ljava/lang/String;

    iget-object v4, p0, Lqf/a;->c:Ljava/lang/String;

    iget-object v5, p0, Lqf/a;->d:Ljava/lang/String;

    iget-object v6, p0, Lqf/a;->e:Ljava/lang/String;

    and-int/lit8 v0, p4, 0x40

    if-eqz v0, :cond_10

    iget-object p2, p0, Lqf/a;->g:Lze/g;

    :cond_10
    move-object v8, p2

    and-int/lit16 p2, p4, 0x80

    if-eqz p2, :cond_17

    iget-boolean p3, p0, Lqf/a;->h:Z

    :cond_17
    move v9, p3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lqf/a;

    move-object v7, p1

    invoke-direct/range {v0 .. v9}, Lqf/a;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lqf/a$a;Lze/g;Z)V

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lqf/a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lqf/a;

    iget-wide v3, p0, Lqf/a;->a:J

    iget-wide v5, p1, Lqf/a;->a:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_15

    return v2

    :cond_15
    iget-object v1, p0, Lqf/a;->b:Ljava/lang/String;

    iget-object v3, p1, Lqf/a;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    return v2

    :cond_20
    iget-object v1, p0, Lqf/a;->c:Ljava/lang/String;

    iget-object v3, p1, Lqf/a;->c:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    return v2

    :cond_2b
    iget-object v1, p0, Lqf/a;->d:Ljava/lang/String;

    iget-object v3, p1, Lqf/a;->d:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    return v2

    :cond_36
    iget-object v1, p0, Lqf/a;->e:Ljava/lang/String;

    iget-object v3, p1, Lqf/a;->e:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_41

    return v2

    :cond_41
    iget-object v1, p0, Lqf/a;->f:Lqf/a$a;

    iget-object v3, p1, Lqf/a;->f:Lqf/a$a;

    if-eq v1, v3, :cond_48

    return v2

    :cond_48
    iget-object v1, p0, Lqf/a;->g:Lze/g;

    iget-object v3, p1, Lqf/a;->g:Lze/g;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    return v2

    :cond_53
    iget-boolean v1, p0, Lqf/a;->h:Z

    iget-boolean p1, p1, Lqf/a;->h:Z

    if-eq v1, p1, :cond_5a

    return v2

    :cond_5a
    return v0
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Lqf/a;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lqf/a;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    iget-object v3, p0, Lqf/a;->c:Ljava/lang/String;

    if-nez v3, :cond_19

    const/4 v3, 0x0

    goto :goto_1d

    :cond_19
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1d
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Lqf/a;->d:Ljava/lang/String;

    invoke-static {v0, v1, v3}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lqf/a;->e:Ljava/lang/String;

    if-nez v3, :cond_2c

    const/4 v3, 0x0

    goto :goto_30

    :cond_2c
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_30
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Lqf/a;->f:Lqf/a$a;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v3, v0

    mul-int/lit8 v3, v3, 0x1f

    iget-object v0, p0, Lqf/a;->g:Lze/g;

    if-nez v0, :cond_41

    goto :goto_47

    :cond_41
    iget-object v0, v0, Lze/g;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_47
    add-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0x1f

    iget-boolean v0, p0, Lqf/a;->h:Z

    if-eqz v0, :cond_4f

    const/4 v0, 0x1

    :cond_4f
    add-int/2addr v3, v0

    return v3
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SessionState(versionCode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lqf/a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", versionName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lqf/a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", environment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lqf/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sessionUuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lqf/a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", processName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lqf/a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lqf/a;->f:Lqf/a$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", maxSeverity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lqf/a;->g:Lze/g;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isInBackground="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lqf/a;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class qf.a.EnumC0319a (qf.a$a)
.class public final enum Lqf/a$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lqf/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lqf/a$a;

.field public static final enum b:Lqf/a$a;

.field public static final enum c:Lqf/a$a;

.field public static final enum d:Lqf/a$a;

.field public static final synthetic e:[Lqf/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lqf/a$a;

    const-string v1, "BLANK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lqf/a$a;->a:Lqf/a$a;

    new-instance v1, Lqf/a$a;

    const-string v3, "CRASH"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lqf/a$a;->b:Lqf/a$a;

    new-instance v3, Lqf/a$a;

    const-string v5, "ANR"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lqf/a$a;->c:Lqf/a$a;

    new-instance v5, Lqf/a$a;

    const-string v7, "NATIVE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lqf/a$a;->d:Lqf/a$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lqf/a$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lqf/a$a;->e:[Lqf/a$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lqf/a$a;
    .registers 2

    const-class v0, Lqf/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lqf/a$a;

    return-object p0
.end method

.method public static values()[Lqf/a$a;
    .registers 1

    sget-object v0, Lqf/a$a;->e:[Lqf/a$a;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lqf/a$a;

    return-object v0
.end method
