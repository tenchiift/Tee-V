package org.codehaus.stax2.io;

import java.io.File;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;

/* JADX INFO: loaded from: classes.dex */
public class Stax2FileResult extends Stax2ReferentialResult {
    final File mFile;

    public Stax2FileResult(File file) {
        this.mFile = file;
    }

    @Override // org.codehaus.stax2.io.Stax2ReferentialResult, org.codehaus.stax2.io.Stax2Result
    public OutputStream constructOutputStream() throws IOException {
        return new FileOutputStream(this.mFile);
    }

    @Override // org.codehaus.stax2.io.Stax2ReferentialResult, org.codehaus.stax2.io.Stax2Result
    public Writer constructWriter() throws IOException {
        String encoding = getEncoding();
        return (encoding == null || encoding.length() <= 0) ? new FileWriter(this.mFile) : new OutputStreamWriter(constructOutputStream(), encoding);
    }

    public File getFile() {
        return this.mFile;
    }
}
