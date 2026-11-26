###### Class n6.c (n6.c)
.class public final Ln6/c;
.super Ljava/lang/Object;


# static fields
.field public static final g:[B


# instance fields
.field public final a:Z

.field public final b:B

.field public final c:I

.field public final d:J

.field public final e:I

.field public final f:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Ln6/c;->g:[B

    return-void
.end method

.method public constructor <init>(Ln6/c$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v0, p1, Ln6/c$a;->a:Z

    iput-boolean v0, p0, Ln6/c;->a:Z

    iget-byte v0, p1, Ln6/c$a;->b:B

    iput-byte v0, p0, Ln6/c;->b:B

    iget v0, p1, Ln6/c$a;->c:I

    iput v0, p0, Ln6/c;->c:I

    iget-wide v0, p1, Ln6/c$a;->d:J

    iput-wide v0, p0, Ln6/c;->d:J

    iget v0, p1, Ln6/c$a;->e:I

    iput v0, p0, Ln6/c;->e:I

    iget-object p1, p1, Ln6/c$a;->f:[B

    iput-object p1, p0, Ln6/c;->f:[B

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_33

    const-class v2, Ln6/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_33

    :cond_10
    check-cast p1, Ln6/c;

    iget-byte v2, p0, Ln6/c;->b:B

    iget-byte v3, p1, Ln6/c;->b:B

    if-ne v2, v3, :cond_33

    iget v2, p0, Ln6/c;->c:I

    iget v3, p1, Ln6/c;->c:I

    if-ne v2, v3, :cond_33

    iget-boolean v2, p0, Ln6/c;->a:Z

    iget-boolean v3, p1, Ln6/c;->a:Z

    if-ne v2, v3, :cond_33

    iget-wide v2, p0, Ln6/c;->d:J

    iget-wide v4, p1, Ln6/c;->d:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_33

    iget v2, p0, Ln6/c;->e:I

    iget p1, p1, Ln6/c;->e:I

    if-ne v2, p1, :cond_33

    return v0

    :cond_33
    :goto_33
    return v1
.end method

.method public final hashCode()I
    .registers 7

    const/16 v0, 0x20f

    iget-byte v1, p0, Ln6/c;->b:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ln6/c;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Ln6/c;->a:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    const/16 v1, 0x20

    iget-wide v2, p0, Ln6/c;->d:J

    ushr-long v4, v2, v1

    xor-long/2addr v2, v4

    long-to-int v1, v2

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ln6/c;->e:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    iget-byte v0, p0, Ln6/c;->b:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    iget v1, p0, Ln6/c;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, p0, Ln6/c;->d:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget v3, p0, Ln6/c;->e:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v4, p0, Ln6/c;->a:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v3, v5, v0

    const/4 v0, 0x4

    aput-object v4, v5, v0

    sget v0, Ld7/j0;->a:I

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "RtpPacket(payloadType=%d, seq=%d, timestamp=%d, ssrc=%x, marker=%b)"

    invoke-static {v0, v1, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class n6.c.a (n6.c$a)
.class public final Ln6/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:B

.field public c:I

.field public d:J

.field public e:I

.field public f:[B
