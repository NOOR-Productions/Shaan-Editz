# Media optimization report

Combined media: **361.14 MiB → 193.88 MiB**. Saved **167.26 MiB (46.3%)**. This compares the same 18 source videos plus 14 original thumbnails with all 18 final videos plus 18 WebP thumbnails.

Largest final video: **55.36 MiB**. All final videos are below the conservative 90 MiB ceiling.

Existing site video total was 142.28 MiB; final video total including the four additions is 193.06 MiB.

## Videos

| Video | Before MiB | After MiB | Reduction | Processing |
|---|---:|---:|---:|---|
| AI-Edit.mp4 | 14.25 | 14.25 | 0.0% | unchanged |
| AI_Edit2.mp4 | 1.51 | 1.51 | 0.0% | unchanged |
| YouTube_Intro.mp4 | 5.52 | 5.52 | 0.0% | unchanged |
| YouTube_Intro2.mp4 | 3.31 | 3.31 | 0.0% | unchanged |
| cinematic.mp4 | 0.75 | 0.75 | 0.0% | unchanged |
| fashion.mp4 | 7.58 | 7.58 | 0.0% | unchanged |
| podcast.mp4 | 1.60 | 1.60 | 0.0% | unchanged |
| promo.mp4 | 9.43 | 9.43 | 0.0% | unchanged |
| reel.mp4 | 8.42 | 8.42 | 0.0% | unchanged |
| reel2.mp4 | 35.53 | 14.06 | 60.4% | H.264 fast preset, CRF 19 |
| reel3.mp4 | 4.49 | 4.49 | 0.0% | unchanged |
| reel4.mp4 | 1.57 | 1.57 | 0.0% | unchanged |
| talking-head.mp4 | 3.44 | 3.44 | 0.0% | unchanged |
| talkinghead2.mp4 | 44.87 | 17.86 | 60.2% | H.264 fast preset, CRF 18 |
| motion-graphics.mp4 | 3.09 | 3.09 | -0.0% | copy |
| real-estate-tour.mp4 | 143.90 | 55.36 | 61.5% | H.264 veryfast preset, CRF 18 |
| real-estate-townhouse.mp4 | 64.50 | 34.21 | 47.0% | H.264 fast preset, CRF 18 |
| real-estate-story.mp4 | 6.59 | 6.60 | -0.1% | copy |

CRF 18 protects fine text and detailed footage in talkinghead2, the townhouse edit, and the 60 fps property tour. CRF 19 balances quality and size for reel2. The long 60 fps tour uses the veryfast preset at CRF 18 in two frame-aligned portions to stay within terminal execution limits; the encoded video is joined without re-encoding and the original audio is copied in full. All 4760 decoded frames have continuous 60 fps timestamps, including the join. Other encodes use fast. The other 12 existing videos remain byte-for-byte unchanged; two new lower-bitrate clips use lossless stream copying. No resolution or frame-rate reduction was applied. Existing color tags were preserved, including the motion-graphics clip’s full range. Audio packets are unchanged and audio/video start offsets were compared.

## Source analysis

| Source | Duration seconds | Resolution | Frame rate | Video bitrate | Codec |
|---|---:|---|---|---:|---|
| AI-Edit.mp4 | 46.186000 | 1080×1920 | 30/1 | 2448438 | h264 |
| AI_Edit2.mp4 | 21.116667 | 1280×720 | 60/1 | 486147 | h264 |
| YouTube_Intro.mp4 | 23.300000 | 1280×720 | 60/1 | 1877137 | h264 |
| YouTube_Intro2.mp4 | 14.070998 | 1280×720 | 60/1 | 1862865 | h264 |
| cinematic.mp4 | 18.157007 | 720×1280 | 30/1 | 262436 | h264 |
| fashion.mp4 | 29.639002 | 720×1280 | 30/1 | 2040636 | h264 |
| podcast.mp4 | 31.266667 | 720×1280 | 30/1 | 322162 | h264 |
| promo.mp4 | 34.480998 | 1080×1920 | 30/1 | 2174122 | h264 |
| reel.mp4 | 45.866667 | 720×1280 | 30/1 | 1434048 | h264 |
| reel2.mp4 | 33.233333 | 1080×1920 | 30/1 | 8840146 | h264 |
| reel3.mp4 | 17.832993 | 720×1280 | 60/1 | 2004850 | h264 |
| reel4.mp4 | 41.173000 | 720×1280 | 30/1 | 213257 | h264 |
| talking-head.mp4 | 54.600000 | 720×1280 | 25/1 | 455265 | h264 |
| talkinghead2.mp4 | 42.500000 | 1080×1904 | 30/1 | 8727540 | h264 |
| VID-20261124-WA0037.mp4 | 14.500000 | 1280×720 | 30/1 | 1585409 | h264 |
| Real Estate.mp4 | 79.333333 | 1080×1920 | 60/1 | 15020225 | h264 |
| Real ESTATE Edit.mp4 | 27.366667 | 1080×1920 | 30/1 | 19428244 | h264 |
| Real estate Edit .mp4 | 35.059274 | 720×1280 | 30/1 | 1510757 | h264 |

## Thumbnails

| Thumbnail | Before bytes | After bytes | Reduction |
|---|---:|---:|---:|
| AI-Edit.webp | 51965 | 38104 | 26.7% |
| AI_Edit2.webp | 70729 | 31366 | 55.7% |
| YouTube_Intro.webp | 161588 | 121286 | 24.9% |
| YouTube_Intro2.webp | 154246 | 123418 | 20.0% |
| cinematic.webp | 12304 | 6560 | 46.7% |
| fashion.webp | 33575 | 19728 | 41.2% |
| podcast.webp | 42584 | 21362 | 49.8% |
| promo.webp | 31954 | 20220 | 36.7% |
| reel.webp | 78560 | 53184 | 32.3% |
| reel2.webp | 40590 | 26722 | 34.2% |
| reel3.webp | 66405 | 59454 | 10.5% |
| reel4.webp | 22005 | 10916 | 50.4% |
| talking-head.webp | 25173 | 12930 | 48.6% |
| talkinghead2.webp | 32736 | 21534 | 34.2% |
| motion-graphics.webp | New | 87366 | — |
| real-estate-tour.webp | New | 35944 | — |
| real-estate-townhouse.webp | New | 85750 | — |
| real-estate-story.webp | New | 86952 | — |

Existing thumbnails use WebP quality 82, with original image dimensions preserved. New thumbnails use quality 92 at a maximum 960-pixel edge, with the video aspect ratio preserved. Selected timestamps are recorded in thumbnails.json. Frames were visually reviewed to avoid black frames, transitions, and blur.

## Integration and validation

The new categories are Real Estate (three clips) and Motion Graphics (one clip). All 18 source and thumbnail references resolve. The existing layout, typography, and animation are preserved. Active desktop pagination loads its thumbnail images explicitly because native lazy loading can miss transformed 3D cards; other thumbnails remain lazy-loaded. Videos still receive their source URL only on opening and unload on closing.

All output videos have fast-start MP4 metadata, H.264 video and AAC audio. Encoding outputs passed full FFmpeg decode checks. Frame counts, dimensions, frame rate, color tags, duration and audio data were checked against original sources. See results.json for per-file output probes and checks; before.json contains complete original FFprobe metadata and SHA-256 hashes.

Browser verification is recorded in browser-validation.json. It checks no initial MP4 requests, filtering, playback, unloading and responsive overflow. Desktop functional checks use the animated layout with reduced motion enabled; tablet and phone checks use the static layout. The initial design inspector flagged existing style choices; those were retained as requested.

quality-samples.json records three one-second SSIM samples per re-encoded clip plus a sample spanning the tour’s join; quality-comparison.jpg shows 100% center crops side by side. These are representative checks, not a guarantee of mathematical identity or a full client visual review.

## Reuse and recovery

Use `bash scripts/optimize-media.sh SOURCE OUTPUT.mp4 copy` to remux compatible H.264/AAC inputs for fast start. Replace `copy` with an individually selected CRF for re-encoding. Set `MEDIA_PRESET=veryfast` for long clips when execution time is constrained; the default is fast. The script refuses source overwrites, unsupported HDR/chroma conversions, non-AAC audio, corrupt output, and outputs at or above 90 MiB. Always inspect the result before accepting a future trial.

The original Downloads files were never modified. Full repository backup: `/home/abdus/Shaan_Portfolio-backups/pre-v2-20261129/repository`. The adjacent original.bundle was verified. See RECOVERY.md for the original commit and retained uncommitted-work stash. All changes and checkpoints are local on v2-media-optimization; main remains at d11c910. Nothing was merged, pushed, or deployed. The original ZIP remains locally preserved and ignored. Reports, scripts and temporary work are excluded from Jekyll output.

Final sampled SSIM range: **0.975316–0.998533** across 13 one-second samples. The tour sample spanning the join scored **0.991501**. Original/optimized crops were visually reviewed.

Desktop (18 clips) and tablet checks completed successfully before the browser runner reached its execution limit. The phone check was run separately; the combined results retain this provenance.
