###### Class de.b (de.b)
.class public abstract Lde/b;
.super Ljava/lang/IllegalStateException;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    iput-object p1, p0, Lde/b;->a:Ljava/lang/String;

    return-void
.end method

###### Class de.b.a (de.b$a)
.class public final Lde/b$a;
.super Lde/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final b:[B


# direct methods
.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    invoke-direct {p0, p1}, Lde/b;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lde/b$a;->b:[B

    return-void
.end method


# virtual methods
.method public final getMessage()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lde/b$a;->b:[B

    array-length v0, v0

    add-int/lit16 v0, v0, -0xff

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The DNS name \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lde/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' exceeds the maximum name length of 255 octets by "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " octets."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class de.b.C0216b (de.b$b)
.class public final Lde/b$b;
.super Lde/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1}, Lde/b;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lde/b$b;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getMessage()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lde/b$b;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3f

    const-string v2, "\' contains the label \'"

    const-string v3, "\' which exceeds the maximum label length of 63 octets by "

    const-string v4, "The DNS name \'"

    iget-object v5, p0, Lde/b;->a:Ljava/lang/String;

    invoke-static {v4, v5, v2, v0, v3}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " octets."

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
