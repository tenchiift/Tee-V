###### Class nc.b (nc.b)
.class public final Lnc/b;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lwc/h<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Ljava/io/File;

.field public final b:Lnc/c;


# direct methods
.method public constructor <init>(Ljava/io/File;Lnc/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnc/b;->a:Ljava/io/File;

    iput-object p2, p0, Lnc/b;->b:Lnc/c;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance v0, Lnc/b$b;

    invoke-direct {v0, p0}, Lnc/b$b;-><init>(Lnc/b;)V

    return-object v0
.end method

###### Class nc.b.a (nc.b$a)
.class public abstract Lnc/b$a;
.super Lnc/b$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

###### Class nc.b.C0287b (nc.b$b)
.class public final Lnc/b$b;
.super Ldc/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnc/b$b$a;,
        Lnc/b$b$b;,
        Lnc/b$b$c;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldc/c<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field public final c:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lnc/b$c;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lnc/b;


# direct methods
.method public constructor <init>(Lnc/b;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnc/b$b;->d:Lnc/b;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lnc/b$b;->c:Ljava/util/ArrayDeque;

    iget-object p1, p1, Lnc/b;->a:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-virtual {p0, p1}, Lnc/b$b;->b(Ljava/io/File;)Lnc/b$a;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void

    :cond_1c
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2b

    new-instance v1, Lnc/b$b$b;

    invoke-direct {v1, p1}, Lnc/b$c;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void

    :cond_2b
    const/4 p1, 0x2

    iput p1, p0, Ldc/c;->a:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    :goto_0
    iget-object v0, p0, Lnc/b$b;->c:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnc/b$c;

    if-nez v1, :cond_c

    const/4 v0, 0x0

    goto :goto_37

    :cond_c
    invoke-virtual {v1}, Lnc/b$c;->a()Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_16

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    goto :goto_0

    :cond_16
    iget-object v1, v1, Lnc/b$c;->a:Ljava/io/File;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    const v3, 0x7fffffff

    if-lt v1, v3, :cond_2e

    goto :goto_36

    :cond_2e
    invoke-virtual {p0, v2}, Lnc/b$b;->b(Ljava/io/File;)Lnc/b$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    goto :goto_0

    :cond_36
    :goto_36
    move-object v0, v2

    :goto_37
    if-eqz v0, :cond_3f

    iput-object v0, p0, Ldc/c;->b:Ljava/lang/Object;

    const/4 v0, 0x1

    iput v0, p0, Ldc/c;->a:I

    return-void

    :cond_3f
    const/4 v0, 0x2

    iput v0, p0, Ldc/c;->a:I

    return-void
.end method

.method public final b(Ljava/io/File;)Lnc/b$a;
    .registers 4

    iget-object v0, p0, Lnc/b$b;->d:Lnc/b;

    iget-object v0, v0, Lnc/b;->b:Lnc/c;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_19

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    new-instance v0, Lnc/b$b$a;

    invoke-direct {v0, p1}, Lnc/b$c;-><init>(Ljava/io/File;)V

    return-object v0

    :cond_13
    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_19
    new-instance v0, Lnc/b$b$c;

    invoke-direct {v0, p1}, Lnc/b$c;-><init>(Ljava/io/File;)V

    return-object v0
.end method

###### Class nc.b.C0287b.a (nc.b$b$a)
.class public final Lnc/b$b$a;
.super Lnc/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public b:Z

.field public c:[Ljava/io/File;

.field public d:I

.field public e:Z


# virtual methods
.method public final a()Ljava/io/File;
    .registers 6

    iget-boolean v0, p0, Lnc/b$b$a;->e:Z

    iget-object v1, p0, Lnc/b$c;->a:Ljava/io/File;

    const/4 v2, 0x1

    if-nez v0, :cond_15

    iget-object v0, p0, Lnc/b$b$a;->c:[Ljava/io/File;

    if-nez v0, :cond_15

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lnc/b$b$a;->c:[Ljava/io/File;

    if-nez v0, :cond_15

    iput-boolean v2, p0, Lnc/b$b$a;->e:Z

    :cond_15
    iget-object v0, p0, Lnc/b$b$a;->c:[Ljava/io/File;

    if-eqz v0, :cond_25

    iget v3, p0, Lnc/b$b$a;->d:I

    array-length v4, v0

    if-ge v3, v4, :cond_25

    add-int/lit8 v1, v3, 0x1

    iput v1, p0, Lnc/b$b$a;->d:I

    aget-object v0, v0, v3

    return-object v0

    :cond_25
    iget-boolean v0, p0, Lnc/b$b$a;->b:Z

    if-nez v0, :cond_2c

    iput-boolean v2, p0, Lnc/b$b$a;->b:Z

    return-object v1

    :cond_2c
    const/4 v0, 0x0

    return-object v0
.end method

###### Class nc.b.C0287b.C0288b (nc.b$b$b)
.class public final Lnc/b$b$b;
.super Lnc/b$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public b:Z


# virtual methods
.method public final a()Ljava/io/File;
    .registers 2

    iget-boolean v0, p0, Lnc/b$b$b;->b:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, p0, Lnc/b$b$b;->b:Z

    iget-object v0, p0, Lnc/b$c;->a:Ljava/io/File;

    return-object v0
.end method

###### Class nc.b.C0287b.c (nc.b$b$c)
.class public final Lnc/b$b$c;
.super Lnc/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public b:Z

.field public c:[Ljava/io/File;

.field public d:I


# virtual methods
.method public final a()Ljava/io/File;
    .registers 6

    iget-boolean v0, p0, Lnc/b$b$c;->b:Z

    iget-object v1, p0, Lnc/b$c;->a:Ljava/io/File;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnc/b$b$c;->b:Z

    return-object v1

    :cond_a
    iget-object v0, p0, Lnc/b$b$c;->c:[Ljava/io/File;

    const/4 v2, 0x0

    if-eqz v0, :cond_16

    iget v3, p0, Lnc/b$b$c;->d:I

    array-length v4, v0

    if-ge v3, v4, :cond_15

    goto :goto_16

    :cond_15
    return-object v2

    :cond_16
    :goto_16
    if-nez v0, :cond_24

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lnc/b$b$c;->c:[Ljava/io/File;

    if-eqz v0, :cond_23

    array-length v0, v0

    if-nez v0, :cond_24

    :cond_23
    return-object v2

    :cond_24
    iget-object v0, p0, Lnc/b$b$c;->c:[Ljava/io/File;

    iget v1, p0, Lnc/b$b$c;->d:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lnc/b$b$c;->d:I

    aget-object v0, v0, v1

    return-object v0
.end method

###### Class nc.b.c (nc.b$c)
.class public abstract Lnc/b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# instance fields
.field public final a:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnc/b$c;->a:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/io/File;
.end method
