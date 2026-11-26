###### Class kd.l (kd.l)
.class public final Lkd/l;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/j;


# static fields
.field public static final c:Lkd/l$a;


# instance fields
.field public final a:Lkd/l$b;

.field public final b:Lnd/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lkd/l$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lkd/l;->c:Lkd/l$a;

    return-void
.end method

.method public constructor <init>(Lkd/l$b;Lnd/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkd/l;->a:Lkd/l$b;

    iput-object p2, p0, Lkd/l;->b:Lnd/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/OutputStream;)V
    .registers 3

    iget-object v0, p0, Lkd/l;->b:Lnd/c;

    invoke-virtual {v0, p1}, Lnd/c;->a(Ljava/io/OutputStream;)V

    return-void
.end method

.method public final b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lkd/l;->b:Lnd/c;

    iget-object v0, v0, Lnd/c;->a:Lnd/b;

    invoke-virtual {v0, p1}, Lnd/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final setHeader(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lkd/l;->b:Lnd/c;

    invoke-virtual {v0, p1, p2}, Lnd/c;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lkd/l;->b:Lnd/c;

    invoke-virtual {v0}, Lnd/c;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class kd.l.a (kd.l$a)
.class public final Lkd/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a()Lkd/l;
    .registers 4

    new-instance v0, Lkd/l$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lkd/g$a;->c:Lkd/g$a;

    iput-object v1, v0, Lkd/l$b;->a:Lkd/g$a;

    const/4 v1, 0x0

    iput v1, v0, Lkd/l$b;->b:I

    const-string v1, ""

    iput-object v1, v0, Lkd/l$b;->c:Ljava/lang/String;

    const-string v1, "HTTP/1.1"

    iput-object v1, v0, Lkd/l$b;->d:Ljava/lang/String;

    new-instance v1, Lkd/l;

    new-instance v2, Lnd/c;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lnd/c;-><init>(Lnd/c$b;Lnd/c;)V

    invoke-direct {v1, v0, v2}, Lkd/l;-><init>(Lkd/l$b;Lnd/c;)V

    return-object v1
.end method

###### Class kd.l.b (kd.l$b)
.class public final Lkd/l$b;
.super Ljava/lang/Object;

# interfaces
.implements Lnd/c$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Lkd/g$a;

.field public b:I

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;


# virtual methods
.method public final a()Z
    .registers 3

    iget-object v0, p0, Lkd/l$b;->a:Lkd/g$a;

    sget-object v1, Lkd/g$a;->d:Lkd/g$a;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final b()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lkd/l$b;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, p0, Lkd/l$b;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkd/l$b;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c(Ljava/lang/String;)V
    .registers 9

    const-string v0, " "

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    invoke-static {p1, v0, v1, v2}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v1, :cond_71

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lkd/l$b;->d:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v3, 0xa

    invoke-static {v3, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_6b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {}, Lkd/g$a;->values()[Lkd/g$a;

    move-result-object v3

    array-length v4, v3

    :goto_33
    if-ge v0, v4, :cond_3f

    aget-object v5, v3, v0

    iget v6, v5, Lkd/g$a;->a:I

    if-ne v6, v1, :cond_3c

    goto :goto_40

    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    :cond_3f
    const/4 v5, 0x0

    :goto_40
    sget-object v0, Lkd/g$a;->c:Lkd/g$a;

    if-eqz v5, :cond_45

    goto :goto_46

    :cond_45
    move-object v5, v0

    :goto_46
    if-eq v5, v0, :cond_5b

    iput-object v5, p0, Lkd/l$b;->a:Lkd/g$a;

    iget v0, v5, Lkd/g$a;->a:I

    iput v0, p0, Lkd/l$b;->b:I

    iget-object v0, v5, Lkd/g$a;->b:Ljava/lang/String;

    iput-object v0, p0, Lkd/l$b;->c:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lkd/l$b;->c:Ljava/lang/String;

    return-void

    :cond_5b
    const-string p1, "unexpected status code:"

    invoke-static {v1, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_71
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-eq p0, p1, :cond_2f

    instance-of v0, p1, Lkd/l$b;

    if-eqz v0, :cond_2d

    check-cast p1, Lkd/l$b;

    iget-object v0, p0, Lkd/l$b;->a:Lkd/g$a;

    iget-object v1, p1, Lkd/l$b;->a:Lkd/g$a;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget v0, p0, Lkd/l$b;->b:I

    iget v1, p1, Lkd/l$b;->b:I

    if-ne v0, v1, :cond_2d

    iget-object v0, p0, Lkd/l$b;->c:Ljava/lang/String;

    iget-object v1, p1, Lkd/l$b;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lkd/l$b;->d:Ljava/lang/String;

    iget-object p1, p1, Lkd/l$b;->d:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 p1, 0x0

    return p1

    :cond_2f
    :goto_2f
    const/4 p1, 0x1

    return p1
.end method

.method public final getVersion()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lkd/l$b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lkd/l$b;->a:Lkd/g$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lkd/l$b;->b:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lkd/l$b;->c:Ljava/lang/String;

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lkd/l$b;->d:Ljava/lang/String;

    if-eqz v2, :cond_27

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_27
    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StartLine(status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lkd/l$b;->a:Lkd/g$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", statusCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lkd/l$b;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reasonPhrase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkd/l$b;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkd/l$b;->d:Ljava/lang/String;

    const-string v2, ")"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
