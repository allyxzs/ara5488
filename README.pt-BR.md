# 👧 ARA 5488 · Guia · Irmãos e Convivência

[![CI](https://github.com/allyxzs/ara5488/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5488/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5488/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5488/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5488/)

## Sobre
Agent local-first e trilíngue para **Irmãos e Convivência** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 👧 Primeiros passos em irmãos e convivência
- 👧 Rotina de irmãos e convivência
- 👧 Erros comuns em irmãos e convivência
- 👧 Revisão de irmãos e convivência

## Print
![ARA 5488 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5488 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5488.cr` with specs in `spec/ara5488_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
