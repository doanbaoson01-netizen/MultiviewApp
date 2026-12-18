class CellManager {
    constructor(container, youtubeManager) {
        this.container = container;
        this.youtubeManager = youtubeManager;

        this.cells = [];
        this.nextId = 0;
    }

    addCell() {
        const id = this.nextId++;
        const cell = document.createElement('div');
        cell.className = 'video-cell';
        cell.id = 'cell' + id;

        this.container.appendChild(cell);

        this.cells.push({
            id: id,
            element: cell,
            player: null
        });

        const controls = document.createElement('div');
        controls.className = 'cell-controls';
        cell.appendChild(controls);
        const removeButton = document.createElement('button');
        removeButton.textContent = 'X';
        removeButton.onclick = () => this.removeCellButton(id)
        controls.appendChild(removeButton);

        cell.addEventListener('click', () => {
            this.showControls(cell);
        });
        cell.addEventListener('click', () => {
            console.log('Cell event received!');
            this.showControls(cell);
        });
    }

    removeCell(id) {
        const index = this.cells.findIndex(cell => cell.id === id);
        if(index !== -1) {
            const cell = this.cells[index];
            if (cell.player) {
                cell.player.destroy();
            }

            cell.element.remove();
            this.cells.splice(index, 1);
        }
    }

    loadVideo(id, videoId) {
        const cell = this.cells.find(cell => cell.id === id);
        if(!cell) {
            console.log('Cell not found: ', id);
            return;
        }
        if(cell.player) {
            cell.player.destroy();
            cell.player = null;
        }

        const playerDiv = cell.element.querySelector('.youtube-player');
        if(playerDiv) playerDiv.remove();
    
        this.youtubeManager.createPlayer(cell, videoId);
    }

    removeCellButton(id) {
        this.removeCell(id);
    }

    showControls(cell) {
        const controls = cell.querySelector('.cell-controls');

        console.log('Cell clicked:', cell.id);
        console.log('Controls found:', controls);

        controls.style.opacity = '1';
        controls.style.pointerEvents = 'auto';

        clearTimeout(controls.hideTimer);

        controls.hideTimer = setTimeout(() => {
            controls.style.opacity = '0';
            controls.style.pointerEvents = 'none';
        }, 3000);
    }
}

