###### Class m4.i (m4.i)
.class public final Lm4/i;
.super Ljava/lang/Object;


# direct methods
.method public static a(ILb5/m;Z)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result v0

    if-eq v0, p0, :cond_21

    if-eqz p2, :cond_9

    goto :goto_56

    :cond_9
    new-instance p1, Lc4/b0;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "expected header type "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_21
    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p0

    const/16 v0, 0x76

    if-ne p0, v0, :cond_54

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p0

    const/16 v0, 0x6f

    if-ne p0, v0, :cond_54

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p0

    const/16 v0, 0x72

    if-ne p0, v0, :cond_54

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p0

    const/16 v0, 0x62

    if-ne p0, v0, :cond_54

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p0

    const/16 v0, 0x69

    if-ne p0, v0, :cond_54

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p0

    const/16 p1, 0x73

    if-eq p0, p1, :cond_52

    goto :goto_54

    :cond_52
    const/4 p0, 0x1

    return p0

    :cond_54
    :goto_54
    if-eqz p2, :cond_58

    :goto_56
    const/4 p0, 0x0

    return p0

    :cond_58
    new-instance p0, Lc4/b0;

    const-string p1, "expected characters \'vorbis\'"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class m4.i.a (m4.i$a)
.class public final Lm4/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

###### Class m4.i.b (m4.i$b)
.class public final Lm4/i$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lm4/i$b;->a:Z

    return-void
.end method

###### Class m4.i.c (m4.i$c)
.class public final Lm4/i$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:J

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:[B


# direct methods
.method public constructor <init>(IJIII[B)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lm4/i$c;->a:I

    iput-wide p2, p0, Lm4/i$c;->b:J

    iput p4, p0, Lm4/i$c;->c:I

    iput p5, p0, Lm4/i$c;->d:I

    iput p6, p0, Lm4/i$c;->e:I

    iput-object p7, p0, Lm4/i$c;->f:[B

    return-void
.end method
