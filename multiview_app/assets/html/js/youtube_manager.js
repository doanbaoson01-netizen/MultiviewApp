class YoutubeManager {
    createPlayer(cell, videoId, onStateChange) {
        console.log('YoutubeManager script loaded');
        const playerDiv = document.createElement('div');
        playerDiv.id = 'player' + cell.id;
        playerDiv.className = 'youtube-player';

        cell.element.appendChild(playerDiv);
        cell.player = new YT.Player(playerDiv.id, {
            width: '100%',
            height: '100%',
            videoId: videoId,
            playerVars: {
                autoplay: 0,
                controls: 1,
                playsinline: 1,
                origin: window.location.origin
            },
            events: {
                onReady: function(event) {
                    console.log('Player ' + cell.id + ' is ready!');
                    onStateChange(YT.PlayerState.PAUSED);
                },
                onStateChange: function(event) {
                    onStateChange(event.data);
                },
                onError: function(event) {
                    console.log('Youtube error: ', event.data);
                }
            }
        })
    }

    getYoutubeVideoId(url) {
        try {
            const parsedUrl = new URL(url);
            let videoId = null;

            if(parsedUrl.hostname === 'youtu.be') {
                videoId = parsedUrl.pathname.substring(1);
            }
            else if(parsedUrl.hostname.includes('youtube.com')) {
                videoId = parsedUrl.searchParams.get('v');
                if(!videoId) {
                    const match = parsedUrl.pathname.match(/^\/(embed|shorts|live)\/([^/]+)/);
                    if(match) {
                        videoId = match[2];
                    }
                }
            }
            return videoId && /^[a-zA-Z0-9_-]{11}$/.test(videoId) ? videoId : null;
        } catch(error) {
            return null;
        }
    }
}
window.youtubeManager = new YoutubeManager();