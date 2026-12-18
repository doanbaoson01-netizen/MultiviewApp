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

        cell.element.innerHTML = '';
    
        this.youtubeManager.createPlayer(cell, videoId);
    }
}

