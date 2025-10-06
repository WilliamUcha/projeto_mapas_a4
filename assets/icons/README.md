# Pasta para Ícones Personalizados

Esta pasta é destinada aos ícones personalizados do aplicativo.

## Como Adicionar Seu Ícone

1. Adicione sua imagem `app_icon.png` nesta pasta (recomendado: 1024x1024 pixels)
2. Descomente as linhas de assets no arquivo `pubspec.yaml`
3. Adicione a dependência `flutter_launcher_icons` em `dev_dependencies`
4. Configure a geração automática de ícones no `pubspec.yaml`
5. Execute `flutter pub run flutter_launcher_icons:main`

## Formatos Suportados

- PNG (recomendado)
- JPG/JPEG
- Resolução mínima: 512x512
- Resolução recomendada: 1024x1024

## Estrutura Esperada

```
assets/
└── icons/
    └── app_icon.png  # Seu ícone personalizado aqui
```

O ícone será automaticamente redimensionado para todas as resoluções necessárias no Android e iOS.
