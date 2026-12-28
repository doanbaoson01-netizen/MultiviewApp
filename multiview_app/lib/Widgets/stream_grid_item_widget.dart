import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Receiver%20models/stream_data.dart';

class StreamGridItemWidget extends StatefulWidget {
  final StreamData stream;
  final bool isOccupied;
  final void Function(String videoId, int channelId) onTap;
  const StreamGridItemWidget({super.key, required this.stream, required this.onTap, required this.isOccupied});

  @override
  State<StreamGridItemWidget> createState() => _StreamGridItemWidget();

}

class _StreamGridItemWidget extends State<StreamGridItemWidget> {
  late Timer _timer;
  DateTime now = DateTime.now();
  
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if(!mounted) return;
      setState(() {
        now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String formatDuration(Duration duration) {
    final totalMinutes = duration.inMinutes;

    if(totalMinutes < 60) {
      return '${totalMinutes < 1 ? 1 : totalMinutes}m';
    }

    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    final roundedHours = hours + (minutes >= 30 ? 1 : 0);
    
    return '${roundedHours}h';
  }

  String getTimerText() {
    final stream = widget.stream;
    if(stream.status == 'live') {
      if(stream.startActual == null) {
        return 'LIVE';
      }

      final elapsed = now.difference(stream.startActual!);
      return formatDuration(elapsed);
    }

    if(stream.status == 'upcoming') {
      if(stream.startScheduled == null) {
        return '--';
      }

      final remaining = stream.startScheduled!.difference(now);
      if(remaining.isNegative) {
        return '0m';
      }

      return formatDuration(remaining);
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final stream = widget.stream;
    final isLive = stream.status == 'live';
    return Center(
      child: SizedBox(
        width: 64, height: 64,
      
        child: GestureDetector( onTap: widget.isOccupied ? null : () => widget.onTap(stream.videoId, stream.channelId),
          child: Stack( clipBehavior: Clip.none,
          children: [
            Opacity(opacity: widget.isOccupied ? 0.4 : 1.0,
            child: CircleAvatar(
              radius: 34, 
              backgroundImage: stream.channelThumbnail !=null ? NetworkImage(stream.channelThumbnail!) : null,),),
            Positioned(right: 0, bottom: 0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: stream.status == 'live' ? Colors.red : Colors.grey, 
                  borderRadius: BorderRadius.circular(20)),
                child: Padding(padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 4,
                ),
                child: Text(getTimerText(), style: const TextStyle(color: Colors.white),),),
              )
            ),
          ] )
        )
      ),  
    );
  }
}

  