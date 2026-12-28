class CellManager {
    constructor(container, youtubeManager) {
        console.log('CellManager script loaded');
        this.container = container;
        this.youtubeManager = youtubeManager;
        this.dialog = document.getElementById('add-video-dialog');
        this.urlInput = document.getElementById('youtube-url');

        this.cells = [];
        this.nextId = 0;
        this.selectedCellId = null;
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
            player: null,
            channelId: null,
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
            cell.channelId = null;
            cell.element.remove();
            this.cells.splice(index, 1);
            this.notifyOccupiedChannels();
        }
    }

    loadVideo(id, videoId, channelId = null) {
        const cell = this.cells.find(cell => cell.id === id);
        if(!cell) {
            console.log('Cell not found: ', id);
            return;
        }
        if(cell.player) {
            cell.player.destroy();
            cell.player = null;
        }
        cell.channelId = channelId;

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
        this.notifyOccupiedChannels();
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
            cell.channelId = null;
            cell.player = null;
        }
        const playerDiv = cell.element.querySelector('.youtube-player');
        if(playerDiv) {
            playerDiv.remove();
        }

        const emptyCellControls = cell.element.querySelector('.empty-cell-controls');
        emptyCellControls.style.display = 'flex';
        this.notifyOccupiedChannels();
    }

    showAddVideoDialog(id) {
        this.selectedCellId = id;
        this.dialog.style.display = 'flex';
    }

    setupDialog() {
        document.getElementById('cancel').onclick = () => {
            this.dialog.style.display = 'none';
        };

        document.getElementById('confirm-add-video').onclick = () => {
            console.log('1. Add button clicked');
            const url = this.urlInput.value.trim();
            console.log('2. URL:', url);
            if(url === '') {
                alert('Please enter a YouTube URL');
                return;
            }

            const videoId = this.youtubeManager.getYoutubeVideoId(url);
            console.log('3. Video ID:', videoId);
            if(!videoId) {
                alert('Invalid YouTube URL!');
                return;
            }
            console.log('4. Selected cell:', this.selectedCellId);

            this.loadVideo(this.selectedCellId, videoId);

            console.log('5. Video loading requested');

            this.dialog.style.display = 'none';
            this.urlInput.value = '';
        }
    }

    notifyOccupiedChannels() {
        const channelIds = [
            ...new Set(
                this.cells.map(cell => cell.channelId).filter(channelId => channelId !== null)
            )
        ];
        CellChannel.postMessage(JSON.stringify(channelIds));
    }

    addVideoToNextEmptyCell(videoId, channelId) {
        const emptyCell = this.cells.find(cell => cell.player === null);

        if(emptyCell) {
            this.loadVideo(emptyCell.id, videoId, channelId);
        } else {
            this.addCell();
            const newCell = this.cells[this.cells.length - 1];
            this.loadVideo(newCell.id, videoId, channelId);
        }
    }
}

