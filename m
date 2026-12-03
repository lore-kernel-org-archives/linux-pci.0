Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318246;
	b=WPAsMdgm2Ozg4ZucBXDxJy7Tt9m/NgVjuJHKqti4Wwbo6Ku16KoESxxx06wc5ACV5Gv+
	 eI4KXTHTZlrAsfv1UGVy2ad3/UjgRkbQAZcrvIYDjt0qjw6BvcclIgHCeZhG08wiySie3
	 yqysxznOc/MTVtK89eYTMCwUOdSI0eOHWGWLiiFHIREzvMKy3G5xFIVGE5ipE1iT5qDRg
	 wnR8V74uWorEfTe3nyxiriITVAO5PME1hOjIjdpidRIRSAHtI5oCIc6R6lkubRVaYRAkN
	 BknOT1+5yzxpTkVDNqWG/XLlh7LeSGa1zXmz/rD2WZYD13qE65PIgf3HjPOVEMtlI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
	b=OM0VkUFlf5K9uQxxCxCHtKKObFdC6RxHKqmcBJxfgwJKeJzPnR2MGvucUvzx8tqTVafd
	 fNOrnhhAjNwVyoPXQDgwIxk06LyiK9n95nlfz7M65u9UDxUAhG9gqL+Vt5W1iyiWIjkac
	 VOT/DudoYSLyzXKu0CxTAc7p4UveT1iYEmb0+gn1RMB3en97QumFH4W+7sxoQ+AdANcjH
	 416jG7fLRNw+90pujResOVDJGUacsh3/xqgbVHGBuk+FzwpjPYi0H/aXOIZXclUHP8gSs
	 UpwWLG2vRf6GbvxXJAF0V6McXNdXkENZVh0Ub6mOssoc+bj9d/GZoynWrp/K3MTfM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JFEmu6wo;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB90606A681
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB90606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JFEmu6wo
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so13778118eec.0
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 09:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318245; x=1796923045; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
        b=JFEmu6woWCb0vuZk8KpW4y8VQXAcSjb5CjNVLF41m1FFhM7ei4VgNKmdUXKlGQzgF2
         PVrlZt1qO5cGGtYuvKlTuv+dxWAk9p+4yEtF8HzE2F42SiR0aOE5VIeuAQfiOUAmkOHc
         9AfiKrEye7q/x4y3eeSGzxX1mP75YuonfTgxjC9hfkYxuSQ4AMyF95yCYjse8GKJGTa5
         JYxtWl/TwjerLC5uDXE+6WfCD8kND/HTXLpOpY0kkcnI/IPJQ1fsHcHIQ/7K3yh3loK+
         tEwCqjO6BA8A7mA0413tuxIjZ5hy9qDuZD4fzywruRo7qwhDD4cvTmo9ya6O82oYqIYM
         Fejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318245; x=1796923045;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
        b=Il++lvUflqndvRUCLMG3K2FlxMjvttSY6aYr1KaE/jIyx3npwmSm7Jq26xu6yFTLA1
         Goa94nKyg90L17C45sg5IeahlBWxeuVSDS4e8rqOJhXGz2KmWQGyOvUn8PnG9++02TiC
         iD/V7wAjAzzkAM6fsDc+hrCY6XRFuCMxssgLU+fZXX+rXN9vp6cjMZ/FO7n6i8n9PU+c
         MSMD3uuCrMnq4afqFIs7FYKDbQ3X51lXoUaMMsG7BFK89OMX1L984F35ZmdG6cOnpYob
         57HmwNFyV/X6eRdzaNbJZOi8GbCDxsOA8BCbPSwF9Nf184yGS1WV4djOWrZWtX9wThkC
         LD3g==
X-Forwarded-Encrypted: i=1; AL+hErFwUT/vdUihnW1F70ypRcSrWz6tjrqncjh4Y1LLQ0cNKo3uPpGmgZ6Kgn6DZtYVpze2fbgHk/EtJ+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z85AkIG5A32lr+2C1xV+S5w7q+mxzwLUJxLAdo4IhYeeBCEnoMX
	p3j22OwMkuQSDMK6hu5t7dC8LoCEjxiW5Z2ViwyuM9AyotLs3mJ4tfM6vMnmewAt2wq0t+PqLdN
	+i63Ukay6ww==
X-Received: from dlbrd22.prod.google.com ([2002:a05:7022:f116:b0:1b5:b72c:2816])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f319:b0:1b5:cdc4:c43d
 with SMTP id a92af1059eb24-1b5cdc4c4ecmr2812034c88.13.1796318244283; Thu, 03
 Dec 2026 09:17:24 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:39 -0800
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171642.440891-1-irogers@google.com>
Subject: [PATCH 0/2] PCI: endpoint: Set .owner = THIS_MODULE in struct pci_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pci_epc_get() / pci_epc_put() reference count epc->ops->owner, while
none of the four struct pci_epc_ops definitions under
drivers/pci/controller/ initialize .owner:

  1. pcie-cadence-ep (tristate CONFIG_PCIE_CADENCE_EP) - fixes missing
     module pinning when built as a module (has Fixes tag).
  2. pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep (currently
     bool) - initialized for consistency and to prepare for annotating
     pci_epc_ops::owner with __must_init.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Kconfig
module eligibility and Fixes commits, and draft the changelogs. All four
files were build-tested with LLVM=1.

Ian Rogers (2):
  PCI: cadence: Set .owner = THIS_MODULE in cdns_pcie_epc_ops
  PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops

 drivers/pci/controller/cadence/pcie-cadence-ep.c | 1 +
 drivers/pci/controller/dwc/pcie-designware-ep.c  | 2 ++
 drivers/pci/controller/pcie-rcar-ep.c            | 2 ++
 drivers/pci/controller/pcie-rockchip-ep.c        | 2 ++
 4 files changed, 7 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

