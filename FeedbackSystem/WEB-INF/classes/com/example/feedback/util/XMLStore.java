package com.example.feedback.util;

import java.io.*;
import java.nio.file.*;
import java.util.*;
import javax.xml.parsers.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

import org.w3c.dom.*;

/**
 * Minimal XML store: each feedback is saved as a separate XML file inside a directory.
 * Files named feedback-<uuid>.xml
 */
public class XMLStore {
    private final Path dir;

    public XMLStore(String dirPath) throws IOException {
        dir = Paths.get(dirPath);
        if (!Files.exists(dir)) Files.createDirectories(dir);
    }

    public String saveFeedback(Map<String, String> data) throws Exception {
        String uuid = UUID.randomUUID().toString();
        Path file = dir.resolve("feedback-" + uuid + ".xml");

        DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
        DocumentBuilder db = dbf.newDocumentBuilder();
        Document doc = db.newDocument();

        Element root = doc.createElement("feedback");
        doc.appendChild(root);

        for (Map.Entry<String, String> e : data.entrySet()) {
            Element el = doc.createElement(e.getKey());
            el.setTextContent(e.getValue() == null ? "" : e.getValue());
            root.appendChild(el);
        }

        TransformerFactory tf = TransformerFactory.newInstance();
        Transformer t = tf.newTransformer();
        t.setOutputProperty(OutputKeys.INDENT, "yes");
        try (FileOutputStream fos = new FileOutputStream(file.toFile())) {
            t.transform(new DOMSource(doc), new StreamResult(fos));
        }

        return file.toString();
    }

    public List<Path> listFeedbackFiles() throws IOException {
        List<Path> list = new ArrayList<>();
        try (DirectoryStream<Path> ds = Files.newDirectoryStream(dir, "feedback-*.xml")) {
            for (Path p : ds) list.add(p);
        }
        return list;
    }

    public Document readDocument(Path file) throws Exception {
        DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
        DocumentBuilder db = dbf.newDocumentBuilder();
        return db.parse(file.toFile());
    }
}
