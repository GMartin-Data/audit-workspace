# PRD — audit-workspace

## Problème

Les praticiens Claude Code et GitHub Copilot agent mode configurent leurs projets avec des instructions, skills, agents, hooks, MCP et prompt files. Mais il n'existe aucun outil pour **vérifier que cette configuration respecte les bonnes pratiques documentées**. Les problèmes courants sont :

- Instructions trop longues ou trop vagues, que le modèle ignore partiellement
- Skills mal décrits qui ne se déclenchent jamais (ou se déclenchent à tort)
- Agents sans restriction d'outils qui polluent le contexte
- Hooks manquants sur des opérations critiques (format, sécurité)
- MCP configuré mais non fonctionnel
- Incohérences entre fichiers d'instructions (conflits de règles)
- Absence de commandes de build/test dans les instructions (échec du "run the tests" au premier lancement)

Ces problèmes se découvrent en production, souvent par un collègue qui clone le repo et n'arrive pas à travailler avec l'agent.

## Solution

Un **Agent Skill d'audit** qui scanne un workspace et produit un rapport de conformité aux bonnes pratiques. Le skill :

1. Détecte les fichiers de configuration présents (et absents)
2. Analyse chaque fichier contre des critères documentés
3. Produit un rapport structuré avec sévérité (critical / warning / info)
4. Propose des actions correctives concrètes

Le skill est **dual-target polymorphe** : fonctionne dans Claude Code et dans GitHub Copilot (agent mode, CLI, coding agent) grâce au format Agent Skills standard (SKILL.md). Le SKILL.md orchestre la détection de contexte (quels fichiers sont présents → quel écosystème est utilisé) et charge les critères spécifiques à la demande via progressive disclosure. Les critères sont taggués `[common]`, `[cc-only]` ou `[copilot-only]` pour faciliter un éventuel split futur en deux skills dédiés si la complexité l'exige.

## Utilisateurs cibles

- **Primaire** : développeurs expérimentés Claude Code migrant vers Copilot en contexte enterprise
- **Secondaire** : nouveaux collaborateurs en onboarding sur un projet déjà configuré
- **Tertiaire** : tech leads voulant standardiser les pratiques AI dans leur équipe

## Fonctionnalités v1

### F1 — Détection et inventaire

Scanner le workspace pour détecter la présence (ou absence) de :

```
FICHIERS D'INSTRUCTIONS
  ☐ CLAUDE.md (racine)
  ☐ CLAUDE.md imbriqués (sous-dossiers)
  ☐ .claude/rules/*.md
  ☐ .github/copilot-instructions.md
  ☐ .github/instructions/**/*.instructions.md
  ☐ AGENTS.md

SKILLS
  ☐ .claude/skills/*/SKILL.md
  ☐ .copilot/skills/*/SKILL.md
  ☐ .github/skills/*/SKILL.md

AGENTS
  ☐ .claude/agents/*.md
  ☐ .github/agents/*.agent.md

HOOKS
  ☐ Hooks dans .claude/settings.json
  ☐ .github/hooks/*.json

MCP
  ☐ .mcp.json
  ☐ .vscode/mcp.json

PROMPT FILES / COMMANDS
  ☐ .claude/commands/*.md
  ☐ .github/prompts/*.prompt.md
  ☐ .github/chatmodes/*.chatmode.md
```

Résultat : un **inventaire** avec statut par item (présent / absent / détecté mais non standard).

### F2 — Audit des instructions

Critères d'audit (chacun avec sévérité) :

| # | Ctx | Critère | Sévérité | Source |
|---|---|---|---|---|
| I-01 | `[common]` | Fichier d'instructions existe (au moins un) | critical | shanraisshan, Boris |
| I-02 | `[common]` | Taille < 200 lignes par fichier | warning | Boris, Anthropic docs |
| I-03 | `[common]` | Contient une commande de test exécutable (`npm test`, `pytest`, etc.) | critical | Dex (HumanLayer) |
| I-04 | `[common]` | Contient une commande de build | warning | — |
| I-05 | `[common]` | Pas de conflits entre fichiers d'instructions (scan de contradictions évidentes) | warning | Copilot docs, shanraisshan |
| I-06 | `[common]` | Inclut le *pourquoi* derrière les règles (détection heuristique : présence de "because", "parce que", "afin de") | info | Boris, Copilot docs |
| I-07 | `[common]` | Contient des exemples de code (pattern préféré / à éviter) | info | Copilot docs |
| I-08 | `[common]` | Pas de termes vagues interdits ("be helpful", "write good code") | warning | shanraisshan |
| I-09 | `[dual]` | Interopérabilité : si CLAUDE.md existe mais pas copilot-instructions.md (ou inverse), recommander le dual | info | recherche convergence |
| I-10 | `[cc-only]` | Rules files (.claude/rules/) utilisés si CLAUDE.md > 100 lignes | info | Anthropic docs |
| I-11 | `[copilot-only]` | Instructions path-specific (`*.instructions.md`) ont un frontmatter `applyTo` valide | warning | GitHub docs |
| I-12 | `[copilot-only]` | `AGENTS.md` présent si Copilot coding agent est utilisé | info | GitHub Blog |
| I-13 | `[cc-only]` | CLAUDE.md imbriqués dans sous-dossiers suivent la convention ancestor/descendant | info | Anthropic docs |

### F3 — Audit des skills

| # | Ctx | Critère | Sévérité | Source |
|---|---|---|---|---|
| S-01 | `[common]` | Chaque skill a un frontmatter YAML valide | critical | Anthropic docs |
| S-02 | `[common]` | Champ `description` présent et écrit comme trigger (pas comme résumé) | critical | Thariq (Anthropic) |
| S-03 | `[common]` | Description pas trop large (< 200 caractères recommandé) | warning | Thariq |
| S-04 | `[common]` | Skill est un dossier (pas un fichier isolé) | info | Thariq |
| S-05 | `[common]` | Section Gotchas présente | info | Thariq |
| S-06 | `[common]` | Pas d'instructions step-by-step prescriptives (détection heuristique) | info | Thariq |
| S-07 | `[common]` | Présence de `references/`, `scripts/`, ou `examples/` si skill > 50 lignes | info | shanraisshan |
| S-08 | `[common]` | Evals présents (dossier `evals/` avec au moins 1 fichier) | warning | Anthropic skill-creator 2.0 |
| S-09 | `[common]` | Skills dangereux (deploy, delete) ont `disable-model-invocation: true` | warning | Anthropic docs |
| S-10 | `[common]` | Pas de duplication entre skills et instructions globales | warning | shanraisshan |
| S-11 | `[cc-only]` | Skills avec `context: fork` utilisés pour les tâches lourdes (isolation subagent) | info | Lydia (Anthropic) |

### F4 — Audit des agents

| # | Ctx | Critère | Sévérité | Source |
|---|---|---|---|---|
| A-01 | `[common]` | Frontmatter YAML valide | critical | Anthropic docs, GitHub docs |
| A-02 | `[common]` | Description présente et spécifique (pas "helpful assistant") | critical | GitHub Blog (agents.md) |
| A-03 | `[common]` | Restriction d'outils explicite (`tools` ou `disallowedTools`) | warning | shanraisshan, Boris |
| A-04 | `[common]` | Agents read-only n'ont pas d'accès Write/Edit | warning | GitHub Blog |
| A-05 | `[common]` | Boundaries définies (section "never do" ou équivalent) | warning | GitHub Blog (agents.md) |
| A-06 | `[copilot-only]` | Agents Copilot (.agent.md) ont des handoffs si > 1 agent | info | GitHub docs |
| A-07 | `[common]` | Persona spécifique à une feature > persona générique | info | Boris |
| A-08 | `[cc-only]` | `permissionMode` explicite si l'agent a des outils dangereux | warning | Anthropic docs |
| A-09 | `[copilot-only]` | Agents partagés au niveau org via `.github-private` si contexte enterprise | info | GitHub docs |
| A-10 | `[cc-only]` | Subagents d'exploration utilisent `model: haiku` ou `model: sonnet` (pas opus) pour le coût | info | Boris |

### F5 — Audit des hooks

| # | Ctx | Critère | Sévérité | Source |
|---|---|---|---|---|
| H-01 | `[common]` | Hook de format automatique (PostToolUse sur Write/Edit) | info | Boris |
| H-02 | `[common]` | Hook de blocage de commandes destructrices (PreToolUse) | warning | shanraisshan |
| H-03 | `[common]` | Matchers ciblés (pas de hooks sans matcher qui s'appliquent à tout) | warning | shanraisshan |
| H-04 | `[common]` | Scripts de hooks existent et sont exécutables | critical | — |
| H-05 | `[dual]` | Pas de hooks de type HTTP/LLM si cible inclut Copilot (non supporté) | warning | recherche convergence |
| H-06 | `[cc-only]` | Hook Stop pour nudge/vérification en fin de turn | info | Boris |
| H-07 | `[cc-only]` | Hook PermissionRequest configuré si mode non-bypass | info | Boris |
| H-08 | `[copilot-only]` | Hooks dans `.github/hooks/*.json` (pas dans settings.json) | warning | GitHub docs |

### F6 — Audit MCP

| # | Ctx | Critère | Sévérité | Source |
|---|---|---|---|---|
| M-01 | `[common]` | Fichier de config MCP existe et est du JSON valide | critical | — |
| M-02 | `[common]` | Serveurs référencés ont un `command` ou `url` valide | critical | — |
| M-03 | `[common]` | Pas de secrets en clair dans la config | critical | — |
| M-04 | `[copilot-only]` | Si cible Copilot coding agent : secrets préfixés `COPILOT_MCP_` | warning | GitHub docs |
| M-05 | `[dual]` | Interopérabilité : si .mcp.json existe mais pas .vscode/mcp.json (ou inverse), recommander le dual | info | recherche convergence |
| M-06 | `[copilot-only]` | `copilot-setup-steps.yml` existe si le coding agent utilise des MCP nécessitant un setup | info | GitHub docs |

### F7 — Audit prompt files / commands

| # | Ctx | Critère | Sévérité | Source |
|---|---|---|---|---|
| P-01 | `[common]` | Chaque prompt/command a un contenu non vide | critical | — |
| P-02 | `[copilot-only]` | Prompt files Copilot (.prompt.md) ont un frontmatter YAML | info | VS Code docs |
| P-03 | `[common]` | Pas de duplication de règles entre prompt files et instructions globales | warning | shanraisshan, Copilot docs |
| P-04 | `[common]` | Prompt files spécifiques > prompt files généralistes | info | shanraisshan |
| P-05 | `[dual]` | Si .claude/commands/ existe mais pas .github/prompts/ (ou inverse), recommander la migration | info | recherche convergence |
| P-06 | `[copilot-only]` | Chat modes (.chatmode.md) ont un `name` et des `tools` définis | info | VS Code docs |

### F8 — Rapport de sortie

Le rapport produit doit contenir :

```
AUDIT REPORT — [nom-du-projet] — [date]
CONTEXTE DÉTECTÉ : [Claude Code / Copilot / Dual]

SCORE GLOBAL : XX/100

INVENTAIRE
  [tableau des fichiers détectés / absents, groupés par outil]

FINDINGS
  🔴 CRITICAL (X)
    [liste avec fichier, critère, tag [common|cc|copilot|dual], message, action corrective]
  🟡 WARNING (X)
    [liste]
  🔵 INFO (X)
    [liste]

INTEROPÉRABILITÉ CLAUDE CODE ↔ COPILOT          ← section présente uniquement si contexte = DUAL
  [recommandations spécifiques dual-target]

NEXT STEPS
  [3-5 actions prioritaires ordonnées]
```

## Périmètre v1

| Inclus | Exclu (v2+) |
|---|---|
| Audit statique (lecture de fichiers, analyse de contenu) | Audit dynamique (exécution réelle des hooks, test des MCP) |
| Critères basés sur les bonnes pratiques documentées | Critères custom par équipe |
| Rapport markdown dans le terminal | Dashboard HTML interactif |
| 6 domaines : instructions, skills, agents, hooks, MCP, prompts | Audit de permissions (settings.json), audit de plugins |
| Détection de conflits simples (contradictions textuelles) | Analyse sémantique profonde des conflits |
| Score global simple (somme pondérée) | Score par domaine avec trending historique |
| Evals de trigger + output quality | Benchmark de performance (token usage, temps) |

## Architecture technique

Le skill suit une **architecture polymorphe modulaire** : le SKILL.md orchestre la détection de contexte et charge les critères pertinents via progressive disclosure. Les critères communs sont toujours chargés, les critères spécifiques à un outil ne sont chargés que si le contexte correspondant est détecté.

Le skill vit à la **racine du repo** (le repo *est* le skill). Pour l'installer dans un projet cible, on copie ou symlinke le dossier vers `.claude/skills/audit-workspace/`.

> **Décision Sprint 1** : le path `.claude/skills/audit-workspace/` du draft initial créait une imbrication inutile puisque le repo de développement n'est pas un projet qui *utilise* le skill.

```
audit-workspace/                          # Racine du repo = racine du skill
│
├── SKILL.md                              # Point d'entrée — détection de contexte + orchestration
│                                         # 1. Scanne le workspace (quels fichiers existent)
│                                         # 2. Détermine le contexte : cc-only / copilot-only / dual
│                                         # 3. Charge les references pertinentes
│                                         # 4. Exécute l'audit, produit le rapport
│
├── references/
│   ├── common/
│   │   ├── criteria-instructions.md      # I-01 à I-08 [common]
│   │   ├── criteria-skills.md            # S-01 à S-10 [common]
│   │   ├── criteria-agents.md            # A-01 à A-05, A-07 [common]
│   │   ├── criteria-hooks.md             # H-01 à H-04 [common]
│   │   ├── criteria-mcp.md               # M-01 à M-03 [common]
│   │   ├── criteria-prompts.md           # P-01, P-03, P-04 [common]
│   │   └── scoring.md                    # Pondération et calcul du score
│   │
│   ├── cc/
│   │   ├── criteria-instructions-cc.md   # I-10, I-13 [cc-only]
│   │   ├── criteria-agents-cc.md         # A-08, A-10 [cc-only]
│   │   ├── criteria-hooks-cc.md          # H-06, H-07 [cc-only]
│   │   └── criteria-skills-cc.md         # S-11 [cc-only]
│   │
│   ├── copilot/
│   │   ├── criteria-instructions-cop.md  # I-11, I-12 [copilot-only]
│   │   ├── criteria-agents-cop.md        # A-06, A-09 [copilot-only]
│   │   ├── criteria-hooks-cop.md         # H-08 [copilot-only]
│   │   ├── criteria-mcp-cop.md           # M-04, M-06 [copilot-only]
│   │   └── criteria-prompts-cop.md       # P-02, P-06 [copilot-only]
│   │
│   └── dual/
│       └── criteria-interop.md           # I-09, H-05, M-05, P-05 [dual]
│                                         # Recommandations d'interopérabilité CC ↔ Copilot
│
├── scripts/
│   ├── count-lines.sh                    # Compter les lignes d'un fichier
│   ├── check-yaml-frontmatter.sh         # Valider le frontmatter YAML
│   ├── detect-secrets.sh                 # Scanner les secrets en clair dans les configs
│   ├── detect-context.sh                 # Détecter le contexte : cc / copilot / dual
│   └── list-workspace-files.sh           # Inventorier les fichiers de config AI
│
├── evals/
│   ├── evals.json                        # Toutes les evals (trigger, quality, negative) — format skill-creator 2.0
│   │                                     # Schéma : { skill_name, evals: [{ id, prompt, expected_output, files, expectations }] }
│   └── trigger-eval-set.json             # Format run_eval.py : [{ query, should_trigger }]
│
│   # Note : le draft initial prévoyait des fichiers individuels (should-trigger.json,
│   # eval-empty-project.json, etc.). Le schéma skill-creator 2.0 impose un fichier
│   # unifié evals.json. Les catégories sont encodées dans l'id/nom de chaque eval.
│
└── fixtures/                             # Projets simulés pour les evals
    ├── empty-project/
    ├── perfect-project-dual/             # Config complète CC + Copilot
    ├── perfect-project-cc/               # Config complète CC seul
    ├── perfect-project-copilot/          # Config complète Copilot seul
    ├── oversized-instructions/
    ├── missing-tests/
    └── secrets-leak/
```

### Logique de détection de contexte

Le SKILL.md doit implémenter cette logique au démarrage de l'audit :

```
SI .claude/ existe OU CLAUDE.md existe → contexte inclut CC
SI .github/copilot-instructions.md existe OU .github/agents/ existe OU .vscode/mcp.json existe → contexte inclut COPILOT
SI les deux → contexte = DUAL

Charger : common/ (toujours)
         + cc/ (si CC détecté)
         + copilot/ (si COPILOT détecté)
         + dual/ (si contexte = cc-only OU copilot-only, pour détecter les gaps)
```

> **Correction Sprint 1** : le draft initial chargeait `dual/` uniquement si contexte = DUAL, ce qui rendait I-09 (gap detection) inutile. La logique corrigée charge `dual/` quand un seul outil est configuré — c'est précisément le cas où la recommandation d'interopérabilité a de la valeur.

## Stratégie d'evals

Deux axes, comme documenté par Anthropic skill-creator 2.0 :

### Axe 1 — Trigger precision

Le skill doit se déclencher sur :
- "audit this workspace"
- "check best practices"
- "is my CLAUDE.md correct?"
- "are my skills well configured?"
- "audit my copilot setup"
- "what's missing in my project config?"
- "check my agent configuration"
- "is my workspace ready for Copilot migration?"

Le skill ne doit PAS se déclencher sur :
- "write a skill for me"
- "create a CLAUDE.md"
- "help me configure MCP"
- "review this pull request"
- "run the tests"
- "migrate my commands to prompt files" (action, pas audit)

### Axe 2 — Output quality

Chaque eval de quality est un objet dans `evals/evals.json` (format skill-creator 2.0) :

```json
{
  "id": 10,
  "prompt": "Audit this workspace for best practices compliance",
  "expected_output": "Report flags CLAUDE.md as oversized, missing test command...",
  "files": ["fixtures/oversized-instructions/"],
  "expectations": [
    "Flags CLAUDE.md as exceeding recommended line count (I-02 warning)",
    "Flags missing test command as critical (I-03)",
    "I-02 severity is warning, NOT critical",
    "Suggests splitting into .claude/rules/ files (I-10)"
  ]
}
```

> **Décision Sprint 1** : le draft initial utilisait `positive_assertions` / `negative_assertions` séparées. Le schéma skill-creator 2.0 utilise un champ `expectations` unique. Les assertions négatives sont formulées avec "does NOT" dans le texte.

## Roadmap de build (sprints itératifs)

Chaque sprint est une **session Claude Code autonome** utilisant le skill-creator 2.0. Chaque sprint se termine par un run d'evals.

### Sprint 1 — Squelette + Instructions (1-2h) ✅

**Objectif** : SKILL.md fonctionnel avec détection de contexte et audit des fichiers d'instructions.

Livrables :
- [x] SKILL.md avec frontmatter, description trigger-oriented, logique de détection cc/copilot/dual (113 lignes)
- [x] `scripts/detect-context.sh` et `scripts/list-workspace-files.sh`
- [x] `scripts/count-lines.sh`
- [x] `references/common/criteria-instructions.md` (I-01 à I-08)
- [x] `references/cc/criteria-instructions-cc.md` (I-10, I-13)
- [x] `references/copilot/criteria-instructions-cop.md` (I-11, I-12)
- [x] `references/dual/criteria-interop.md` (I-09 — première entrée)
- [x] 8 evals de trigger (4 positifs, 4 négatifs) — étendu par rapport au plan initial
- [x] 4 evals de quality (projet vierge, CLAUDE.md oversize, pas de test command, projet CC-only)
- [x] 1 eval négatif (projet correct → pas de false positive)
- [x] 1 eval négatif cross-context (projet CC-only → pas de critères copilot-only)
- [x] 3 fixtures (empty-project, oversized-instructions, perfect-project-cc)

Validation trigger :
- Precision : 100% (aucun faux positif)
- Recall : faible dans le workspace de développement — limitation connue : le repo est auto-descriptif (le PRD et le SKILL.md décrivent un skill d'audit), donc Claude exécute l'audit directement sans invoquer le skill via le mécanisme Skill tool.
- **Prochaine étape** : valider le trigger dans un projet tiers où le skill est installé.

### Sprint 2 — Skills + Agents (1-2h) ✅

**Objectif** : étendre l'audit aux skills et agents, avec critères modulaires par contexte.

Livrables :
- [x] `references/common/criteria-skills.md` (S-01 à S-10)
- [x] `references/common/criteria-agents.md` (A-01 à A-05, A-07)
- [x] `references/cc/criteria-agents-cc.md` (A-08, A-10)
- [x] `references/cc/criteria-skills-cc.md` (S-11)
- [x] `references/copilot/criteria-agents-cop.md` (A-06, A-09)
- [x] `scripts/check-yaml-frontmatter.sh`
- [x] 4 evals supplémentaires (ids 15–18 : skill-no-description, agent-no-boundaries, skill-with-evals, agent-readonly-with-write)
- [x] 1 fixture perfect-project-copilot
- [x] 3 mini-fixtures dédiées aux evals (skill-no-description, agent-no-boundaries, agent-readonly-with-write)
- [x] Enrichi perfect-project-cc avec un skill complet incluant evals/
- [ ] Run `skill-creator benchmark` pour baseline — reporté (nécessite clé API)

Validation : test réel sur code_assistant (cc, avec skill coach-pedagogique) — critères S-05, S-06, S-08, S-10 correctement appliqués. Pas de régression sur les critères instructions (Sprint 1).

### Sprint 3 — Hooks + MCP (1-2h)

**Objectif** : étendre l'audit aux hooks et MCP, avec critères spécifiques par contexte.

Livrables :
- [ ] `references/common/criteria-hooks.md` (H-01 à H-04)
- [ ] `references/cc/criteria-hooks-cc.md` (H-06, H-07)
- [ ] `references/copilot/criteria-hooks-cop.md` (H-08)
- [ ] `references/common/criteria-mcp.md` (M-01 à M-03)
- [ ] `references/copilot/criteria-mcp-cop.md` (M-04, M-06)
- [ ] Ajout de H-05, M-05 dans `references/dual/criteria-interop.md`
- [ ] `scripts/detect-secrets.sh`
- [ ] 3 evals (secret en clair, hooks sans matcher, interop .mcp.json ↔ .vscode/mcp.json)
- [ ] 1 fixture secrets-leak

Validation : benchmark stable, evals MCP secrets = 100% pass

### Sprint 4 — Prompt files + Interopérabilité (1h)

**Objectif** : couvrir les prompt files et finaliser les recommandations dual-target.

Livrables :
- [ ] `references/common/criteria-prompts.md` (P-01, P-03, P-04)
- [ ] `references/copilot/criteria-prompts-cop.md` (P-02, P-06)
- [ ] Ajout de P-05 dans `references/dual/criteria-interop.md`
- [ ] 1 fixture perfect-project-dual
- [ ] 2 evals (migration commands → prompts, dual gap detection)

Validation : audit complet d'un projet réel de l'équipe, review humaine du rapport

### Sprint 5 — Scoring + Polish (1h)

**Objectif** : scoring global, rapport formaté, description optimisée.

Livrables :
- [ ] `references/scoring.md` (pondération : critical × 10, warning × 3, info × 1)
- [ ] Format de rapport final avec score global
- [ ] Run `skill-creator improve` pour optimiser la description (trigger precision)
- [ ] Run A/B comparison (skill actif vs sans skill) sur 3 projets
- [ ] README du skill avec instructions d'installation

Validation : benchmark final > 85%, A/B montre un uplift mesurable

### Sprint 6 (optionnel) — Slash commands spécialisés

**Objectif** : extraire des commandes `/audit-instructions`, `/audit-skills`, etc. pour les audits profonds par domaine.

Ce sprint n'est pertinent que si l'équipe utilise le skill global depuis 2+ semaines et demande des audits ciblés.

## Critère de succès

Le skill est considéré comme **done** quand :

1. Un développeur clone un repo interne, lance `audit this workspace`, et obtient un rapport actionable en < 30 secondes
2. Les evals passent à > 85% en mode benchmark
3. Le skill se déclenche correctement dans Claude Code ET dans Copilot agent mode (dual-target validé)
4. Zéro false critical sur un projet correctement configuré (eval négatif = 100%)
5. Au moins 3 membres de l'équipe ont utilisé le skill et donné du feedback intégré

## Hors périmètre v1

- Audit de `settings.json` (permissions, model config) — v2
- Audit de plugins — v2
- Fix automatique (auto-remediation) — v2
- Intégration CI/CD (run l'audit sur chaque PR) — v2
- Registry / publication sur le marketplace Tessl ou awesome-copilot — v2+
- Dashboard HTML — v3

---

*PRD rédigé en mars 2026. Sprint 1 livré le 2026-03-26. Mis à jour pour refléter les décisions d'implémentation (path racine, format evals unifié, logique dual corrigée).*
