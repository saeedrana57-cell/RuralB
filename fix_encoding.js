const fs = require('fs');

try {
    const fileContent = fs.readFileSync('C:\\Users\\dell\\Desktop\\Rana Saeed Nasir\\Rural\\index.html', 'utf8');
    // The file was read by PowerShell as Windows-1252 and saved as UTF-8.
    // So current characters are the Windows-1252 misinterpretations of the original UTF-8 bytes.
    // Node's 'binary' encoding is essentially Windows-1252 / ISO-8859-1 (it maps 0-255 directly to buffer bytes).
    const buffer = Buffer.from(fileContent, 'binary');
    const fixedContent = buffer.toString('utf8');

    // Save it back
    fs.writeFileSync('C:\\Users\\dell\\Desktop\\Rana Saeed Nasir\\Rural\\index.html', fixedContent, 'utf8');
    console.log("Fixed Mojibake!");
} catch (e) {
    console.error("Error:", e);
}
