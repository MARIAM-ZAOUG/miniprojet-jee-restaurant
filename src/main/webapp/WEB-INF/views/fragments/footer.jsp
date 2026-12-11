<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:if test="${not empty sessionScope.utilisateurConnecte}">
        </main>
        <footer>
            Application Web de Gestion de Restaurant — Mini-Projet MVC &amp; Jakarta EE (EST Khenifra)
        </footer>
    </div>
</c:if>


<div id="deleteModal" class="modal-overlay">
    <div class="modal-box">
        <div class="modal-icon">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h3>Confirmer la suppression</h3>
        <p id="deleteModalMsg">Voulez-vous vraiment supprimer cet élément ? Cette action est irréversible.</p>
        <div class="modal-actions">
            <button type="button" class="btn-secondary" onclick="closeDeleteModal()">Annuler</button>
            <a id="confirmDeleteBtn" href="#" class="btn-danger">Supprimer</a>
        </div>
    </div>
</div>

<script>
    function openDeleteModal(url, message) {
        document.getElementById('confirmDeleteBtn').href = url;
        document.getElementById('deleteModalMsg').textContent = message;
        document.getElementById('deleteModal').classList.add('show');
        return false;
    }

    function closeDeleteModal() {
        document.getElementById('deleteModal').classList.remove('show');
    }

    document.getElementById('deleteModal').addEventListener('click', function(e) {
        if (e.target === this) closeDeleteModal();
    });
</script>
<script>
  
    function applyTheme() {
        const isDark = localStorage.getItem('theme') === 'dark';
        document.body.classList.toggle('dark-mode', isDark);
        const icon = document.querySelector('#themeToggle i');
        if (icon) {
            icon.className = isDark ? 'fa-solid fa-sun' : 'fa-solid fa-moon';
        }
    }
    function toggleTheme() {
        const isDark = document.body.classList.toggle('dark-mode');
        localStorage.setItem('theme', isDark ? 'dark' : 'light');
        applyTheme();
    }
    applyTheme();


    document.querySelectorAll('.alert-success, .alert-error').forEach(toast => {
        setTimeout(() => {
            toast.classList.add('toast-hide');
            setTimeout(() => toast.remove(), 400);
        }, 4000);
    });

    function exportTableToCSV(tableSelector, filename) {
        const rows = document.querySelectorAll(tableSelector + ' tr');
        let csv = [];
        rows.forEach(row => {
            const cols = row.querySelectorAll('th, td');
            let rowData = [];
            for (let i = 0; i < cols.length - 1; i++) { // تجاهل عمود Actions
                let text = cols[i].innerText.replace(/(\r\n|\n|\r)/gm, ' ').trim();
                rowData.push('"' + text.replace(/"/g, '""') + '"');
            }
            csv.push(rowData.join(';'));
        });
        const blob = new Blob(['\uFEFF' + csv.join('\n')], { type: 'text/csv;charset=utf-8;' });
        const link = document.createElement('a');
        link.href = URL.createObjectURL(blob);
        link.download = filename;
        link.click();
    }
</script>
</body>
</html>