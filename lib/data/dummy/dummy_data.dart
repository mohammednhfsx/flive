import '../models/league_model.dart';
import '../models/match_model.dart';
import '../models/news_model.dart';
import '../models/player_model.dart';
import '../models/team_model.dart';

/// Central dummy data provider simulating API responses.
class DummyData {
  DummyData._();

  // ── League logos (placeholder CDN) ──
  static const _plLogo =
      'https://upload.wikimedia.org/wikipedia/en/f/f2/Premier_League_Logo.svg';
  static const _laligaLogo =
      'https://upload.wikimedia.org/wikipedia/commons/5/54/LaLiga_EA_Sports_2023_Vertical_Logo.svg';
  static const _uclLogo =
      'https://upload.wikimedia.org/wikipedia/en/b/bf/UEFA_Champions_League_logo_2.svg';
  static const _serieALogo =
      'https://upload.wikimedia.org/wikipedia/commons/e/e9/Serie_A_logo_2022.svg';
  static const _bundesligaLogo =
      'https://upload.wikimedia.org/wikipedia/en/d/df/Bundesliga_logo_%282017%29.svg';

  // ── Team logos ──
  static const _arsenalLogo =
      'https://upload.wikimedia.org/wikipedia/en/5/53/Arsenal_FC.svg';
  static const _chelseaLogo =
      'https://upload.wikimedia.org/wikipedia/en/c/cc/Chelsea_FC.svg';
  static const _manCityLogo =
      'https://upload.wikimedia.org/wikipedia/en/e/eb/Manchester_City_FC_badge.svg';
  static const _manUtdLogo =
      'https://upload.wikimedia.org/wikipedia/en/7/7a/Manchester_United_FC_crest.svg';
  static const _liverpoolLogo =
      'https://upload.wikimedia.org/wikipedia/en/0/0c/Liverpool_FC.svg';
  static const _realMadridLogo =
      'https://upload.wikimedia.org/wikipedia/en/5/56/Real_Madrid_CF.svg';
  static const _barcelonaLogo =
      'https://upload.wikimedia.org/wikipedia/en/4/47/FC_Barcelona_%28crest%29.svg';
  static const _bayernLogo =
      'https://upload.wikimedia.org/wikipedia/commons/1/1b/FC_Bayern_M%C3%BCnchen_logo_%282017%29.svg';
  static const _psgLogo =
      'https://upload.wikimedia.org/wikipedia/en/a/a7/Paris_Saint-Germain_F.C..svg';
  static const _interLogo =
      'https://upload.wikimedia.org/wikipedia/commons/0/05/FC_Internazionale_Milano_2021.svg';

  static final List<LeagueModel> leagues = [
    const LeagueModel(
      id: 'pl',
      name: 'Premier League',
      logo: _plLogo,
      country: 'England',
      season: '2025/26',
    ),
    const LeagueModel(
      id: 'laliga',
      name: 'La Liga',
      logo: _laligaLogo,
      country: 'Spain',
      season: '2025/26',
    ),
    const LeagueModel(
      id: 'ucl',
      name: 'Champions League',
      logo: _uclLogo,
      country: 'Europe',
      season: '2025/26',
      type: 'international',
    ),
    const LeagueModel(
      id: 'seriea',
      name: 'Serie A',
      logo: _serieALogo,
      country: 'Italy',
      season: '2025/26',
    ),
    const LeagueModel(
      id: 'bundesliga',
      name: 'Bundesliga',
      logo: _bundesligaLogo,
      country: 'Germany',
      season: '2025/26',
    ),
  ];

  static final List<TeamModel> teams = [
    const TeamModel(
      id: 'arsenal',
      name: 'Arsenal',
      shortName: 'ARS',
      logo: _arsenalLogo,
      country: 'England',
      leagueId: 'pl',
      stadium: 'Emirates Stadium',
      manager: 'Mikel Arteta',
      founded: 1886,
    ),
    const TeamModel(
      id: 'chelsea',
      name: 'Chelsea',
      shortName: 'CHE',
      logo: _chelseaLogo,
      country: 'England',
      leagueId: 'pl',
      stadium: 'Stamford Bridge',
      manager: 'Enzo Maresca',
      founded: 1905,
    ),
    const TeamModel(
      id: 'mancity',
      name: 'Manchester City',
      shortName: 'MCI',
      logo: _manCityLogo,
      country: 'England',
      leagueId: 'pl',
      stadium: 'Etihad Stadium',
      manager: 'Pep Guardiola',
      founded: 1880,
    ),
    const TeamModel(
      id: 'manutd',
      name: 'Manchester United',
      shortName: 'MUN',
      logo: _manUtdLogo,
      country: 'England',
      leagueId: 'pl',
      stadium: 'Old Trafford',
      manager: 'Ruben Amorim',
      founded: 1878,
    ),
    const TeamModel(
      id: 'liverpool',
      name: 'Liverpool',
      shortName: 'LIV',
      logo: _liverpoolLogo,
      country: 'England',
      leagueId: 'pl',
      stadium: 'Anfield',
      manager: 'Arne Slot',
      founded: 1892,
    ),
    const TeamModel(
      id: 'realmadrid',
      name: 'Real Madrid',
      shortName: 'RMA',
      logo: _realMadridLogo,
      country: 'Spain',
      leagueId: 'laliga',
      stadium: 'Santiago Bernabéu',
      manager: 'Carlo Ancelotti',
      founded: 1902,
    ),
    const TeamModel(
      id: 'barcelona',
      name: 'Barcelona',
      shortName: 'BAR',
      logo: _barcelonaLogo,
      country: 'Spain',
      leagueId: 'laliga',
      stadium: 'Spotify Camp Nou',
      manager: 'Hansi Flick',
      founded: 1899,
    ),
    const TeamModel(
      id: 'bayern',
      name: 'Bayern Munich',
      shortName: 'BAY',
      logo: _bayernLogo,
      country: 'Germany',
      leagueId: 'bundesliga',
      stadium: 'Allianz Arena',
      manager: 'Vincent Kompany',
      founded: 1900,
    ),
    const TeamModel(
      id: 'psg',
      name: 'Paris Saint-Germain',
      shortName: 'PSG',
      logo: _psgLogo,
      country: 'France',
      leagueId: 'pl',
      stadium: 'Parc des Princes',
      manager: 'Luis Enrique',
      founded: 1970,
    ),
    const TeamModel(
      id: 'inter',
      name: 'Inter Milan',
      shortName: 'INT',
      logo: _interLogo,
      country: 'Italy',
      leagueId: 'seriea',
      stadium: 'San Siro',
      manager: 'Simone Inzaghi',
      founded: 1908,
    ),
  ];

  static List<MatchModel> get allMatches {
    final now = DateTime.now();
    return [
      // Live matches
      MatchModel(
        id: 'm1',
        homeTeamId: 'arsenal',
        awayTeamId: 'chelsea',
        homeTeamName: 'Arsenal',
        awayTeamName: 'Chelsea',
        homeTeamLogo: _arsenalLogo,
        awayTeamLogo: _chelseaLogo,
        leagueId: 'pl',
        leagueName: 'Premier League',
        leagueLogo: _plLogo,
        kickOff: now.subtract(const Duration(minutes: 67)),
        status: MatchStatus.live,
        homeScore: 2,
        awayScore: 1,
        minute: 67,
        venue: 'Emirates Stadium',
        referee: 'Michael Oliver',
        round: 'Matchday 38',
      ),
      MatchModel(
        id: 'm2',
        homeTeamId: 'realmadrid',
        awayTeamId: 'barcelona',
        homeTeamName: 'Real Madrid',
        awayTeamName: 'Barcelona',
        homeTeamLogo: _realMadridLogo,
        awayTeamLogo: _barcelonaLogo,
        leagueId: 'laliga',
        leagueName: 'La Liga',
        leagueLogo: _laligaLogo,
        kickOff: now.subtract(const Duration(minutes: 34)),
        status: MatchStatus.live,
        homeScore: 1,
        awayScore: 1,
        minute: 34,
        venue: 'Santiago Bernabéu',
        referee: 'Antonio Mateu Lahoz',
        round: 'Matchday 38',
      ),
      MatchModel(
        id: 'm3',
        homeTeamId: 'bayern',
        awayTeamId: 'psg',
        homeTeamName: 'Bayern Munich',
        awayTeamName: 'PSG',
        homeTeamLogo: _bayernLogo,
        awayTeamLogo: _psgLogo,
        leagueId: 'ucl',
        leagueName: 'Champions League',
        leagueLogo: _uclLogo,
        kickOff: now.subtract(const Duration(minutes: 78)),
        status: MatchStatus.live,
        homeScore: 3,
        awayScore: 2,
        minute: 78,
        venue: 'Allianz Arena',
        referee: 'Slavko Vinčić',
        round: 'Final',
      ),
      // Today's finished
      MatchModel(
        id: 'm4',
        homeTeamId: 'mancity',
        awayTeamId: 'liverpool',
        homeTeamName: 'Man City',
        awayTeamName: 'Liverpool',
        homeTeamLogo: _manCityLogo,
        awayTeamLogo: _liverpoolLogo,
        leagueId: 'pl',
        leagueName: 'Premier League',
        leagueLogo: _plLogo,
        kickOff: now.subtract(const Duration(hours: 3)),
        status: MatchStatus.finished,
        homeScore: 2,
        awayScore: 2,
        venue: 'Etihad Stadium',
        round: 'Matchday 38',
      ),
      MatchModel(
        id: 'm5',
        homeTeamId: 'manutd',
        awayTeamId: 'inter',
        homeTeamName: 'Man United',
        awayTeamName: 'Inter Milan',
        homeTeamLogo: _manUtdLogo,
        awayTeamLogo: _interLogo,
        leagueId: 'ucl',
        leagueName: 'Champions League',
        leagueLogo: _uclLogo,
        kickOff: now.subtract(const Duration(hours: 5)),
        status: MatchStatus.finished,
        homeScore: 1,
        awayScore: 0,
        venue: 'Old Trafford',
        round: 'Semi-Final',
      ),
      // Upcoming
      MatchModel(
        id: 'm6',
        homeTeamId: 'liverpool',
        awayTeamId: 'arsenal',
        homeTeamName: 'Liverpool',
        awayTeamName: 'Arsenal',
        homeTeamLogo: _liverpoolLogo,
        awayTeamLogo: _arsenalLogo,
        leagueId: 'pl',
        leagueName: 'Premier League',
        leagueLogo: _plLogo,
        kickOff: now.add(const Duration(hours: 2)),
        status: MatchStatus.upcoming,
        venue: 'Anfield',
        round: 'Matchday 1',
      ),
      MatchModel(
        id: 'm7',
        homeTeamId: 'barcelona',
        awayTeamId: 'bayern',
        homeTeamName: 'Barcelona',
        awayTeamName: 'Bayern Munich',
        homeTeamLogo: _barcelonaLogo,
        awayTeamLogo: _bayernLogo,
        leagueId: 'ucl',
        leagueName: 'Champions League',
        leagueLogo: _uclLogo,
        kickOff: now.add(const Duration(hours: 5)),
        status: MatchStatus.upcoming,
        venue: 'Spotify Camp Nou',
        round: 'Group Stage',
      ),
      MatchModel(
        id: 'm8',
        homeTeamId: 'chelsea',
        awayTeamId: 'mancity',
        homeTeamName: 'Chelsea',
        awayTeamName: 'Man City',
        homeTeamLogo: _chelseaLogo,
        awayTeamLogo: _manCityLogo,
        leagueId: 'pl',
        leagueName: 'Premier League',
        leagueLogo: _plLogo,
        kickOff: now.add(const Duration(days: 1)),
        status: MatchStatus.upcoming,
        venue: 'Stamford Bridge',
        round: 'Matchday 1',
      ),
      MatchModel(
        id: 'm9',
        homeTeamId: 'psg',
        awayTeamId: 'realmadrid',
        homeTeamName: 'PSG',
        awayTeamName: 'Real Madrid',
        homeTeamLogo: _psgLogo,
        awayTeamLogo: _realMadridLogo,
        leagueId: 'ucl',
        leagueName: 'Champions League',
        leagueLogo: _uclLogo,
        kickOff: now.add(const Duration(days: 2)),
        status: MatchStatus.upcoming,
        venue: 'Parc des Princes',
        round: 'Round of 16',
      ),
      MatchModel(
        id: 'm10',
        homeTeamId: 'inter',
        awayTeamId: 'manutd',
        homeTeamName: 'Inter Milan',
        awayTeamName: 'Man United',
        homeTeamLogo: _interLogo,
        awayTeamLogo: _manUtdLogo,
        leagueId: 'seriea',
        leagueName: 'Serie A',
        leagueLogo: _serieALogo,
        kickOff: now.add(const Duration(days: 3)),
        status: MatchStatus.upcoming,
        venue: 'San Siro',
        round: 'Matchday 1',
      ),
    ];
  }

  static List<MatchModel> get liveMatches =>
      allMatches.where((m) => m.isLive).toList();

  static List<MatchModel> get todayMatches => allMatches
      .where((m) =>
          m.isFinished ||
          (m.kickOff.day == DateTime.now().day &&
              m.kickOff.month == DateTime.now().month))
      .toList();

  static List<MatchModel> get upcomingMatches =>
      allMatches.where((m) => m.isUpcoming).toList();

  static MatchModel? getMatchById(String id) {
    try {
      return allMatches.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<MatchModel> getMatchesByLeague(String leagueId) =>
      allMatches.where((m) => m.leagueId == leagueId).toList();

  static TeamModel? getTeamById(String id) {
    try {
      return teams.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  static LeagueModel? getLeagueById(String id) {
    try {
      return leagues.firstWhere((l) => l.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<StandingModel> getStandings(String leagueId) {
    final leagueTeams = teams.where((t) => t.leagueId == leagueId).toList();
    if (leagueTeams.isEmpty) {
      return _defaultStandings();
    }
    return List.generate(leagueTeams.length, (i) {
      final team = leagueTeams[i];
      return StandingModel(
        position: i + 1,
        teamId: team.id,
        teamName: team.name,
        teamLogo: team.logo,
        played: 38 - i,
        won: 28 - i,
        drawn: 5,
        lost: 5 + i,
        goalsFor: 80 - i * 3,
        goalsAgainst: 30 + i * 2,
        points: (28 - i) * 3 + 5,
        form: _randomForm(),
        zone: i < 4
            ? 'ucl'
            : i >= leagueTeams.length - 3
                ? 'relegation'
                : null,
      );
    });
  }

  static List<StandingModel> _defaultStandings() => [
        StandingModel(
          position: 1,
          teamId: 'arsenal',
          teamName: 'Arsenal',
          teamLogo: _arsenalLogo,
          played: 38,
          won: 28,
          drawn: 5,
          lost: 5,
          goalsFor: 91,
          goalsAgainst: 29,
          points: 89,
          form: ['W', 'W', 'D', 'W', 'W'],
          zone: 'ucl',
        ),
        StandingModel(
          position: 2,
          teamId: 'mancity',
          teamName: 'Man City',
          teamLogo: _manCityLogo,
          played: 38,
          won: 27,
          drawn: 7,
          lost: 4,
          goalsFor: 96,
          goalsAgainst: 34,
          points: 88,
          form: ['W', 'D', 'W', 'W', 'L'],
          zone: 'ucl',
        ),
        StandingModel(
          position: 3,
          teamId: 'liverpool',
          teamName: 'Liverpool',
          teamLogo: _liverpoolLogo,
          played: 38,
          won: 24,
          drawn: 10,
          lost: 4,
          goalsFor: 86,
          goalsAgainst: 41,
          points: 82,
          form: ['D', 'W', 'W', 'D', 'W'],
          zone: 'ucl',
        ),
        StandingModel(
          position: 4,
          teamId: 'chelsea',
          teamName: 'Chelsea',
          teamLogo: _chelseaLogo,
          played: 38,
          won: 21,
          drawn: 9,
          lost: 8,
          goalsFor: 64,
          goalsAgainst: 43,
          points: 72,
          form: ['L', 'W', 'D', 'W', 'W'],
          zone: 'ucl',
        ),
        StandingModel(
          position: 5,
          teamId: 'manutd',
          teamName: 'Man United',
          teamLogo: _manUtdLogo,
          played: 38,
          won: 18,
          drawn: 9,
          lost: 11,
          goalsFor: 57,
          goalsAgainst: 58,
          points: 63,
          form: ['W', 'L', 'D', 'L', 'W'],
          zone: 'uel',
        ),
      ];

  static List<String> _randomForm() {
    const forms = ['W', 'D', 'L'];
    return List.generate(5, (i) => forms[i % 3]);
  }

  static List<TopScorerModel> getTopScorers(String leagueId) => [
        TopScorerModel(
          rank: 1,
          playerId: 'p1',
          playerName: 'Erling Haaland',
          playerPhoto:
              'https://upload.wikimedia.org/wikipedia/commons/0/07/Erling_Haaland_2023.jpg',
          teamName: 'Man City',
          teamLogo: _manCityLogo,
          goals: 27,
          assists: 5,
          appearances: 35,
        ),
        TopScorerModel(
          rank: 2,
          playerId: 'p2',
          playerName: 'Mohamed Salah',
          playerPhoto:
              'https://upload.wikimedia.org/wikipedia/commons/4/4a/Mohamed_Salah_2018.jpg',
          teamName: 'Liverpool',
          teamLogo: _liverpoolLogo,
          goals: 22,
          assists: 12,
          appearances: 37,
        ),
        TopScorerModel(
          rank: 3,
          playerId: 'p3',
          playerName: 'Bukayo Saka',
          playerPhoto:
              'https://upload.wikimedia.org/wikipedia/commons/7/7a/Bukayo_Saka_2021_%28cropped%29.jpg',
          teamName: 'Arsenal',
          teamLogo: _arsenalLogo,
          goals: 16,
          assists: 9,
          appearances: 36,
        ),
        TopScorerModel(
          rank: 4,
          playerId: 'p4',
          playerName: 'Cole Palmer',
          playerPhoto:
              'https://upload.wikimedia.org/wikipedia/commons/6/6e/Cole_Palmer_2023.jpg',
          teamName: 'Chelsea',
          teamLogo: _chelseaLogo,
          goals: 15,
          assists: 8,
          appearances: 34,
        ),
        TopScorerModel(
          rank: 5,
          playerId: 'p5',
          playerName: 'Alexander Isak',
          playerPhoto:
              'https://upload.wikimedia.org/wikipedia/commons/8/8e/Alexander_Isak_2019.jpg',
          teamName: 'Newcastle',
          teamLogo: _arsenalLogo,
          goals: 14,
          assists: 4,
          appearances: 32,
        ),
      ];

  static List<MatchEventModel> getMatchEvents(String matchId) => [
        const MatchEventModel(
          minute: 12,
          type: 'goal',
          playerName: 'Bukayo Saka',
          assistName: 'Martin Ødegaard',
          isHomeTeam: true,
        ),
        const MatchEventModel(
          minute: 34,
          type: 'goal',
          playerName: 'Cole Palmer',
          isHomeTeam: false,
        ),
        const MatchEventModel(
          minute: 45,
          type: 'yellow',
          playerName: 'Declan Rice',
          isHomeTeam: true,
        ),
        const MatchEventModel(
          minute: 58,
          type: 'goal',
          playerName: 'Gabriel Jesus',
          assistName: 'Bukayo Saka',
          isHomeTeam: true,
        ),
        const MatchEventModel(
          minute: 63,
          type: 'substitution',
          playerName: 'Raheem Sterling',
          isHomeTeam: false,
        ),
      ];

  static List<MatchStatsModel> getMatchStats() => [
        const MatchStatsModel(
          label: 'possession',
          homeValue: 58,
          awayValue: 42,
          isPercentage: true,
        ),
        const MatchStatsModel(
          label: 'shots',
          homeValue: 14,
          awayValue: 9,
        ),
        const MatchStatsModel(
          label: 'shots_on_target',
          homeValue: 6,
          awayValue: 4,
        ),
        const MatchStatsModel(
          label: 'corners',
          homeValue: 7,
          awayValue: 3,
        ),
        const MatchStatsModel(
          label: 'fouls',
          homeValue: 11,
          awayValue: 14,
        ),
        const MatchStatsModel(
          label: 'offsides',
          homeValue: 2,
          awayValue: 3,
        ),
        const MatchStatsModel(
          label: 'yellow_cards',
          homeValue: 2,
          awayValue: 3,
        ),
        const MatchStatsModel(
          label: 'red_cards',
          homeValue: 0,
          awayValue: 0,
        ),
      ];

  static List<CommentaryModel> getCommentary() => [
        const CommentaryModel(
          minute: 67,
          text: 'Saka finds space on the right wing and delivers a perfect cross!',
          isImportant: true,
        ),
        const CommentaryModel(
          minute: 65,
          text: 'Chelsea make a double substitution. Sterling and Jackson come on.',
        ),
        const CommentaryModel(
          minute: 58,
          text: 'GOAL! Gabriel Jesus heads home from Saka\'s cross! Arsenal 2-1 Chelsea',
          type: 'goal',
          isImportant: true,
        ),
        const CommentaryModel(
          minute: 45,
          text: 'Half time whistle. Arsenal lead 1-1 at the break.',
          type: 'half_time',
        ),
        const CommentaryModel(
          minute: 34,
          text: 'GOAL! Cole Palmer with a brilliant solo effort! 1-1',
          type: 'goal',
          isImportant: true,
        ),
        const CommentaryModel(
          minute: 12,
          text: 'GOAL! Saka opens the scoring with a curling finish! 1-0',
          type: 'goal',
          isImportant: true,
        ),
        const CommentaryModel(
          minute: 1,
          text: 'Kick off! Arsenal vs Chelsea at the Emirates.',
          type: 'kick_off',
        ),
      ];

  static LineupModel getHomeLineup() => const LineupModel(
        formation: '4-3-3',
        coach: 'Mikel Arteta',
        startingXI: [
          LineupPlayerModel(
            id: 'p1',
            name: 'Raya',
            number: 22,
            position: 'GK',
            rating: 7.2,
          ),
          LineupPlayerModel(
            id: 'p2',
            name: 'White',
            number: 4,
            position: 'RB',
            rating: 7.5,
          ),
          LineupPlayerModel(
            id: 'p3',
            name: 'Saliba',
            number: 2,
            position: 'CB',
            rating: 7.8,
          ),
          LineupPlayerModel(
            id: 'p4',
            name: 'Gabriel',
            number: 6,
            position: 'CB',
            rating: 7.4,
          ),
          LineupPlayerModel(
            id: 'p5',
            name: 'Timber',
            number: 12,
            position: 'LB',
            rating: 7.1,
          ),
          LineupPlayerModel(
            id: 'p6',
            name: 'Ødegaard',
            number: 8,
            position: 'CM',
            rating: 8.2,
            isCaptain: true,
          ),
          LineupPlayerModel(
            id: 'p7',
            name: 'Rice',
            number: 41,
            position: 'CDM',
            rating: 7.9,
          ),
          LineupPlayerModel(
            id: 'p8',
            name: 'Trossard',
            number: 19,
            position: 'CM',
            rating: 7.0,
          ),
          LineupPlayerModel(
            id: 'p9',
            name: 'Saka',
            number: 7,
            position: 'RW',
            rating: 8.5,
          ),
          LineupPlayerModel(
            id: 'p10',
            name: 'Jesus',
            number: 9,
            position: 'ST',
            rating: 7.6,
          ),
          LineupPlayerModel(
            id: 'p11',
            name: 'Martinelli',
            number: 11,
            position: 'LW',
            rating: 7.3,
          ),
        ],
        substitutes: [
          LineupPlayerModel(
            id: 'p12',
            name: 'Turner',
            number: 30,
            position: 'GK',
          ),
          LineupPlayerModel(
            id: 'p13',
            name: 'Kiwior',
            number: 15,
            position: 'CB',
          ),
          LineupPlayerModel(
            id: 'p14',
            name: 'Jorginho',
            number: 20,
            position: 'CM',
          ),
          LineupPlayerModel(
            id: 'p15',
            name: 'Nketiah',
            number: 14,
            position: 'ST',
          ),
        ],
      );

  static LineupModel getAwayLineup() => const LineupModel(
        formation: '4-2-3-1',
        coach: 'Enzo Maresca',
        startingXI: [
          LineupPlayerModel(
            id: 'p20',
            name: 'Sánchez',
            number: 1,
            position: 'GK',
            rating: 6.8,
          ),
          LineupPlayerModel(
            id: 'p21',
            name: 'James',
            number: 24,
            position: 'RB',
            rating: 7.0,
          ),
          LineupPlayerModel(
            id: 'p22',
            name: 'Fofana',
            number: 29,
            position: 'CB',
            rating: 6.9,
          ),
          LineupPlayerModel(
            id: 'p23',
            name: 'Colwill',
            number: 6,
            position: 'CB',
            rating: 7.1,
          ),
          LineupPlayerModel(
            id: 'p24',
            name: 'Cucurella',
            number: 3,
            position: 'LB',
            rating: 6.7,
          ),
          LineupPlayerModel(
            id: 'p25',
            name: 'Caicedo',
            number: 25,
            position: 'CDM',
            rating: 7.3,
          ),
          LineupPlayerModel(
            id: 'p26',
            name: 'Fernández',
            number: 8,
            position: 'CDM',
            rating: 7.2,
          ),
          LineupPlayerModel(
            id: 'p27',
            name: 'Palmer',
            number: 20,
            position: 'CAM',
            rating: 8.1,
          ),
          LineupPlayerModel(
            id: 'p28',
            name: 'Madueke',
            number: 11,
            position: 'RW',
            rating: 6.5,
          ),
          LineupPlayerModel(
            id: 'p29',
            name: 'Jackson',
            number: 15,
            position: 'ST',
            rating: 6.8,
          ),
          LineupPlayerModel(
            id: 'p30',
            name: 'Sterling',
            number: 7,
            position: 'LW',
            rating: 6.6,
          ),
        ],
        substitutes: [
          LineupPlayerModel(
            id: 'p31',
            name: 'Petrović',
            number: 28,
            position: 'GK',
          ),
          LineupPlayerModel(
            id: 'p32',
            name: 'Disasi',
            number: 2,
            position: 'CB',
          ),
          LineupPlayerModel(
            id: 'p33',
            name: 'Gallagher',
            number: 23,
            position: 'CM',
          ),
        ],
      );

  static H2HModel getH2H() => H2HModel(
        homeWins: 8,
        draws: 4,
        awayWins: 6,
        recentMatches: [
          H2HMatchModel(
            date: DateTime(2025, 11, 10),
            homeTeam: 'Chelsea',
            awayTeam: 'Arsenal',
            homeScore: 1,
            awayScore: 1,
            competition: 'Premier League',
          ),
          H2HMatchModel(
            date: DateTime(2025, 4, 23),
            homeTeam: 'Arsenal',
            awayTeam: 'Chelsea',
            homeScore: 3,
            awayScore: 1,
            competition: 'Premier League',
          ),
          H2HMatchModel(
            date: DateTime(2024, 10, 29),
            homeTeam: 'Chelsea',
            awayTeam: 'Arsenal',
            homeScore: 2,
            awayScore: 2,
            competition: 'Premier League',
          ),
          H2HMatchModel(
            date: DateTime(2024, 4, 23),
            homeTeam: 'Arsenal',
            awayTeam: 'Chelsea',
            homeScore: 5,
            awayScore: 0,
            competition: 'Premier League',
          ),
          H2HMatchModel(
            date: DateTime(2023, 10, 21),
            homeTeam: 'Chelsea',
            awayTeam: 'Arsenal',
            homeScore: 2,
            awayScore: 2,
            competition: 'Premier League',
          ),
        ],
      );

  static List<SquadPlayerModel> getSquad(String teamId) => [
        SquadPlayerModel(
          id: 's1',
          name: 'David Raya',
          photo:
              'https://upload.wikimedia.org/wikipedia/commons/7/7a/Bukayo_Saka_2021_%28cropped%29.jpg',
          position: 'GK',
          number: 22,
          nationality: 'Spain',
          age: 29,
        ),
        SquadPlayerModel(
          id: 's2',
          name: 'Bukayo Saka',
          photo:
              'https://upload.wikimedia.org/wikipedia/commons/7/7a/Bukayo_Saka_2021_%28cropped%29.jpg',
          position: 'RW',
          number: 7,
          nationality: 'England',
          age: 23,
        ),
        SquadPlayerModel(
          id: 's3',
          name: 'Martin Ødegaard',
          photo:
              'https://upload.wikimedia.org/wikipedia/commons/7/7a/Bukayo_Saka_2021_%28cropped%29.jpg',
          position: 'CM',
          number: 8,
          nationality: 'Norway',
          age: 26,
        ),
        SquadPlayerModel(
          id: 's4',
          name: 'Declan Rice',
          photo:
              'https://upload.wikimedia.org/wikipedia/commons/7/7a/Bukayo_Saka_2021_%28cropped%29.jpg',
          position: 'CDM',
          number: 41,
          nationality: 'England',
          age: 26,
        ),
        SquadPlayerModel(
          id: 's5',
          name: 'Gabriel Jesus',
          photo:
              'https://upload.wikimedia.org/wikipedia/commons/7/7a/Bukayo_Saka_2021_%28cropped%29.jpg',
          position: 'ST',
          number: 9,
          nationality: 'Brazil',
          age: 28,
        ),
      ];

  static List<MatchModel> getTeamFixtures(String teamId) =>
      allMatches.where((m) => m.isUpcoming &&
          (m.homeTeamId == teamId || m.awayTeamId == teamId)).toList();

  static List<MatchModel> getTeamResults(String teamId) =>
      allMatches.where((m) => m.isFinished &&
          (m.homeTeamId == teamId || m.awayTeamId == teamId)).toList();

  static PlayerModel? getPlayerById(String id) {
    const players = {
      'p1': PlayerModel(
        id: 'p1',
        name: 'Erling Haaland',
        photo:
            'https://upload.wikimedia.org/wikipedia/commons/0/07/Erling_Haaland_2023.jpg',
        teamId: 'mancity',
        teamName: 'Man City',
        teamLogo: _manCityLogo,
        position: 'ST',
        nationality: 'Norway',
        age: 25,
        height: '194 cm',
        weight: '88 kg',
        number: 9,
        preferredFoot: 'Left',
        marketValue: '€180M',
      ),
      'p2': PlayerModel(
        id: 'p2',
        name: 'Mohamed Salah',
        photo:
            'https://upload.wikimedia.org/wikipedia/commons/4/4a/Mohamed_Salah_2018.jpg',
        teamId: 'liverpool',
        teamName: 'Liverpool',
        teamLogo: _liverpoolLogo,
        position: 'RW',
        nationality: 'Egypt',
        age: 33,
        height: '175 cm',
        weight: '71 kg',
        number: 11,
        preferredFoot: 'Left',
        marketValue: '€100M',
      ),
      'p3': PlayerModel(
        id: 'p3',
        name: 'Bukayo Saka',
        photo:
            'https://upload.wikimedia.org/wikipedia/commons/7/7a/Bukayo_Saka_2021_%28cropped%29.jpg',
        teamId: 'arsenal',
        teamName: 'Arsenal',
        teamLogo: _arsenalLogo,
        position: 'RW',
        nationality: 'England',
        age: 23,
        height: '178 cm',
        weight: '72 kg',
        number: 7,
        preferredFoot: 'Left',
        marketValue: '€120M',
      ),
    };
    return players[id];
  }

  static List<PlayerStatsModel> getPlayerStats(String playerId) => [
        const PlayerStatsModel(
          season: '2025/26',
          competition: 'Premier League',
          appearances: 35,
          goals: 27,
          assists: 5,
          yellowCards: 2,
          redCards: 0,
          minutesPlayed: 2980,
          rating: 7.8,
        ),
        const PlayerStatsModel(
          season: '2025/26',
          competition: 'Champions League',
          appearances: 10,
          goals: 8,
          assists: 2,
          yellowCards: 1,
          redCards: 0,
          minutesPlayed: 870,
          rating: 7.5,
        ),
        const PlayerStatsModel(
          season: '2024/25',
          competition: 'Premier League',
          appearances: 31,
          goals: 22,
          assists: 3,
          yellowCards: 3,
          redCards: 0,
          minutesPlayed: 2650,
          rating: 7.6,
        ),
      ];

  static List<CareerEntryModel> getPlayerCareer(String playerId) => [
        CareerEntryModel(
          season: '2025/26',
          team: 'Man City',
          teamLogo: _manCityLogo,
          appearances: 45,
          goals: 35,
          assists: 7,
        ),
        CareerEntryModel(
          season: '2024/25',
          team: 'Man City',
          teamLogo: _manCityLogo,
          appearances: 42,
          goals: 31,
          assists: 5,
        ),
        CareerEntryModel(
          season: '2023/24',
          team: 'Man City',
          teamLogo: _manCityLogo,
          appearances: 40,
          goals: 27,
          assists: 5,
        ),
        CareerEntryModel(
          season: '2022/23',
          team: 'Man City',
          teamLogo: _manCityLogo,
          appearances: 38,
          goals: 36,
          assists: 8,
        ),
        CareerEntryModel(
          season: '2021/22',
          team: 'Dortmund',
          teamLogo: _bayernLogo,
          appearances: 30,
          goals: 29,
          assists: 7,
        ),
      ];

  static List<NewsModel> get news => [
        NewsModel(
          id: 'n1',
          title: 'Arsenal edge Chelsea in thrilling London derby',
          summary:
              'Bukayo Saka starred as Arsenal defeated Chelsea 2-1 in a pulsating Premier League clash at the Emirates Stadium.',
          imageUrl:
              'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=800',
          source: 'BBC Sport',
          publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
          category: 'Premier League',
          author: 'John Smith',
        ),
        NewsModel(
          id: 'n2',
          title: 'Haaland breaks Premier League scoring record',
          summary:
              'Erling Haaland has become the highest-scoring player in a single Premier League season with 36 goals.',
          imageUrl:
              'https://images.unsplash.com/photo-1522778119026-d647f0596c20?w=800',
          source: 'Sky Sports',
          publishedAt: DateTime.now().subtract(const Duration(hours: 5)),
          category: 'Premier League',
          author: 'Jane Doe',
        ),
        NewsModel(
          id: 'n3',
          title: 'Real Madrid and Barcelona prepare for El Clásico',
          summary:
              'Both giants of Spanish football are gearing up for what promises to be another unforgettable El Clásico encounter.',
          imageUrl:
              'https://images.unsplash.com/photo-1431324155629-1a6deb1dec8d?w=800',
          source: 'Marca',
          publishedAt: DateTime.now().subtract(const Duration(hours: 8)),
          category: 'La Liga',
        ),
        NewsModel(
          id: 'n4',
          title: 'Bayern Munich appoint new sporting director',
          summary:
              'The Bavarian club has confirmed the appointment of Max Eberl as their new sporting director ahead of the new season.',
          imageUrl:
              'https://images.unsplash.com/photo-1551958219-acbc608c6377?w=800',
          source: 'ESPN',
          publishedAt: DateTime.now().subtract(const Duration(hours: 12)),
          category: 'Bundesliga',
        ),
        NewsModel(
          id: 'n5',
          title: 'Champions League draw sets up blockbuster ties',
          summary:
              'The UEFA Champions League round of 16 draw has produced several mouth-watering fixtures including PSG vs Real Madrid.',
          imageUrl:
              'https://images.unsplash.com/photo-1529900748604-07564a03e7a6?w=800',
          source: 'UEFA',
          publishedAt: DateTime.now().subtract(const Duration(days: 1)),
          category: 'Champions League',
        ),
        NewsModel(
          id: 'n6',
          title: 'Salah signs contract extension with Liverpool',
          summary:
              'Mohamed Salah has committed his future to Liverpool by signing a new two-year contract extension.',
          imageUrl:
              'https://images.unsplash.com/photo-1508098682722-e99c43a406b2?w=800',
          source: 'The Athletic',
          publishedAt: DateTime.now().subtract(const Duration(days: 1, hours: 6)),
          category: 'Premier League',
        ),
      ];

  static List<SearchResultModel> search(String query) {
    if (query.isEmpty) return [];
    final q = query.toLowerCase();
    final results = <SearchResultModel>[];

    for (final team in teams) {
      if (team.name.toLowerCase().contains(q)) {
        results.add(SearchResultModel(
          id: team.id,
          title: team.name,
          subtitle: team.country,
          imageUrl: team.logo,
          type: SearchResultType.team,
        ));
      }
    }

    for (final league in leagues) {
      if (league.name.toLowerCase().contains(q)) {
        results.add(SearchResultModel(
          id: league.id,
          title: league.name,
          subtitle: league.country,
          imageUrl: league.logo,
          type: SearchResultType.league,
        ));
      }
    }

    for (final match in allMatches) {
      if (match.homeTeamName.toLowerCase().contains(q) ||
          match.awayTeamName.toLowerCase().contains(q)) {
        results.add(SearchResultModel(
          id: match.id,
          title: '${match.homeTeamName} vs ${match.awayTeamName}',
          subtitle: match.leagueName,
          imageUrl: match.homeTeamLogo,
          type: SearchResultType.match,
          extra: match.scoreDisplay,
        ));
      }
    }

    const playerNames = {
      'p1': 'Erling Haaland',
      'p2': 'Mohamed Salah',
      'p3': 'Bukayo Saka',
      'p4': 'Cole Palmer',
      'p5': 'Alexander Isak',
    };

    playerNames.forEach((id, name) {
      if (name.toLowerCase().contains(q)) {
        final player = getPlayerById(id);
        results.add(SearchResultModel(
          id: id,
          title: name,
          subtitle: player?.teamName ?? '',
          imageUrl: player?.photo ?? '',
          type: SearchResultType.player,
        ));
      }
    });

    return results;
  }
}
