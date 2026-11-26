###### Class oe.g (oe.g)
.class public final Loe/g;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/nio/charset/Charset;

.field public static final b:Loe/g$b;

.field public static final c:Loe/g$c;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Loe/g;->a:Ljava/nio/charset/Charset;

    new-instance v0, Loe/g$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x200

    iput v1, v0, Loe/g$b;->a:I

    const/16 v1, 0x2000

    iput v1, v0, Loe/g$b;->b:I

    iput v1, v0, Loe/g$b;->c:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Loe/g$b;->d:Z

    sput-object v0, Loe/g;->b:Loe/g$b;

    new-instance v0, Loe/g$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, v0, Loe/g$c;->a:Z

    iput-boolean v1, v0, Loe/g$c;->b:Z

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    iput-object v1, v0, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    iput-object v1, v0, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    const v1, 0x7fffffff

    iput v1, v0, Loe/g$c;->e:I

    const/16 v1, 0x2000

    iput v1, v0, Loe/g$c;->f:I

    iput v1, v0, Loe/g$c;->g:I

    sput-object v0, Loe/g;->c:Loe/g$c;

    return-void
.end method

.method public static a()Loe/a;
    .registers 4

    sget-object v0, Loe/g;->b:Loe/g$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Loe/a;

    new-instance v2, Lorg/msgpack/core/buffer/ArrayBufferOutput;

    iget v3, v0, Loe/g$b;->c:I

    invoke-direct {v2, v3}, Lorg/msgpack/core/buffer/ArrayBufferOutput;-><init>(I)V

    invoke-direct {v1, v2, v0}, Loe/i;-><init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V

    return-object v1
.end method

.method public static b(Ljava/io/InputStream;)Loe/m;
    .registers 4

    new-instance v0, Lorg/msgpack/core/buffer/InputStreamBufferInput;

    sget-object v1, Loe/g;->c:Loe/g$c;

    iget v2, v1, Loe/g$c;->f:I

    invoke-direct {v0, p0, v2}, Lorg/msgpack/core/buffer/InputStreamBufferInput;-><init>(Ljava/io/InputStream;I)V

    new-instance p0, Loe/m;

    invoke-direct {p0, v0, v1}, Loe/m;-><init>(Lorg/msgpack/core/buffer/MessageBufferInput;Loe/g$c;)V

    return-object p0
.end method

.method public static c([B)Loe/m;
    .registers 3

    sget-object v0, Loe/g;->c:Loe/g$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lorg/msgpack/core/buffer/ArrayBufferInput;

    invoke-direct {v1, p0}, Lorg/msgpack/core/buffer/ArrayBufferInput;-><init>([B)V

    new-instance p0, Loe/m;

    invoke-direct {p0, v1, v0}, Loe/m;-><init>(Lorg/msgpack/core/buffer/MessageBufferInput;Loe/g$c;)V

    return-object p0
.end method

###### Class oe.g.a (oe.g$a)
.class public final Loe/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static final a(B)Z
    .registers 2

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0x7f

    if-le p0, v0, :cond_d

    const/16 v0, 0xe0

    if-lt p0, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x1

    return p0
.end method

###### Class oe.g.b (oe.g$b)
.class public final Loe/g$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:Z


# virtual methods
.method public final clone()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    new-instance v0, Loe/g$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x200

    iput v1, v0, Loe/g$b;->a:I

    const/16 v1, 0x2000

    iput v1, v0, Loe/g$b;->b:I

    iput v1, v0, Loe/g$b;->c:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Loe/g$b;->d:Z

    iget v1, p0, Loe/g$b;->a:I

    iput v1, v0, Loe/g$b;->a:I

    iget v1, p0, Loe/g$b;->b:I

    iput v1, v0, Loe/g$b;->b:I

    iget v1, p0, Loe/g$b;->c:I

    iput v1, v0, Loe/g$b;->c:I

    iget-boolean v1, p0, Loe/g$b;->d:Z

    iput-boolean v1, v0, Loe/g$b;->d:Z

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Loe/g$b;

    if-nez v0, :cond_5

    goto :goto_21

    :cond_5
    check-cast p1, Loe/g$b;

    iget v0, p0, Loe/g$b;->a:I

    iget v1, p1, Loe/g$b;->a:I

    if-ne v0, v1, :cond_21

    iget v0, p0, Loe/g$b;->b:I

    iget v1, p1, Loe/g$b;->b:I

    if-ne v0, v1, :cond_21

    iget v0, p0, Loe/g$b;->c:I

    iget v1, p1, Loe/g$b;->c:I

    if-ne v0, v1, :cond_21

    iget-boolean v0, p0, Loe/g$b;->d:Z

    iget-boolean p1, p1, Loe/g$b;->d:Z

    if-ne v0, p1, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    :goto_21
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Loe/g$b;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Loe/g$b;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Loe/g$b;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Loe/g$b;->d:Z

    add-int/2addr v0, v1

    return v0
.end method

###### Class oe.g.c (oe.g$c)
.class public final Loe/g$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Z

.field public b:Z

.field public c:Ljava/nio/charset/CodingErrorAction;

.field public d:Ljava/nio/charset/CodingErrorAction;

.field public e:I

.field public f:I

.field public g:I


# virtual methods
.method public final clone()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    new-instance v0, Loe/g$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Loe/g$c;->a:Z

    iput-boolean v1, v0, Loe/g$c;->b:Z

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    iput-object v1, v0, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    iput-object v1, v0, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    const v1, 0x7fffffff

    iput v1, v0, Loe/g$c;->e:I

    const/16 v1, 0x2000

    iput v1, v0, Loe/g$c;->f:I

    iput v1, v0, Loe/g$c;->g:I

    iget-boolean v1, p0, Loe/g$c;->a:Z

    iput-boolean v1, v0, Loe/g$c;->a:Z

    iget-boolean v1, p0, Loe/g$c;->b:Z

    iput-boolean v1, v0, Loe/g$c;->b:Z

    iget-object v1, p0, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    iput-object v1, v0, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    iget-object v1, p0, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    iput-object v1, v0, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    iget v1, p0, Loe/g$c;->e:I

    iput v1, v0, Loe/g$c;->e:I

    iget v1, p0, Loe/g$c;->f:I

    iput v1, v0, Loe/g$c;->f:I

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Loe/g$c;

    if-nez v0, :cond_5

    goto :goto_33

    :cond_5
    check-cast p1, Loe/g$c;

    iget-boolean v0, p0, Loe/g$c;->a:Z

    iget-boolean v1, p1, Loe/g$c;->a:Z

    if-ne v0, v1, :cond_33

    iget-boolean v0, p0, Loe/g$c;->b:Z

    iget-boolean v1, p1, Loe/g$c;->b:Z

    if-ne v0, v1, :cond_33

    iget-object v0, p0, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    iget-object v1, p1, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    if-ne v0, v1, :cond_33

    iget-object v0, p0, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    iget-object v1, p1, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    if-ne v0, v1, :cond_33

    iget v0, p0, Loe/g$c;->e:I

    iget v1, p1, Loe/g$c;->e:I

    if-ne v0, v1, :cond_33

    iget v0, p0, Loe/g$c;->g:I

    iget v1, p1, Loe/g$c;->g:I

    if-ne v0, v1, :cond_33

    iget v0, p0, Loe/g$c;->f:I

    iget p1, p1, Loe/g$c;->f:I

    if-ne v0, p1, :cond_33

    const/4 p1, 0x1

    return p1

    :cond_33
    :goto_33
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget-boolean v0, p0, Loe/g$c;->a:Z

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Loe/g$c;->b:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    const/4 v2, 0x0

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_1f
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Loe/g$c;->e:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Loe/g$c;->f:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Loe/g$c;->g:I

    add-int/2addr v0, v1

    return v0
.end method
