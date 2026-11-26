###### Class fc.a (fc.a)
.class public final synthetic Lfc/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lmf/g$b;


# direct methods
.method public synthetic constructor <init>(Lmf/g$b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfc/a;->a:Lmf/g$b;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    if-ne p1, p2, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    if-nez p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    if-nez p2, :cond_c

    const/4 p1, -0x1

    return p1

    :cond_c
    iget-object v0, p0, Lfc/a;->a:Lmf/g$b;

    invoke-virtual {v0, p1, p2}, Lmf/g$b;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method
