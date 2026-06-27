# HISTORICO.md — AseHub

## 1. Pesquisa de mercado — Launchers e Hubs para Aseprite (jun/2026)

### O que foi pesquisado
Ferramentas existentes na comunidade Aseprite que agregam, organizam ou centralizam
o acesso a scripts e extensões.

### Resultado
Apenas dois projetos com alguma sobreposição foram encontrados:

**Script Launcher + Fave** (StepOne, jul/2025, itch.io/steponedrawcircle)
- Script .lua avulso que lista todos os scripts da pasta de scripts e permite marcar favoritos.
- Limitações: somente scripts .lua (não toca em comandos de extensões), sem categorias,
  sem busca, sem descrições, sem metadata.
- Não é possível associar atalho de teclado (é um script, não uma extensão com newCommand).
- Validou a demanda; não resolve o problema completo.

**Pixel Projects** (CarbsCode, mai/2025, $5, itch.io/carbscode)
- Extensão de gestão de grupos de abas/arquivos abertos por projeto.
- Não é um launcher de ferramentas; sem sobreposição real com o AseHub.

**Conclusão:** AseHub preenche um gap real. Nenhuma ferramenta cobre scripts + extensões
+ busca + categorias + descrições em uma única Dialog acionável por atalho.

---

## 2. Survey: Extensões e Scripts Aseprite — Comunidade

### Produtividade / Utilidades
| Nome | Autor | Função | Preço |
|---|---|---|---|
| Magic Pencil | Kacper Woźniak | Modos extras de pintura, contorno automático no pincel | Pago |
| FX for Aseprite | Kacper Woźniak | Outline colorido, neon, parallax FX, 3-shear rotation | Pago |
| NxPA Studio | Kacper Woźniak | Upscaling sem novas cores (Eagle, Scale2x, Hawk), análise | Pago |
| Animation Suite | Kacper Woźniak | Import de animação de outro sprite, gerador de loop | Pago |
| Brush Transformations | Kacper Woźniak | Rotacionar e espelhar pincéis customizados | Pago |
| Select Content / Center Image / Extend Cel | Kacper Woźniak | Utilitários de fluxo | Pago |
| Modify Frame Rate / Cel Tracking | Kacper Woźniak | Controle de timing de animação | Pago |
| Theme Preferences | Kacper Woźniak | Customizar cores e temas da interface | Pago |
| thkwznk/aseprite-scripts | thkwznk | Suite: Advanced Scaling, Add Inbetween, Analyze Colors, Touchscreen, Sprite Analyzer, Animation | Gratuito (GitHub) |
| The Tween Machine | CarbsCode | Gera frames interpolados entre keyframes | ? |
| Quick Color Hotkeys | CarbsCode | Atalhos de deslocamento Hue/Sat/Val por valor fixo | ? |
| BG Auto-Scroll / Carbs Toolbar | CarbsCode | Preview de scroll parallax; barra de atalhos | ? |
| Pixel Projects | CarbsCode | Gestão de grupos de abas (arquivos) por projeto | $5 |
| Layer Presets | fletch | Salvar/carregar estruturas de camadas nomeadas | Gratuito |
| Super Export | fletch | Export em qualquer escala/porcentagem (além de 1000%) | Gratuito |
| Font Custom | fletch | Gestão de fontes pixel dentro do Aseprite | ? |
| C.T. Anti-Aliasing | C.T. Matthews | AA automático de pixel art (detecta diagonais) | ? |
| Aseprite Dithering Brushes | xokem | Pincéis de padrões de dithering prontos | ? |
| Pixel Font Converter | YellowAfterlife | Converte pixel font (imagem) em fonte TTF | Gratuito |
| Parallixel | Devkidd | Geração automática de scroll parallax seamless | ? |
| Isometric Guidelines | Noesteryo | Guias isométricas 2:1 no canvas | ? |
| 1-Point Perspective Helper | GunTurtle | Gerador de perspectiva de 1 ponto via Dialog | ? |
| Normal Toolkit | Mooosik | Geração de normal maps dentro do Aseprite | Free/doação |
| Aseprite Companion | Jon Cote | Gestão de tons (shades) por grupo de cor | Pago |
| Aseprite Gradients Extension | TLiaD | Mais de 100 padrões de dithering | ? |
| Attachment System | Aseprite (exp.) | Sprites modulares hierárquicos (experimental) | Gratuito |
| Retro Diffusion | Astropulse | IA pixel art integrada; palettize; neural resize | ~$65 |
| Lospec Palette Import | Comunidade | Import de paletas direto do Lospec.com | Gratuito |
| Pribambase | ? | Link ao vivo Aseprite ↔ Blender (UV update em tempo real) | Gratuito |
| oklab hueshift | ? | Hue shift no espaço perceptual OKLAB | Gratuito |
| AseGit | ? | Controle de versão de arquivos .aseprite | Gratuito |
| K-Centroid Downscale | Astropulse | Downscaling por k-means, ótimo para pixel art gerada | Gratuito? |
| Script Launcher + Fave | StepOne | Launcher de scripts avulsos com favoritos (SOMENTE scripts) | Gratuito |
| Audio Sync for Aseprite | ? | Sincronização de áudio com timeline de frames | ? |
| Reflecto | ? | Reflexos verticais automáticos de sprites | ? |
| Path Animator Script | Gasparoken | Animação de sprite ao longo de trajetória definida | ? |
| Sprite Analyzer | thkwznk | Live preview com breakdown (valores, silhueta, outline) | Gratuito |
| Touchscreen Extension | thkwznk | Controles on-screen para usuários de tablet | Gratuito |
| Voxel Suite | ? | Preview ao vivo do sprite como modelo 3D voxel | ? |
| PSD Import Script | ? | Import de arquivos .psd no Aseprite | Gratuito |

---

## 3. Survey: Ferramentas Procedurais e VFX Standalone

| Nome | Plataforma | Função | Preço |
|---|---|---|---|
| Pixel Composer | Win/Linux | Node VFX editor (100+ nós, procedural, animado, batch) | Free/Premium |
| SpookyGhost | Multi | Animação procedural de sprites (ondulação, deformação por curvas) | Gratuito |
| Tilemancer | Web | Gerador procedural de tiles com variações automáticas | Gratuito |
| TilePipe2 | Desktop | Gera as 47 variações de autotile a partir de tile base | Gratuito |
| Tilesetter | Desktop | Tileset completo + preview de mapa em tempo real | Free/Pago |
| Tilekit | Desktop | Tilemap com pattern-based auto-tiling avançado | $20 |
| TintForge | Desktop | Recoloração em massa de sprites com presets | ? |
| Pixel FX Designer | Desktop | Designer visual de partículas e VFX para pixel art | ~$15 |
| Juice FX | Desktop | Aplicar efeitos de "juice" (bounce, shake, squash) em sprites | Gratuito |
| PixelOver | Desktop | Conversão de imagem/foto → pixel art com controle fino | ~$20 |
| PixaTool | Desktop | Vídeo e imagem → pixel art em lote | Pago |
| CryPixels | Desktop | Gerador procedural de sprites (naves, aliens, ícones) | $20 |
| Pixel Planet Creator | Web | Gerador de planetas animados em pixel art | Free/Pago |
| Medieval Fantasy City Gen. | Web | Gerador procedural de cidades medievais (watabou) | Gratuito |
| Laigter | Desktop | Normal maps para sprites 2D, tem CLI | Gratuito |
| dpixel | Desktop | Upscaling de pixel art com algoritmos clássicos (hq2x, xBRZ) | Gratuito |

---

## 4. Survey: Geradores Modulares de Personagens / Assets

| Nome | Plataforma | Partes próprias | Import paleta | Animações | Preço |
|---|---|---|---|---|---|
| Sprite Mixer | Web | ❌ | ❌ | 110+ | Free+packs |
| Pixel CharaGen | Web | ❌ | ❌ | Limitadas | Gratuito |
| Retro Char. Creator | Desktop | ❌ | ❌ | Algumas | ? |
| RPG Creator (edermunizz) | Web | ❌ | ❌ | Walk 4dir | Gratuito |
| Asset Forge (Kenney) | Steam | ✅ (3D blocks) | N/A | Via render | $20–40 |
| TileConjurer | Desktop | Limitado | ❌ | ❌ | ? |

Lacuna universal: nenhum permite importar partes próprias nem paletas Lospec.
O PixelDoll Studio (ecossistema PixelForge) é a proposta que preenche este gap.

---

## 5. Survey: Pipeline 3D → Pixel Art

| Nome | Tipo | Função | Preço |
|---|---|---|---|
| Blender | DCC 3D | Render ortográfico low-poly como base para pixel art | Gratuito |
| Crocotile 3D | App especializado | Cenas 3D com tiles pixel art; render pixel-perfeito | Pago (Steam) |
| Sprytile | Plugin Blender | Tile-mapping pixel-perfeito diretamente em geometria 3D | Gratuito |
| MagicaVoxel | Editor voxel | Modelos voxel com renderer; câmera isométrica | Gratuito |
| picoCAD | Modelador micro | Modelos 3D minúsculos com textura pixelada | ~$6 |
| Pribambase | Plugin Python | Link ao vivo Aseprite ↔ Blender | Gratuito |

---

## 6. Survey: Ferramentas Externas (Python, Godot, etc.)

### Ecossistema PixelForge (próprias)
| Ferramenta | Linguagem | Função | Status |
|---|---|---|---|
| PixelForge Core | Python | Motor de geração de assets em lote; PixelAsset, SilhouetteAnalyzer, ItemGenerator, BatchGenerator, AsepriteWriter | 80% implementado |
| Gerador de Silhuetas Paramétricas | Python | Silhuetas via schemas JSON (primitivas + noise) | Especificado |
| Iluminação Direcional | Python | Normal estimation + shading por ângulo de luz | Especificado |
| PixBatch | Python + GUI | Processador visual em lote (resize, outline, palette remap, rename) | Especificado |
| Gerador de Rochas e Minérios | Python | Pipeline end-to-end: silhueta de rocha + cluster com regra de adjacência | Especificado |
| WFC para Tiles | Python | Wave Function Collapse para tilemaps coerentes; export Tiled JSON | Especificado |
| AI Schema Generator | Python + Claude API | Gera JSONs de configuração do PixelForge via LLM | Especificado |
| PixelDoll Studio | Godot 4 / HTML5 | Gerador modular de personagens com partes importáveis e paletas Lospec | Especificado |
| PixPalette | HTML5 / JS | Harmonia de paleta com rampas e hue shifting para pixel art; export .gpl | Especificado |
| TileForge Live | Godot 4 | Autotile + preview de mapa integrado em tempo real | Especificado |
| Variador Universal | Lua / Aseprite | Variações de cor em lote sobre arte existente | Arquitetura pronta |
| Montador Modular | Lua / Aseprite | Composição de partes com sistema de âncoras CYAN/MAGENTA | PoC funcional (2 partes) |
| AnimDiff | Lua / Aseprite | Análise de consistência de animação frame a frame | Conceito |

### Bibliotecas Python usadas no PixelForge Core
| Biblioteca | Função |
|---|---|
| numpy | Arrays de pixels; operações matriciais vetoriais |
| Pillow | I/O de imagem (PNG); operações básicas |
| scipy | Morfologia (erosão, dilatação); distance transform; análise de silhueta |
| noise | Perlin/Simplex noise para texturas procedurais |
| PyInstaller | Distribuição como executável sem Python instalado |

---

## 7. Ferramentas propostas como gaps (não existem como produto completo)

Identificadas em 10_FERRAMENTAS_FALTANTES.md e confirmadas como ausentes na pesquisa:

| Nome | Tipo | Diferencial vs. mercado | Prioridade |
|---|---|---|---|
| PixelDoll Studio | Godot/HTML5 | Único gerador modular com partes importáveis e paletas Lospec | Alta |
| PixBatch | Python GUI | Único processador visual em lote específico para pixel art sem código | Alta |
| PixPalette | HTML5 | Harmonia com rampas e hue shift para pixel art, export .gpl | Média |
| TileForge Live | Godot 4 | Une criação de autotile e preview de mapa ao vivo numa só janela | Média-alta |
| AnimDiff | Lua | Análise de consistência temporal de animação (boiling, palette, pivot) | Média |
| StyleSync | Python | Unificação de estilo visual de sprites de fontes diversas | Média |
| SpriteAudit | Python/Lua | Auditoria estrutural de spritesheets | Média |

---

## 8. Notas de arquitetura validadas na pesquisa (jun/2026)

- `app.fs.listFiles()` funciona sem full trust (lista nomes); `io.open` requer full trust
  (lê conteúdo de arquivo). Distinção crítica para o design do modo degradado do AseHub.
- `app.command[id]()` é a única forma confiável de invocar comandos de extensões externas;
  reflection via Lua não é suportada pela API do Aseprite.
- `Dialog:modify` requer `app.apiVersion >= 21`; travar no início do script é obrigatório.
- `app.fs.userConfigPath` e `app.fs.userScriptsPath` são OS-agnostic; nunca hardcodar caminhos.
- O modo "UI with multiple windows" (Experimental) pode quebrar extensões de terceiros;
  testar sempre com essa flag desligada em Edit > Preferences > Experimental.
- `plugin.preferences` é a forma correta de persistir dados entre sessões sem acesso ao FS.
