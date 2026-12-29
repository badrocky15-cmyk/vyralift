# VYRALIFT — YouTube Channel Intelligence & Growth Analysis

## Scope
VYRALIFT is an analytics and content-research tool for channels the owner authorizes. It does not access YouTube internal systems, private competitor analytics, ranking signals, or hidden recommendation code. It does not generate or manipulate views, subscribers, likes, comments, watch time, or revenue.

## Data sources
- YouTube Data API v3: public channel/video metadata and public counters where available.
- YouTube Analytics API: private analytics only after the channel owner completes Google OAuth consent.
- YouTube Reporting API: scheduled bulk reports where supported and authorized.
- Manual research: publicly visible competitor videos, titles, upload dates, thumbnails, and public engagement.

Official docs:
- https://developers.google.com/youtube/v3
- https://developers.google.com/youtube/analytics
- https://developers.google.com/youtube/reporting/

## Analysis modules
1. Channel health: views, subscribers, uploads, and trends.
2. Video performance: views, likes, comments, watch time, average view duration, average view percentage.
3. Audience: country and date breakdowns where YouTube makes the metrics available.
4. Discovery: traffic-source reports and reach metrics where supported.
5. Subscriber conversion: subscribers gained/lost by video where available.
6. Competitor research: public-only comparison of topics, titles, publishing cadence, and public engagement.
7. Content recommendations: evidence-based suggestions for hooks, titles, thumbnails, topic clusters, and upload experiments.
8. Experiment tracking: compare a video's performance against the channel's own historical baseline.

## Important data limitations
- OAuth is required for private channel analytics.
- Analytics API data is not guaranteed to be real-time; processing delays can occur.
- Public competitor data does not reveal private retention, impressions, revenue, audience demographics, or subscriber conversion.
- Recommendations are estimates, not guarantees of viral reach.

## Security
- Never commit OAuth client secrets, access tokens, refresh tokens, API keys, or database credentials.
- Store secrets only in Cloudflare environment variables/secrets.
- Request read-only OAuth scopes unless a separately approved feature truly requires more.
- Keep user data private and allow disconnect/revocation.

## Initial build sequence
1. Confirm Google Cloud project, enable YouTube Data API v3 and YouTube Analytics API.
2. Configure OAuth consent and a read-only callback flow.
3. Build authenticated channel sync and persist authorized analytics.
4. Add public competitor research.
5. Add dashboard charts, comparisons, and recommendations.
6. Deploy to Cloudflare after environment bindings and OAuth redirect URLs are configured.

## Current implementation status
Planning baseline committed. OAuth, database, dashboard, scheduled sync, and Cloudflare deployment are not yet configured or verified.
