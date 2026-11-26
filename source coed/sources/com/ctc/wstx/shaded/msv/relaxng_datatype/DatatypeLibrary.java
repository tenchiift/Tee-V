package com.ctc.wstx.shaded.msv.relaxng_datatype;

/* JADX INFO: loaded from: classes.dex */
public interface DatatypeLibrary {
    Datatype createDatatype(String str) throws DatatypeException;

    DatatypeBuilder createDatatypeBuilder(String str) throws DatatypeException;
}
