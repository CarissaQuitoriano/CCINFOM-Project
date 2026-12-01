// 1. Search box: hides table rows that do not match (only filters rows already on the page).
const search = document.getElementById('search');
if (search) {
    search.addEventListener('input', () => {
        const term = search.value.trim().toLowerCase();
        let shown = 0;
        document.querySelectorAll('tbody tr[data-row]').forEach(row => {
            const text = Array.from(row.querySelectorAll('td[data-search]'), td => td.textContent).join(' ');
            const match = text.toLowerCase().includes(term);
            row.classList.toggle('d-none', !match);
            if (match) shown++;
        });
        document.getElementById('count').textContent = shown;
        document.getElementById('no-match').classList.toggle('d-none', shown > 0);
    });
}

// 2. Add form: AddSchool/AddDevice reply with plain text, so send it with fetch and stay on the page.
const addForm = document.getElementById('add-form');
if (addForm) {
    addForm.addEventListener('submit', async event => {
        event.preventDefault();
        const error = document.getElementById('add-error');
        const save = addForm.querySelector('[type="submit"]');
        error.classList.add('d-none');
        save.disabled = true;
        try {
            // URLSearchParams is the format that request.getParameter() can read.
            const response = await fetch(addForm.getAttribute('action'), {
                method: 'POST',
                body: new URLSearchParams(new FormData(addForm))
            });
            if (!response.ok) throw new Error(await response.text());
            location.reload();
        } catch (e) {
            // Show only text, never HTML, from the server.
            const message = e.message.trim().startsWith('<') ? '' : e.message;
            error.textContent = message || 'Could not save. Check the values and the server log.';
            error.classList.remove('d-none');
            save.disabled = false;
        }
    });
}
