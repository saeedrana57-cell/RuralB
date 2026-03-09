// Initialize intersection observer for scroll animations
document.addEventListener("DOMContentLoaded", () => {
    const observerOptions = {
        threshold: 0.1,
        rootMargin: "0px 0px -50px 0px"
    };

    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);

    // Apply animation to elements
    const elementsToAnimate = document.querySelectorAll('.department, .staff-card, .official');

    elementsToAnimate.forEach(el => {
        el.style.opacity = '0';
        el.style.transform = 'translateY(30px)';
        el.style.transition = 'all 0.6s ease-out';
        observer.observe(el);
    });

    // Add ripple effect to buttons
    const buttons = document.querySelectorAll('.btn');
    buttons.forEach(btn => {
        btn.addEventListener('click', function (e) {
            let x = e.clientX - e.target.offsetLeft;
            let y = e.clientY - e.target.offsetTop;

            let ripples = document.createElement('span');
            ripples.style.left = x + 'px';
            ripples.style.top = y + 'px';
            ripples.style.position = 'absolute';
            ripples.style.background = 'rgba(255, 255, 255, 0.5)';
            ripples.style.transform = 'translate(-50%, -50%)';
            ripples.style.pointerEvents = 'none';
            ripples.style.borderRadius = '50%';
            ripples.style.animation = 'animate 1s linear';

            this.appendChild(ripples);

            setTimeout(() => {
                ripples.remove()
            }, 1000);
        });
    });
});

// Adding a keyframe style dynamically for the button ripple
const style = document.createElement('style');
style.innerHTML = `
    .btn { position: relative; overflow: hidden; }
    @keyframes animate {
        0% { width: 0px; height: 0px; opacity: 0.5; }
        100% { width: 500px; height: 500px; opacity: 0; }
    }
`;
document.head.appendChild(style);

// Function to toggle staff tables in departments
function toggleStaff(id) {
    const container = document.getElementById(id);
    if (container.classList.contains('active')) {
        container.classList.remove('active');
    } else {
        // Close all other open tables
        document.querySelectorAll('.staff-table-container').forEach(el => {
            el.classList.remove('active');
        });
        container.classList.add('active');
    }
}

/* ====== UNION MODAL SCRIPT ====== */
function openUnionModal() {
    const modal = document.getElementById('unionModal');
    modal.style.display = 'flex';
    // Small delay to allow display flex to apply before adding opacity class for animation
    setTimeout(() => {
        modal.classList.add('show');
    }, 10);
}

function closeUnionModal() {
    const modal = document.getElementById('unionModal');
    modal.classList.remove('show');
    setTimeout(() => {
        modal.style.display = 'none';
    }, 400); // Wait for transition to finish
}

// Close modal when clicking outside of it
window.addEventListener('click', function (event) {
    const modal = document.getElementById('unionModal');
    if (event.target === modal) {
        closeUnionModal();
    }
});

/* ====== EXCEL FILE PARSING & SEARCH ====== */
let excelDataSets = [];

function initAMI() {
    try {
        excelDataSets = [];
        let count = 0;
        let b64Array = window.AMI_B64_ARRAY || (window.AMI_B64 ? [window.AMI_B64] : []);

        if (b64Array.length > 0) {
            b64Array.forEach((b64) => {
                const cleanB64 = String(b64).replace(/\s/g, '');
                const workbook = XLSX.read(cleanB64, { type: 'base64' });
                const firstSheetName = workbook.SheetNames[0];
                const worksheet = workbook.Sheets[firstSheetName];
                const sheetData = XLSX.utils.sheet_to_json(worksheet, { header: 1, defval: "" });

                if (sheetData.length > 0) {
                    // Find header row: assuming it's the first row with at least 3 non-empty values
                    let headerIndex = 0;
                    for (let i = 0; i < Math.min(10, sheetData.length); i++) {
                        let nonEmpties = sheetData[i].filter(cell => cell !== "").length;
                        if (nonEmpties >= 3) {
                            headerIndex = i;
                            break;
                        }
                    }

                    let headers = sheetData[headerIndex];
                    let rows = sheetData.slice(headerIndex + 1).filter(row => row && row.some(cell => cell !== ""));

                    if (rows.length > 0) {
                        excelDataSets.push({ headers: headers, rows: rows });
                        count += rows.length;
                    }
                }
            });

            const statusEl = document.getElementById("dataStatus");
            if (statusEl) {
                statusEl.innerText = "میٹر ڈیٹا کامیابی سے لوڈ ہو گیا۔ (" + count + " میٹرز)";
                statusEl.style.color = "#86efac"; // light green
            }
        } else {
            const statusEl = document.getElementById("dataStatus");
            if (statusEl) {
                statusEl.innerText = "میٹر ڈیٹا فائل میں نہیں ملا۔";
                statusEl.style.color = "#fca5a5"; // light red
            }
        }
    } catch (error) {
        console.error("Error parsing embedded Excel data:", error);
        const statusEl = document.getElementById("dataStatus");
        if (statusEl) {
            statusEl.innerText = "ڈیٹا لوڈ کرنے میں خرابی!";
            statusEl.style.color = "#fca5a5"; // light red
        }
    }

    // Add Enter key listener to search input
    let mInput = document.getElementById("meterInput");
    if (mInput) {
        mInput.addEventListener("keypress", function (event) {
            if (event.key === "Enter") {
                event.preventDefault();
                searchMeter();
            }
        });
    }
}

// Run initialization
if (document.readyState === 'loading') {
    document.addEventListener("DOMContentLoaded", initAMI);
} else {
    initAMI();
}

window.searchMeter = function () {
    let inputEl = document.getElementById("meterInput");
    if (!inputEl) {
        console.error("meterInput element not found!");
        return;
    }

    let input = inputEl.value;
    console.log("Search clicked, raw input:", input);

    input = input ? String(input).trim().toLowerCase() : "";
    let resultContainer = document.getElementById("meterResult");

    if (input === "") {
        resultContainer.style.display = "none";
        return;
    }

    if (excelDataSets.length === 0) {
        resultContainer.innerHTML = '<p style="color: #fca5a5; font-size: 1.2rem; padding: 1rem;">ڈیٹا لوڈ نہیں ہو سکا، براہ کرم ایڈمن سے رابطہ کریں۔</p>';
        resultContainer.style.display = "block";
        return;
    }

    let foundResults = [];

    excelDataSets.forEach(dataSet => {
        let matches = dataSet.rows.filter(row => {
            if (!row) return false;
            return row.some(cell => {
                if (cell === null || cell === undefined) return false;
                return String(cell).toLowerCase().includes(input);
            });
        });
        if (matches.length > 0) {
            foundResults.push({ headers: dataSet.headers, rows: matches });
        }
    });

    if (foundResults.length > 0) {
        let html = '<div class="meter-cards-container" style="display: flex; flex-direction: column; gap: 1.5rem;">';

        foundResults.forEach(resultObj => {
            let headers = resultObj.headers;
            resultObj.rows.forEach((row) => {
                html += '<div class="meter-card" style="background: rgba(15, 23, 42, 0.7); padding: 1.5rem; text-align: right; border-right: 4px solid var(--primary); border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.3);">';
                html += '<div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem;">';
                for (let i = 0; i < Math.max(headers.length, row.length); i++) {
                    let header = headers[i] || '-';
                    let cellVal = row[i];
                    let displayVal = cellVal !== "" && cellVal !== undefined && cellVal !== null ? cellVal : '-';

                    // Don't show empty fields without headers
                    if (header === '-' && displayVal === '-') continue;

                    html += `
                        <div class="meter-detail-item" style="background: rgba(255,255,255,0.05); padding: 0.8rem; border-radius: 8px; border: 1px solid rgba(255,255,255,0.05);">
                            <div style="font-size: 0.85rem; color: var(--primary); margin-bottom: 0.3rem;">${header}</div>
                            <div style="font-size: 1rem; color: var(--text-light); font-weight: bold; word-break: break-word;">${displayVal}</div>
                        </div>
                    `;
                }
                html += '</div></div>';
            });
        });

        html += '</div>';
        resultContainer.innerHTML = html;
        resultContainer.style.display = "block";
    } else {
        resultContainer.innerHTML = '<p style="color: #fca5a5; font-size: 1.2rem; padding: 2rem; text-align: center;">اس میٹر نمبر کا کوئی ریکارڈ نہیں ملا۔ (No record found)</p>';
        resultContainer.style.display = "block";
    }
}
