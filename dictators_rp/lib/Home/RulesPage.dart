import 'package:flutter/material.dart';

class RulesPage extends StatefulWidget {
  const RulesPage({super.key});

  @override
  State<RulesPage> createState() => _RulesPageState();
}

class _RulesPageState extends State<RulesPage> {
  final List<bool> _isExpanded = List.generate(5, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Top Bar with Back Button - Consistent with other pages
          _buildTopBar(),
          // Main Content with ScrollView
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Title Section - Consistent with other pages
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'Server Rules',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.05,
                            fontFamily: 'sans-serif',
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Important guidelines for all players',
                          style: TextStyle(
                            color: const Color(0xFFB0B0B0),
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                // Rules Sections
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),
                        // Basic Rules
                        _buildRulesSection(
                          0,
                          '📜 Basic Rules',
                          _basicRulesText,
                        ),
                        const SizedBox(height: 16),
                        // Police Rules
                        _buildRulesSection(
                          1,
                          '👮 Police Rules',
                          _policeRulesText,
                        ),
                        const SizedBox(height: 16),
                        // EMS Rules
                        _buildRulesSection(2, '🚑 EMS Rules', _emsRulesText),
                        const SizedBox(height: 16),
                        // Illegal Rules
                        _buildRulesSection(
                          3,
                          '🔫 Illegal Rules',
                          _illegalRulesText,
                        ),
                        const SizedBox(height: 16),
                        // Robbery Limits
                        _buildRulesSection(
                          4,
                          '💰 Robbery Limits',
                          _robberyRulesText,
                        ),
                        const SizedBox(height: 40), // Bottom spacer
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 64, left: 16, right: 16, bottom: 16),
      child: Row(
        children: [
          // Back Button - Consistent with other pages
          _buildBackButton(context),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.arrow_back, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  'Back',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRulesSection(int index, String title, String content) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            setState(() {
              _isExpanded[index] = !_isExpanded[index];
            });
          },
          child: Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title - Consistent with other pages
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // Content - Shows full content when expanded
                if (_isExpanded[index]) ...[
                  Text(
                    content,
                    style: const TextStyle(
                      color: Color(0xFFB0B0B0),
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Expand/Collapse Badge - Consistent with FAQ page
                _buildExpandBadge(_isExpanded[index]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandBadge(bool isExpanded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isExpanded ? Icons.expand_less : Icons.expand_more,
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            isExpanded ? 'TAP TO COLLAPSE' : 'TAP TO EXPAND',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Rule Texts
  static const String _basicRulesText =
      '''• Your character's name must be the same as steam profile and discord

• OOC (Out of character): Lezmek dima to93od in character fi west l game w ma tahkich hrp

• RDM (Random death match): Mamnou3 to9tel wala tadhreb player men ghir reason

• VDM (Vehicle death match): Mamnou3 testa3mel vehicle bech to9tel wala tadhreb player

• Fail Drive: Mamno3 tamel hajet b vehicle ma tnajamch tamalhom fedenia

• Clear Shot: Mamno3 toktel walla tadhreb player andou rahina

• Pain RP: Ki tetdhrab wala ta3mel accident lezmek tetwaja3 w tetasarref kima IRL

• VOL (Value of life): Mamnou3 tamel haja tkhali hyet character mteek fi risque

• Power Gaming: Ma tet9awech 3al character mteek w tamel hajet maysiroch IRL

• Meta Gaming: Mamno3 testa3mel info makech makhedhha RP

• Fail RP: Mamno3 taamel hajet mouch logique w maysirouch IRL

• Coherence RP: Mamno3 ta3mel des actions ma yetmachewech maa l'character type mteek

• Force RP: Mamno3 tet9awa 3la player/tforci alih bech terbah scene

• Win RP: Mamno3 takhle9 7ajet moch mawjoudin in game bech terba7 bihom scene

• Combat Logging: Mamnou3 tab9a AFK walla ta3mal ALT-F4 fi west scene

• Combat Storing: Mamnou3 tohreb l blassa t5allich 8irek ykammal maak scene

• Use Rule: Mamnou3 testa3mel rule bech tcouvri beha rou7ek wala terba7 beha scene

• 1 Day Reaction: ki tmout fi fight ma 3andekch el 7a9 tarja3 trevengi fi nafs nhar

• Wrong use of /do  /me: /do actions /me feelings  expression

• No Fake hostages: Mamno3 alik thez sahbek walla player mitfehem m3ah rahina

• Safe Zones: Hospital - Apartement - Police department - Sheriff department + events + central bank + cinema + casino + restaurants + mall

• Spam punch interdit

• No Poor quality roleplay

• Troll interdit

• Fights with Zero interaction is prohibited

• You can not loot food  drinks  lockpick  pd stuff  identity card  driver license

• Cop baiting: mamnou3 tprovoqui police  sheriff

• Free infos: you cant provide informations without a good reason

• Toxicity: toxicity b jami3 anwe3ha interdit

• Saben chajret il3ayla / koffer rabbi / racisme / sexual emotes  insults / Spit = perma ban

• Tfi9 b glitch w test8alo ma8ir ma t9ol alih / any kind of cheating = Perma ban''';

  static const String _policeRulesText = '''• Mamnou3 tkoun police fesed
• Kif tokhrej off-duty trajja3 l'vehicles wil items mta3 ilpolice
• Mamnou3 tfarkes criminal or suspect ilbarra mil markez
• Mamnou3 tesra9 vehicles (exept emergency police stuff)
• Ma 3andekch el 7a9 todkhol l barrio walla mafia houses menghir ordre high command
• Descente wala raid 3la barrio maximum 30 police for gangs / 35 police for mafia  cartel
• In fight scene case kif tousel t5addem siren men b3id w totlob back up
• Ma3andekch 7a9 tkartech wenti 7yetek mouch m3ardha lil5tar
• Ma3andekch il7a9 tkoun police troller or toxic w disrespecti players
• Ma tnejjem tokhrej mil police ken b dossier mort rp
• Mamnou3 tet3arraf 3la vehicles wenti ma 3andekch ilplate
• Mamnou3 tlaffa9 9adhiya l criminel walla tforcih bech ya3tik infos
• Mamnou3 tfadlek b matriel police walla ma7jouz m3a ay player''';

  static const String _emsRulesText =
      '''• Mamnou3 tokhrej m service w tab9a on duty
• Tnajem tkoun EMS fessed (illegal mte3ek lezem ykoun coherent)
• Mamnou3 tetdakhal west fights
• Mamnou3 ta3mal revive or heal out of hospitals
• Ki tebda on duty lezmk telbes lebset l khedma w tso9 karhabt lkhedma
• Ki tebda off duty lezmek ma telbesech lebset l khedma w tso9ech karhabt lkhedma
• Mamno3 alik tboosti faction wala gang! yilzmek tkoun neutre
• Lezmek dima taadi facture kol ma dewi lplayer
• Ken theb to5rej mel EMS lezem tadfa3 300k \$ (Taatihom lil ministre)''';

  static const String _illegalRulesText = '''• Meth lab is a red zone
• Fire weapons allowed in bario
• Fi bario turf system only one bario a day! w matnejjemch ta3mal nafs turf fi a9al min 5 days
• Kif testarti fight fi blassa tkammalha fi nafs leblassa
• Reaction must be on the next day (next day start at 20h00 TN)
• No spam fight you have only one fight to start in a day!
• Ma andekch el l7a9 tfighti walla ta3mal scene illegal ma8ir el masque mte3 el gang mteek
• No emotes to be used during fights
• Ay fight started maghir record = ban 7 days + pc check
• Mamnou3 3lik takhtef 3abd w temchi w tkhalih mcuffi walla tfout scene 30 min
• Mamou3 tfannach player
• Tnajjem tohreb maghir ma testanna l police fi small robbery
• Ma 3andekch el 7a9 ta3mel large robbery b mele weapon or without a hostage
• Ma 3andekch l 7a9 testa3mel helicopter fi fight / small, medium robbery
• Hostage bech tcouvri rou7ek fi scene illegale ma3andekch il7a9 tlootih
• Dead player = scene wfet m3ah w ma3andekch il7a9 t7awlou mil blassa
• Ma tnajjamch ta3mel scene braquage men ghir sle7 + minimum 2 players
• Mamnou3 ta3mel braquage walla fight ma8ir reason
• Is prohibited to rob your own store or company''';

  static const String _robberyRulesText =
      '''SMALL ROBBERY (Shop/Chopshop/House/ATM/Weed farm/Oxy run):
• Max 2 criminals
• Max 1 vehicle
• Max 4 police (2 vehicles)
• No Hostages

MEDIUM ROBBERY (Drug boat/Plane heist):
• Min 4  Max 6 criminals
• Max 3 vehicles
• Max 8 police (4 vehicles, no helicopter)
• No hostages

LARGE ROBBERY (Fleeca/Paletto):
• Min 4  Max 6 criminals
• Max 3 vehicles
• Max 10 police (6 vehicles  1 Helicopter)
• Max 2 Hostages

EXTRA LARGE ROBBERY (FBI/IAA/Bank Central):
• Min 6  Max 10 criminals
• Max 4 vehicles
• Max 12 police (8 vehicles  1 helicopter)
• Max 4 Hostages

FINAL ROBBERY (Humane lab/Var Heist):
• Min 8  Max 16 criminals
• Max 6 vehicles
• No Police Limit  2 Helicopters
• Max 4 Hostages

AREA 51 TRESPASSING:
• No Police Limit instant shot fire''';
}
