###### Class i6.c (i6.c)
.class public final Li6/c;
.super Ljava/lang/Object;

# interfaces
.implements Li6/f$a;


# instance fields
.field public final a:[I

.field public final b:[Lg6/z;


# direct methods
.method public constructor <init>([I[Lg6/z;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li6/c;->a:[I

    iput-object p2, p0, Li6/c;->b:[Lg6/z;

    return-void
.end method


# virtual methods
.method public final a(I)Ll5/w;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Li6/c;->a:[I

    array-length v2, v1

    if-ge v0, v2, :cond_12

    aget v1, v1, v0

    if-ne p1, v1, :cond_f

    iget-object p1, p0, Li6/c;->b:[Lg6/z;

    aget-object p1, p1, v0

    return-object p1

    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unmatched track of type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BaseMediaChunkOutput"

    invoke-static {v0, p1}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ll5/g;

    invoke-direct {p1}, Ll5/g;-><init>()V

    return-object p1
.end method
