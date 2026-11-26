###### Class ie.b (ie.b)
.class public abstract Lie/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:[B

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;


# direct methods
.method public constructor <init>(I[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lie/b;->a:I

    array-length p1, p2

    iput p1, p0, Lie/b;->b:I

    iput-object p2, p0, Lie/b;->c:[B

    return-void
.end method

.method public constructor <init>([B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lie/a$b;->b:Lie/a$b;

    const/4 v0, 0x3

    iput v0, p0, Lie/b;->a:I

    array-length v0, p1

    iput v0, p0, Lie/b;->b:I

    iput-object p1, p0, Lie/b;->c:[B

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/lang/StringBuilder;
.end method

.method public abstract b()Lie/a$b;
.end method

.method public abstract c()Ljava/lang/CharSequence;
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lie/b;->d:Ljava/lang/String;

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lie/b;->c()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lie/b;->d:Ljava/lang/String;

    :cond_e
    iget-object v0, p0, Lie/b;->d:Ljava/lang/String;

    return-object v0
.end method
