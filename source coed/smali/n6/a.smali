###### Class n6.a (n6.a)
.class public final Ln6/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:I

.field public final e:I

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Lq9/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/t<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Ln6/a$b;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ln6/a$a;Lq9/t;Ln6/a$b;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Ln6/a$a;->a:Ljava/lang/String;

    iput-object v0, p0, Ln6/a;->a:Ljava/lang/String;

    iget v0, p1, Ln6/a$a;->b:I

    iput v0, p0, Ln6/a;->b:I

    iget-object v0, p1, Ln6/a$a;->c:Ljava/lang/String;

    iput-object v0, p0, Ln6/a;->c:Ljava/lang/String;

    iget v0, p1, Ln6/a$a;->d:I

    iput v0, p0, Ln6/a;->d:I

    iget-object v0, p1, Ln6/a$a;->g:Ljava/lang/String;

    iput-object v0, p0, Ln6/a;->f:Ljava/lang/String;

    iget-object v0, p1, Ln6/a$a;->h:Ljava/lang/String;

    iput-object v0, p0, Ln6/a;->g:Ljava/lang/String;

    iget v0, p1, Ln6/a$a;->f:I

    iput v0, p0, Ln6/a;->e:I

    iget-object p1, p1, Ln6/a$a;->i:Ljava/lang/String;

    iput-object p1, p0, Ln6/a;->h:Ljava/lang/String;

    iput-object p2, p0, Ln6/a;->i:Lq9/t;

    iput-object p3, p0, Ln6/a;->j:Ln6/a$b;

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

    if-eqz p1, :cond_6b

    const-class v2, Ln6/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_6b

    :cond_10
    check-cast p1, Ln6/a;

    iget-object v2, p0, Ln6/a;->a:Ljava/lang/String;

    iget-object v3, p1, Ln6/a;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget v2, p0, Ln6/a;->b:I

    iget v3, p1, Ln6/a;->b:I

    if-ne v2, v3, :cond_6b

    iget-object v2, p0, Ln6/a;->c:Ljava/lang/String;

    iget-object v3, p1, Ln6/a;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget v2, p0, Ln6/a;->d:I

    iget v3, p1, Ln6/a;->d:I

    if-ne v2, v3, :cond_6b

    iget v2, p0, Ln6/a;->e:I

    iget v3, p1, Ln6/a;->e:I

    if-ne v2, v3, :cond_6b

    iget-object v2, p0, Ln6/a;->i:Lq9/t;

    iget-object v3, p1, Ln6/a;->i:Lq9/t;

    invoke-virtual {v2, v3}, Lq9/t;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget-object v2, p0, Ln6/a;->j:Ln6/a$b;

    iget-object v3, p1, Ln6/a;->j:Ln6/a$b;

    invoke-virtual {v2, v3}, Ln6/a$b;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget-object v2, p0, Ln6/a;->f:Ljava/lang/String;

    iget-object v3, p1, Ln6/a;->f:Ljava/lang/String;

    invoke-static {v2, v3}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget-object v2, p0, Ln6/a;->g:Ljava/lang/String;

    iget-object v3, p1, Ln6/a;->g:Ljava/lang/String;

    invoke-static {v2, v3}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget-object v2, p0, Ln6/a;->h:Ljava/lang/String;

    iget-object p1, p1, Ln6/a;->h:Ljava/lang/String;

    invoke-static {v2, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6b

    return v0

    :cond_6b
    :goto_6b
    return v1
.end method

.method public final hashCode()I
    .registers 5

    const/16 v0, 0xd9

    const/16 v1, 0x1f

    iget-object v2, p0, Ln6/a;->a:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget v2, p0, Ln6/a;->b:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Ln6/a;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget v2, p0, Ln6/a;->d:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Ln6/a;->e:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Ln6/a;->i:Lq9/t;

    invoke-virtual {v2}, Lq9/t;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Ln6/a;->j:Ln6/a$b;

    invoke-virtual {v0}, Ln6/a$b;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    const/4 v2, 0x0

    iget-object v3, p0, Ln6/a;->f:Ljava/lang/String;

    if-nez v3, :cond_38

    const/4 v3, 0x0

    goto :goto_3c

    :cond_38
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_3c
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Ln6/a;->g:Ljava/lang/String;

    if-nez v3, :cond_45

    const/4 v3, 0x0

    goto :goto_49

    :cond_45
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_49
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ln6/a;->h:Ljava/lang/String;

    if-nez v1, :cond_51

    goto :goto_55

    :cond_51
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_55
    add-int/2addr v0, v2

    return v0
.end method

###### Class n6.a.C0286a (n6.a$a)
.class public final Ln6/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:I

.field public final e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public f:I

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ln6/a$a;->a:Ljava/lang/String;

    iput p1, p0, Ln6/a$a;->b:I

    iput-object p4, p0, Ln6/a$a;->c:Ljava/lang/String;

    iput p3, p0, Ln6/a$a;->d:I

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ln6/a$a;->e:Ljava/util/HashMap;

    const/4 p1, -0x1

    iput p1, p0, Ln6/a$a;->f:I

    return-void
.end method


# virtual methods
.method public final a()Ln6/a;
    .registers 4

    const-string v0, "rtpmap"

    iget-object v1, p0, Ln6/a$a;->e:Ljava/util/HashMap;

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ld7/a;->d(Z)V

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget v2, Ld7/j0;->a:I

    invoke-static {v0}, Ln6/a$b;->a(Ljava/lang/String;)Ln6/a$b;

    move-result-object v0

    new-instance v2, Ln6/a;

    invoke-static {v1}, Lq9/t;->a(Ljava/util/Map;)Lq9/t;

    move-result-object v1

    invoke-direct {v2, p0, v1, v0}, Ln6/a;-><init>(Ln6/a$a;Lq9/t;Ln6/a$b;)V
    :try_end_20
    .catch Lc5/c1; {:try_start_4 .. :try_end_20} :catch_21

    return-object v2

    :catch_21
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

###### Class n6.a.b (n6.a$b)
.class public final Ln6/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(ILjava/lang/String;II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ln6/a$b;->a:I

    iput-object p2, p0, Ln6/a$b;->b:Ljava/lang/String;

    iput p3, p0, Ln6/a$b;->c:I

    iput p4, p0, Ln6/a$b;->d:I

    return-void
.end method

.method public static a(Ljava/lang/String;)Ln6/a$b;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    sget v0, Ld7/j0;->a:I

    const-string v0, " "

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-static {v0}, Ld7/a;->b(Z)V

    aget-object v0, p0, v2

    sget-object v4, Lcom/google/android/exoplayer2/source/rtsp/h;->a:Ljava/util/regex/Pattern;

    :try_start_18
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1c
    .catch Ljava/lang/NumberFormatException; {:try_start_18 .. :try_end_1c} :catch_57

    aget-object p0, p0, v3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v4, "/"

    const/4 v5, -0x1

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v4, p0

    if-lt v4, v1, :cond_2e

    const/4 v4, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v4, 0x0

    :goto_2f
    invoke-static {v4}, Ld7/a;->b(Z)V

    aget-object v3, p0, v3

    :try_start_34
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_38
    .catch Ljava/lang/NumberFormatException; {:try_start_34 .. :try_end_38} :catch_51

    array-length v4, p0

    const/4 v6, 0x3

    if-ne v4, v6, :cond_49

    aget-object v1, p0, v1

    :try_start_3e
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_42
    .catch Ljava/lang/NumberFormatException; {:try_start_3e .. :try_end_42} :catch_43

    goto :goto_49

    :catch_43
    move-exception p0

    invoke-static {p0, v1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_49
    :goto_49
    new-instance v1, Ln6/a$b;

    aget-object p0, p0, v2

    invoke-direct {v1, v0, p0, v3, v5}, Ln6/a$b;-><init>(ILjava/lang/String;II)V

    return-object v1

    :catch_51
    move-exception p0

    invoke-static {p0, v3}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :catch_57
    move-exception p0

    invoke-static {p0, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2f

    const-class v2, Ln6/a$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_2f

    :cond_10
    check-cast p1, Ln6/a$b;

    iget v2, p0, Ln6/a$b;->a:I

    iget v3, p1, Ln6/a$b;->a:I

    if-ne v2, v3, :cond_2f

    iget-object v2, p0, Ln6/a$b;->b:Ljava/lang/String;

    iget-object v3, p1, Ln6/a$b;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    iget v2, p0, Ln6/a$b;->c:I

    iget v3, p1, Ln6/a$b;->c:I

    if-ne v2, v3, :cond_2f

    iget v2, p0, Ln6/a$b;->d:I

    iget p1, p1, Ln6/a$b;->d:I

    if-ne v2, p1, :cond_2f

    return v0

    :cond_2f
    :goto_2f
    return v1
.end method

.method public final hashCode()I
    .registers 4

    const/16 v0, 0xd9

    iget v1, p0, Ln6/a$b;->a:I

    add-int/2addr v0, v1

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Ln6/a$b;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget v2, p0, Ln6/a$b;->c:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ln6/a$b;->d:I

    add-int/2addr v0, v1

    return v0
.end method
