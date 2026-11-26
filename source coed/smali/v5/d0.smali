###### Class v5.d0 (v5.d0)
.class public interface abstract Lv5/d0;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(Ld7/g0;Ll5/j;Lv5/d0$c;)V
.end method

.method public abstract b()V
.end method

.method public abstract c(ILd7/x;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation
.end method

###### Class v5.d0.a (v5.d0$a)
.class public final Lv5/d0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:[B


# direct methods
.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/d0$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lv5/d0$a;->b:[B

    return-void
.end method

###### Class v5.d0.b (v5.d0$b)
.class public final Lv5/d0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lv5/d0$a;",
            ">;"
        }
    .end annotation
.end field

.field public final c:[B


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/ArrayList;[B)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lv5/d0$b;->a:Ljava/lang/String;

    if-nez p3, :cond_a

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_e

    :cond_a
    invoke-static {p3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :goto_e
    iput-object p1, p0, Lv5/d0$b;->b:Ljava/util/List;

    iput-object p4, p0, Lv5/d0$b;->c:[B

    return-void
.end method

###### Class v5.d0.c (v5.d0$c)
.class public final Lv5/d0$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public d:I

.field public e:Ljava/lang/String;


# direct methods
.method public constructor <init>(II)V
    .registers 4

    const/high16 v0, -0x80000000

    invoke-direct {p0, v0, p1, p2}, Lv5/d0$c;-><init>(III)V

    return-void
.end method

.method public constructor <init>(III)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    const/high16 v1, -0x80000000

    if-eq p1, v1, :cond_10

    const-string v2, "/"

    invoke-static {p1, v2}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_11

    :cond_10
    move-object p1, v0

    :goto_11
    iput-object p1, p0, Lv5/d0$c;->a:Ljava/lang/String;

    iput p2, p0, Lv5/d0$c;->b:I

    iput p3, p0, Lv5/d0$c;->c:I

    iput v1, p0, Lv5/d0$c;->d:I

    iput-object v0, p0, Lv5/d0$c;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget v0, p0, Lv5/d0$c;->d:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_9

    iget v0, p0, Lv5/d0$c;->b:I

    goto :goto_c

    :cond_9
    iget v1, p0, Lv5/d0$c;->c:I

    add-int/2addr v0, v1

    :goto_c
    iput v0, p0, Lv5/d0$c;->d:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lv5/d0$c;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lv5/d0$c;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lv5/d0$c;->e:Ljava/lang/String;

    return-void
.end method

.method public final b()V
    .registers 3

    iget v0, p0, Lv5/d0$c;->d:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "generateNewId() must be called before retrieving ids."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
