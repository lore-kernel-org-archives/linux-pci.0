Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410416;
	b=mdQimeoaL85Ict8UtOzrGHIFb2YI2QQodKj3ogOmRQNCOwsJLrnhEqCB9a0Xdcj4VMRW
	 Y5GqCmWRtOWM/LfdTferjuuhcXat/YIo2VL8hAYw6eIjCmtXhlDrLQ5PfMCpZ+bz563g2
	 v2X//S3R2z8tMF7yPQFYirc4SdmUbWi07vZH6AC/pBk8jYHGVW18BRYKmoI0Zq9MWT2h3
	 cBbexIZ2OLDHF0MoJ72nkn40iZaNk+UaU/GmMEWSaZYJnKATFyBriR4WLokxNpxIZmeLd
	 vTsbV9pIjJaCvXm3lVajnUV7kv/iLPO23DLvpEEzvhoWe6tNNI2F8OwWMnQWqMdsUpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w0A5/13OujwxfzjVvZy1oGrqBclt1UC4Z81p4s2sccE=;
	b=I3YPF5u6kCGHGC0CSvAjoFjBmhA/t182801B07Smg6oCsR1A8nJ3ibpk7QdcfLiGavQu
	 CfgxSg2lzDneEJvdQLeqbghGhrzNp6ItzXMfIG09udeBc7Z4XlmMkcgKvPVlngq8ca+af
	 aS098zIvMo7ONyP32ZHwbf4pi35bsm3Ckbc4V+ZBN011LIr1+CATz52dSj1ZSK9p6tn1A
	 aoWutsVkZIrtsmjOObWyMVd6WYuG9MjBeIGWFXuKXkHx6NJ/xS/cW3j9iISt/xRUipRJv
	 NEu5uyQZZ3N28KDjBgJ2Jp/GzXfUrDqUiOphxmN9JEin7ix+LuONrR6manbevA0cO2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLL6VKuE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA637606A322
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 18:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLL6VKuE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B001F00A10;
	Fri,  4 Dec 2026 18:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796410416;
	bh=w0A5/13OujwxfzjVvZy1oGrqBclt1UC4Z81p4s2sccE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eLL6VKuEmcambqgZndZTB8psR0TAiG+iH2F5dlE4m6sfF1e6i98b9En3QjjQLhzi7
	 7IubvScjJcsCTdJQRpK7quLO4zzvCdTJQcPz0VNwKCZTVRXwtyy1TzXkpCQ/+HQVAQ
	 KjK3ZTWpj1ywiwru7i6ajapRNpql3NywAIyYEWSY9m1bYW5WOJTYzYd35uR6OZivN8
	 t8JT9PE+yyjvQcp7xISbHPAKfEcWm6mzUBaBn/vXvRFlBLURhOoU/vYHMene3cCJla
	 S/2tNv2v+M/RzjcG1x0VKLRvoy9afsB46fI1hHTRhZJzAr7wNp4YSZXrh4fbCqlDZK
	 /wBiJZ3IMjsrQ==
Message-ID: <sashiko-outbox-250467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] PCIe Flit Logging Ext Capability Support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yazen Ghannam" <yazen.ghannam@amd.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261204181556.1418843-1-yazen.ghannam@amd.com>
References: <20261204181556.1418843-1-yazen.ghannam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:53:35 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: Add pci_clear_and_set_config_word()"): 1 potential
  issue (1 Medium)
- Patch 3 ("PCI/FLIT: Add support for Flit Logging Extended Capa..."): 5
  potential issues (4 Medium, 1 Low)
- Patch 4 ("PCI/FLIT: Add support for the Extended Flit Error Co..."): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 5 ("PCI/FLIT: Signal Flit Error Counter events with ERR_COR"):
  10 potential issues (9 Medium, 1 Low)
- Patch 6 ("PCI/FLIT: Manage Flit Logging on Endpoint Upstream P..."): 7
  potential issues (1 High, 6 Medium)

Detailed reviews have been sent as separate replies to patches 2-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204181556.1418=
843-1-yazen.ghannam@amd.com
