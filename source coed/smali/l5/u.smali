###### Class l5.u (l5.u)
.class public interface abstract Ll5/u;
.super Ljava/lang/Object;


# virtual methods
.method public abstract c()Z
.end method

.method public abstract d()J
.end method

.method public abstract g(J)Ll5/u$a;
.end method

###### Class l5.u.a (l5.u$a)
.class public final Ll5/u$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ll5/v;

.field public final b:Ll5/v;


# direct methods
.method public constructor <init>(Ll5/v;Ll5/v;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll5/u$a;->a:Ll5/v;

    iput-object p2, p0, Ll5/u$a;->b:Ll5/v;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_27

    const-class v2, Ll5/u$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_27

    :cond_10
    check-cast p1, Ll5/u$a;

    iget-object v2, p0, Ll5/u$a;->a:Ll5/v;

    iget-object v3, p1, Ll5/u$a;->a:Ll5/v;

    invoke-virtual {v2, v3}, Ll5/v;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    iget-object v2, p0, Ll5/u$a;->b:Ll5/v;

    iget-object p1, p1, Ll5/u$a;->b:Ll5/v;

    invoke-virtual {v2, p1}, Ll5/v;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    return v0

    :cond_27
    :goto_27
    return v1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Ll5/u$a;->a:Ll5/v;

    invoke-virtual {v0}, Ll5/v;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ll5/u$a;->b:Ll5/v;

    invoke-virtual {v1}, Ll5/v;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ll5/u$a;->a:Ll5/v;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ll5/u$a;->b:Ll5/v;

    invoke-virtual {v1, v2}, Ll5/v;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, ""

    goto :goto_25

    :cond_17
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_25
    const-string v2, "]"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class l5.u.b (l5.u$b)
.class public Ll5/u$b;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:J

.field public final b:Ll5/u$a;


# direct methods
.method public constructor <init>(J)V
    .registers 5

    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Ll5/u$b;-><init>(JJ)V

    return-void
.end method

.method public constructor <init>(JJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ll5/u$b;->a:J

    new-instance p1, Ll5/u$a;

    const-wide/16 v0, 0x0

    cmp-long p2, p3, v0

    if-nez p2, :cond_10

    sget-object p2, Ll5/v;->c:Ll5/v;

    goto :goto_15

    :cond_10
    new-instance p2, Ll5/v;

    invoke-direct {p2, v0, v1, p3, p4}, Ll5/v;-><init>(JJ)V

    :goto_15
    invoke-direct {p1, p2, p2}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    iput-object p1, p0, Ll5/u$b;->b:Ll5/u$a;

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Ll5/u$b;->a:J

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 3

    iget-object p1, p0, Ll5/u$b;->b:Ll5/u$a;

    return-object p1
.end method
