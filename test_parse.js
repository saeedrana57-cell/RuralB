const fs = require('fs');
const xlsx = require('xlsx');

try {
    const jsContent = fs.readFileSync('C:\\Users\\dell\\Desktop\\Rana Saeed Nasir\\Rural\\data.js', 'utf8');
    // jsContent is `window.AMI_B64 = '...';`
    const b64 = jsContent.substring(jsContent.indexOf("'") + 1, jsContent.lastIndexOf("'"));
    console.log("Extracted b64 length:", b64.length);

    const workbook = xlsx.read(b64, { type: 'base64' });
    console.log("Workbook sheets:", workbook.SheetNames);
    const worksheet = workbook.Sheets[workbook.SheetNames[0]];
    const excelData = xlsx.utils.sheet_to_json(worksheet, { header: 1, defval: "" });
    console.log("Parsed rows count:", excelData.length);
} catch (e) {
    console.error("Error:", e);
}
