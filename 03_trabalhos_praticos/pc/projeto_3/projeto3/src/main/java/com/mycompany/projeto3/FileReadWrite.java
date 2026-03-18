package com.mycompany.projeto3;

import java.io.*;

public class FileReadWrite {

    private BufferedReader fr;
    private BufferedWriter fw;

    public void openRead(String fileName) throws IOException {
        fr = new BufferedReader(new FileReader(fileName));
    }

    public void openWrite(String fileName) throws IOException {
        fw = new BufferedWriter(new FileWriter(fileName));
    }

    public void close() throws IOException {
        fw.close();
    }

    public String fileReadLine() throws IOException {
        return fr.readLine();
    }

    public void fileWriteLine(String line) throws IOException {
        fw.write(line, 0, line.length());
        fw.newLine();
    }
}
