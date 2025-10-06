# 🗺️ Mapa OSM

**Aplicativo Flutter completo para visualização e interação com mapas OpenStreetMap**

Um app moderno e funcional que oferece navegação por mapas, busca de endereços e rastreamento em tempo real.

##  Funcionalidades

###  **Visualização de Mapas**
- Interface moderna usando tiles do OpenStreetMap
- Zoom e navegação fluidos
- Marcadores customizados para localização do usuário

###  **Localização em Tempo Real**
- Rastreamento automático da posição do usuário
- Atualização a cada 10 metros de movimento
- Indicador visual quando o rastreamento está ativo

###  **Busca Inteligente de Endereços**
- Barra de busca com autocompletar
- Busca por endereços, cidades, pontos de interesse
- Integração com API Nominatim do OpenStreetMap

###  **Interação com o Mapa**
- Toque no mapa para obter coordenadas e informações
- Centralização automática na localização atual
- Modal informativo com detalhes da localização

### **Controles Intuitivos**
- Botão para ir à localização atual
- Botão para ativar/desativar rastreamento
- Feedback visual do status de rastreamento

##  Stack Tecnológica

| Tecnologia | Versão | Finalidade |
|-----------|--------|------------|
| **Flutter** | 3.35.3 | Framework multiplataforma |
| **Dart** | 3.9.2 | Linguagem de programação |
| **Provider** | ^6.1.5 | Gerenciamento de estado |
| **flutter_map** | ^8.2.2 | Mapas interativos |
| **geolocator** | ^14.0.2 | Serviços de GPS |
| **geocoding** | ^3.0.0 | Conversão endereço ⟷ coordenadas |
| **http** | ^1.1.0 | Requisições HTTP |
| **latlong2** | ^0.9.1 | Manipulação de coordenadas |

##  Pré-requisitos

- **Flutter SDK**: 3.9.2 ou superior
- **Dart SDK**: 3.0.0 ou superior  
- **Android Studio** ou **VS Code** com extensões Flutter
- **Dispositivo físico** ou emulador (recomendado dispositivo real para GPS)

##  Instalação e Execução

### 1️⃣ **Clone o Projeto**
```bash
git clone https://github.com/seu-usuario/flutter_mapas_osm.git
cd flutter_mapas_osm
```

### 2️⃣ **Instale as Dependências**
```bash
flutter pub get
```

### 3️⃣ **Configuração (já incluída no projeto)**
✅ **Permissões Android configuradas**:
- `ACCESS_FINE_LOCATION` - GPS de alta precisão
- `ACCESS_COARSE_LOCATION` - GPS de baixa precisão  
- `INTERNET` - Acesso à internet para tiles

✅ **Arquitetura MVVM implementada**
✅ **Ícone personalizado configurado**
✅ **Provider setup completo**

### 4️⃣ **Execute o App**
```bash
# Para Android
flutter run

# Para dispositivo específico
flutter run -d <device-id>

# Para listar dispositivos
flutter devices
```

##  Arquitetura do Projeto (MVVM)

```
lib/
├── 📄 main.dart                     # App setup + Provider configuration
├── 📁 models/
│   └── 📄 location_model.dart       # Data model (lat/lng, address, timestamp)
├── 📁 services/                     # Business logic layer
│   ├── 📄 location_service.dart     # GPS & positioning services
│   └── 📄 geocoding_service.dart    # Address ⟷ coordinates conversion
├── 📁 viewmodels/                   # State management
│   └── 📄 location_viewmodel.dart   # Provider-based ViewModel
├── 📁 views/                        # UI screens
│   └── 📄 map_screen.dart           # Main map interface
└── 📁 widgets/                      # Reusable components
    ├── 📄 map_widget.dart           # Interactive map component
    └── 📄 search_bar_widget.dart    # Search functionality widget
```

###  **Padrão MVVM Implementado**
- **Model**: `LocationModel` - Estrutura de dados
- **View**: `MapScreen` + Widgets - Interface do usuário  
- **ViewModel**: `LocationViewModel` - Lógica de negócio + Estado
- **Services**: Camada de dados (GPS, API, etc.)

##  Como Usar

###  **Busca de Endereços**
1. **Digite** na barra de busca (ex: "Porto Alegre, RS")
2. **Selecione** um resultado da lista sugerida
3. **Visualize** - o mapa centraliza automaticamente na localização

###  **Localização Atual**
1. **Toque** no botão azul (🎯 `my_location`)
2. **Permita** acesso à localização quando solicitado
3. **Pronto** - o mapa vai para sua posição atual

###  **Rastreamento em Tempo Real**
1. **Ative** o botão verde (📍 `location_on`)
2. **Observe** o indicador "Rastreando" no canto superior
3. **Mova-se** - o mapa segue automaticamente (atualiza a cada 10m)
4. **Desative** tocando no botão (fica vermelho quando ativo)

###  **Exploração do Mapa**
1. **Toque** em qualquer ponto para ver coordenadas
2. **Zoom** com gestos de pinça
3. **Navegue** arrastando o mapa
4. **Informações** aparecem em modal na parte inferior

##  Permissões

### Android
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.INTERNET" />
```

### iOS
Adicione no `Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Este app precisa acessar sua localização para mostrar no mapa</string>
```

##  Personalização do Ícone (Já Configurado)

✅ **Sistema de ícones automático já implementado!**

###  **Para Trocar o Ícone:**
1. **Substitua** a imagem: `assets/icons/app_icon.png`
2. **Gere** os ícones: `flutter pub run flutter_launcher_icons`
3. **Rebuild** o app: `flutter clean && flutter run`

###  **Especificações:**
- **Tamanho**: 1024x1024 pixels (recomendado)
- **Formato**: PNG com fundo transparente
- **Geração automática**: 5 tamanhos para Android (48px-192px)

###  **Configuração (já feita):**
```yaml
# pubspec.yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

# flutter_launcher_icons.yaml  
flutter_launcher_icons:
  android: "launcher_icon"
  image_path: "assets/icons/app_icon.png"
```

##  Troubleshooting

###  **Erro de Permissão de Localização**
```
❌ LocationServiceDisabledException
```
**Soluções:**
- ✅ Permissões já configuradas no `AndroidManifest.xml`
- ✅ Teste em **dispositivo físico** (emulador tem limitações GPS)
- ✅ Ative GPS/Localização nas configurações do dispositivo

###  **Mapas Não Carregam**
```
❌ Tiles não aparecem ou tela branca
```
**Soluções:**
- ✅ Verifique conexão com internet
- ✅ Permissão `INTERNET` já configurada
- ✅ Aguarde alguns segundos (tiles são baixados sob demanda)

###  **Busca Não Funciona**
```
❌ Lista de resultados vazia
```
**Soluções:**
- ✅ Verifique conectividade de rede
- ✅ API Nominatim pode ter rate limit (aguarde 1 minuto)
- ✅ Digite endereços mais específicos (cidade, estado)

###  **Performance no Emulador**
```
❌ App lento ou travando
```
**Soluções:**
- ✅ Use **dispositivo físico** para melhor performance
- ✅ Emulador: Aloque mais RAM (4GB+)
- ✅ Ative hardware acceleration

##  **Performance & Otimizações**

###  **Configurações Implementadas**
- **Precisão GPS**: LocationAccuracy.high
- **Filtro de distância**: Atualiza a cada 10 metros
- **Debounce na busca**: Evita spam de requisições
- **Cache de tiles**: Mapas carregam mais rápido
- **Lazy loading**: Componentes carregam sob demanda

###  **Compatibilidade**
- **Plataforma**: Android (iOS configurável)
- **SDK mínimo**: Android API 21 (Lollipop 5.0)
- **Testado em**: Emuladores e dispositivos físicos
- **Resolução**: Adaptável a diferentes tamanhos de tela

##  Contribuição

Contribuições são bem-vindas! Para contribuir:

1. **Fork** o projeto
2. **Crie** uma branch: `git checkout -b feature/NovaFuncionalidade`
3. **Commit** suas mudanças: `git commit -m 'Add: Nova funcionalidade'`
4. **Push** para a branch: `git push origin feature/NovaFuncionalidade`
5. **Abra** um Pull Request



---

<div align="center">

**Desenvolvido com ❤️ usando Flutter**

*Mapa OSM - Navegação inteligente e intuitiva*

</div>
