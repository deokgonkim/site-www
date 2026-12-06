---
# Title of your post. If not set, filename will be used.
title: "This Year"
date: 2026-12-06T11:00:00+09:00
draft: false

# Set weigth to 1 to mark this post as sticky post.
weight: 10

# List of authors of the post.
authors:
  - dgkim

# Tags for this post.
tags:
  - "year"

---

### Dec 2026

- Experimented with AI `Agent Orchestration` / `Multi-Agent Workflows`
  - `Hermes Agent` for task coordination
  - `Claude Code` for coding tasks
  - Used `tmux` to observe coding sessions in real time
  - `Hermes Agent` powered by a local LLM
  - `Claude Code` powered by Anthropic's Claude model

### Nov 2026

- Start using `Hermes agent`
  - Ordering via slack
  - Periodic task
  - Server access (restricted permission)
  - Google API ( google drive, google mail, ... )
- Tested [google authenticator 2fa](https://github.com/dgkim-lab/example/tree/main/google-authenticator/google-authenticator-2fa-sample-app)

### Oct 2026

- Tested [yubikey fido2 2fa](https://github.com/dgkim-lab/example/tree/main/yubikey/yubikey-2fa-sample-app)
- Reset `pico-pc` for `hermes agent` only (was hosting proxmox ve)
- Started a new Job
- Tested [hermes agent](https://hermes-agent.nousresearch.com/)
- Updated my devices to `ubuntu 26.04` (were running `ubuntu 24.04`)

### Sep 2026

- Vibe code [game](https://github.com/dgkim-lab/game)
- Tested [directus](https://directus.com/)

### Aug 2026

- Created new App [pantry-pal](https://github.com/dgkim-lab/pantry-pal)
- Started using [CachyOS](https://cachyos.org/) on my `Yoga Slim 7`
- *Tested [ceph](https://ceph.io/en/) on my `proxmox-pico-pc` (but I don't have enough hosts to test, I just tested single node)* 
- Deployed [mosquitto](https://mosquitto.org/) server to collect laptop battery SoC from `HomeAssistant`
- Created new App [battery-monitor](https://github.com/dgkimnet/battery-monitor)
- *My `RPi4` died...*
- Deployed [openclaw](https://openclaw.ai/) on my `k3s` cluster
- *Tested [AWS Bedrock](https://aws.amazon.com/bedrock/)*
- *Tested and deployed [opensign](https://www.opensignlabs.com/) on my `k3s` cluster*

### Jul 2026

- Tested [github speckit](https://github.com/github/spec-kit) https://github.com/dgkim-lab/spec-kit-rmovie
- Tested on my `k3s` cluster
  - Apply [grafana faro](https://grafana.com/oss/faro/) on my `rmovie` (but didn't work as expected)
  - Deployed [open webui](https://openwebui.com/)
  - Deployed [grafana tempo](https://grafana.com/docs/tempo/latest/)
  - Deployed [otel-collector](https://opentelemetry.io/docs/collector/)
  - Deployed [grafana](https://grafana.com/)
  - Deployed [redash](https://redash.io/)
  - Deployed [frp](https://github.com/fatedier/frp)
  - Deployed [vault](https://www.hashicorp.com/en/products/vault)
- Deployed new [rmovie](https://github.com/dgkim-lab/rmovie)

### Jun 2026

- Tested and Deployed [K3s](https://k3s.io/) on My new Home server
  - `Proxmox VE`
  - `OpenLDAP` as lxc container
  - `Postgresql` as lxc container
  - `K3s` as VM
  - `argocd`, `cert-manager`, `istio`, `kiali`, `jaeger`, `promethus`, `keycloak`, `argocd-rollouts`, ...
  - total 45 pods
- Bough new my new home server `Lenovo M720q`
- Tested `keycloak` with `aws iam identity center` and `google workspace`
- Tested `k8s` ecosystem
  - `istio` + `kiali` : [kube-hello-kiali](https://github.com/dgkim-lab/kube-hello-kiali) to monitor internal communication between pods
  - `jaeger` : for tracing
  - `grafana` : just installed.

### May 2026

- First [experience](/posts/proxmox-first-impression/) of `Proxmox VE`
- Erased my `XDO Pico PC` (removed windows 11, installed `Proxmox VE`) : To test `k3s` on `VM`
- Erased my `Lenovo Yoga Slim7 carbon(13iap7)` (removed ubuntu, installed windows 10) : sell it or not? I don't know.
- Created my separate github [dgkim-lab](https://github.com/dgkim-lab) for experimental projects
  - originally most of experiment is done in single repository [example](https://github.com/dgkim-lab/example)
- Tested [K3s](https://k3s.io/) + [argocd](https://argo-cd.readthedocs.io/)
- Bought [Xiaomi Redmi 14C](https://www.mi.com/global/product/redmi-14-c/specs/) as second phone
- Tested [typespec](https://typespec.io/) + [swagger](https://editor.swagger.io/)
- Tested [diagrams](https://diagrams.mingrammer.com/)
- Tested [keycloak](https://www.keycloak.org/) server

### Apr 2026

- Started reading [Kotlin in Action](https://www.manning.com/books/kotlin-in-action)
- Find a new Job
- Create slack mail-like tui [slail](https://github.com/deokgonkim/example/tree/main/slack/mail-like-tui)
- Started using [Dropbox](https://dropbox.com)
- *Discontinued selling Notion templates (due to lack of sales)* 
- *Discontinued selling Cults3d designs (due to lack of sales)*

### Mar 2026

- Deleted AWS EC2s
  - one migrated to home server
  - one [Migrated to DropBox](/posts/compare-cloud-storage/)
- Updated [public.dgkim.net](https://public.dgkim.net/)
  - Publish [Linux Softwares](https://public.dgkim.net/linux-software/) using https://quartz.jzhao.xyz/
  - Publish [Mac Softwares](https://public.dgkim.net/mac-software/)
- Tested [Copilot CLI](https://github.com/features/copilot/cli)
- Tested [opencode](https://opencode.ai/)
  - with `Big Pickle` model and with `qwen2.5-coder-7b-instruct-mlx` on `LM Studio` running on `M1 Pro Macbook`
- Project [bookmark-dash](https://github.com/dgkimnet/bookmark-dash)
- *Closed site priny.frontde.site*
- *Closed site cafe.frontde.site*

### Feb 2026

- Tested [lmstudio](https://lmstudio.ai/)
- Tested [openwebui](https://openwebui.com/) + [ollama](https://ollama.com/) (using local LXC container for environment isolation purpose)
- Migrate `Apple Notes` to `Obsidian`
- Migrate `Google Keep` to `Obsidian`
- *Upload dgkim Gaming videos*
- *Upload Error in apple maps shorts*
- *Stopped using Dropbox, Todoist*

### Jan ~ Feb 2026

- Migrate from `iPhone Photos` and `ownCloud` to `Google Photos`

### Jan 2026

- Started using `Google Photos`
- Project [Send to Linux](https://github.com/dgkimnet/sendtolinux/)
  - Run on Linux, to receive text from an iOS (similar to [example/flask/local-webserver](https://github.com/deokgonkim/example/tree/main/flask/local-webserver))
  - Gnome extension + Go backend (flatpak build)
- Published notion template for sale [My digital assets](https://www.notion.com/templates/my-digital-assets)
- *Stopped using Moka Pot*
- *Cancel UPlus cellphone line(Jan 20)*
- *My first thermalpaste replacement (beelink mini s)*

---

[Tech News 2026](/pages/tech-news/tech-news-2026/)

> [!note]- Leaving from Apple services
> No perticular reason for leaving. but, currently I use Linux desktop as a primary laptop.  
>> Notes : I used only on iPhone.  
>> so, I decided to migrate to notion or obsidian.  
>> I also used google keep for work.  
>> I still think google keep is good for daily note, but I migrated google keep note to obsidian
> 
>> Photos : I wanted to manage the photos in a single storage. there were other photos in owncloud.
