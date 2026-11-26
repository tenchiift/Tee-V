###### Class e4.o (e4.o)
.class public final Le4/o;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:F

.field public final g:I

.field public final h:I

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIFIIILjava/lang/String;Ljava/lang/String;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Le4/o;->a:Ljava/lang/String;

    iput-object p2, p0, Le4/o;->b:Ljava/lang/String;

    iput p3, p0, Le4/o;->d:I

    iput p4, p0, Le4/o;->e:I

    iput p5, p0, Le4/o;->f:F

    iput p6, p0, Le4/o;->g:I

    iput p7, p0, Le4/o;->h:I

    iput p8, p0, Le4/o;->c:I

    iput-object p9, p0, Le4/o;->j:Ljava/lang/String;

    iput-object p10, p0, Le4/o;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-eqz p1, :cond_1a

    const-class v0, Le4/o;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_f

    goto :goto_1a

    :cond_f
    check-cast p1, Le4/o;

    iget-object p1, p1, Le4/o;->a:Ljava/lang/String;

    iget-object v0, p0, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1a
    :goto_1a
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

###### Class e4.o.a (e4.o$a)
.class public final Le4/o$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Le4/o;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Le4/o;

    check-cast p2, Le4/o;

    iget p2, p2, Le4/o;->c:I

    iget p1, p1, Le4/o;->c:I

    sub-int/2addr p2, p1

    return p2
.end method
