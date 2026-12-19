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
        removeButton.innerHTML = '<i class="fa-solid fa-trash"></i>';
        removeButton.className = 'remove-button';
        removeButton.onclick = () => this.removeCellButton(id)
        controls.appendChild(removeButton);

        const clearButton = document.createElement('button');
        clearButton.innerHTML = '<i class="fa-solid fa-arrow-left"></i>';
        clearButton.className = 'clear-button';
        clearButton.title = 'Remove video';
        controls.appendChild(clearButton);

        const emptyCellControls = document.createElement('div');
        emptyCellControls.className = 'empty-cell-controls';

        const addVideoButton = document.createElement('button');
        addVideoButton.className = 'add-video-button';
        addVideoButton.textContent = 'Add Video';
        emptyCellControls.appendChild(addVideoButton);

        cell.appendChild(emptyCellControls);

        clearButton.onclick = (event) => {
            event.stopPropagation();
            this.removePlayer(id);
        };

        cell.addEventListener('click', () => {
            console.log('Cell event received!');
            this.showControls(cell);
        });

        addVideoButton.onclick = () => {
            this.showAddVideoDialog(id);
        }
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
    
        this.youtubeManager.createPlayer(cell, videoId, (state) => {
            if(state === YT.PlayerState.PAUSED) {
                this.showControls(cell.element);
            }
            else if(state === YT.PlayerState.PLAYING) {
                this.hideControls(cell.element);
            }
        });

        const emptyCellControls = cell.element.querySelector('.empty-cell-controls');
        emptyCellControls.style.display = 'none';
    }

    removeCellButton(id) {
        this.removeCell(id);
    }

    showControls(cell) {
        const controls = cell.querySelector('.cell-controls');

        console.log('Cell clicked:', cell.id);
        console.log('Controls found:', controls);

        controls.style.opacity = '1';
        controls.querySelectorAll('button').forEach(button => {
            button.style.pointerEvents = 'auto';    
        });
    }

    hideControls(cell) {
        const controls = cell.querySelector('.cell-controls');
        controls.style.opacity = '0';
        controls.querySelectorAll('button').forEach(button => {
            button.style.pointerEvents = 'none';
        })
    }

    removePlayer(id) {
        const cell = this.cells.find(cell => cell.id === id);
        if(!cell) {
            console.log("Cell not found: ", id);
            return;
        }
        if(cell.player) {
            cell.player.destroy();
            cell.player = null;
        }
        const playerDiv = cell.element.querySelector('.youtube-player');
        if(playerDiv) {
            playerDiv.remove();
        }

        const emptyCellControls = cell.element.querySelector('.empty-cell-controls');
        emptyCellControls.style.display = 'flex';
    }

    showAddVideoDialog(id) {
        const url = prompt('Enter Youtube URL: ');
        if(url == null) {
            return;
        }

        if(url.trim() === '') {
            alert('Please enter a YouTube URL.');
            return;
        }

        const videoId = this.youtubeManager.getYoutubeVideoId(url);
        if(!videoId) {
            alert('Invalid YouTube URL.');
            return;
        }

        this.loadVideo(id, videoId);
    }
}

