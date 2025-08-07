import 'package:wiki_movies/config/helpers/human_formats.dart';
import 'package:flutter/material.dart';

class RatingStar extends StatelessWidget {

  final double voteAverage;
  final double? popularity;
  
  const RatingStar({
    super.key, 
    required this.voteAverage, 
    this.popularity
  });

  @override
  Widget build(BuildContext context) {
    
    final textStyle = Theme.of(context).textTheme;

    return SizedBox(
      width: 140,
      child: Row(
        children: [
          Icon(Icons.star_half_outlined, color: Colors.yellow.shade800),
          //Text('$voteAverage', style: textStyle.bodyMedium?.copyWith(color: Colors.yellow.shade800)),
          Text(HumanFormats.number(voteAverage, 1), 
            style: textStyle.bodyMedium!.copyWith(color: Colors.yellow.shade800),
          ),
          //const SizedBox(width: 5,),
          const Spacer(),
          Text(popularity != null ? HumanFormats.number(popularity!, 1) : '', 
          style: textStyle.bodySmall) 
        ],
      ),
    );
  }
}