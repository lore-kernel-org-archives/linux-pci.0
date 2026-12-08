Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754026;
	b=Ej4m5/0oZVsQomkMsNUedEsif+uLV/u2PchS2LCDVu5b9oT/JyECswGHWHsUWC5sdjNP
	 RTT4t0a5K9jgCpvK8B2EYX/UoOwHJQk5dlBbU+0OivfImwaAKRNkiq8UNsVSgZygEqMrr
	 ZxNpnulog6i3+L++e66Y3Ht+yzBw4dHc4QxIufy2arw82NAYeQAnEZCfYdg6/jYl7vYjy
	 yy8sytYvDccjGAJ06py9sQ0HTiLTIbJEkniJLropzr4K00nvVlHiFJlJUtpq0/1ET7JNG
	 0Bz+aXlq7QlpBeUGXLM8sGPEvoqi6PwXewv+h3KRvdeUUcI0xLnXeRP4O/1+qBw8p+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R5zrS8vGNCKXpixmdNs7FHYTg+NtJx5LWWU4m5W9V5Y=;
	b=RcyQ1l2UTPgKmjgAuGkRGl9l7yEgFq7SM+jfip5jhhT7kYy3cTvB/H3ZVCavZ/F8s7EU
	 cIkRDiSe6ikwcAQVH0hbjdVrix0Nfhz3ForDoWCrrYlf30xi9Rv+lktCRXCHDUxsLPf5R
	 s7EZRpTp2bfltKNYGEvkPGp63mXvYM30EHUqT7QhjkTvAd2jkoqsAjOOaCfand87nzORI
	 yT/LXQHwiIdJCZJ+/RIGhaenzcuks7GPgQGtZFN3Be8bRzcBICRO4ZtD6Cq0synpA4wNA
	 yBvjbsyEQU3EiMJj1D1c4zKH6/mkUZ8C1N1IsZW98i3cvafJe/PJ2F1Wvdbp1wNHNfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GoTLdPob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9076606A32F;
	Tue,  8 Dec 2026 18:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GoTLdPob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D3E1F0092B;
	Tue,  8 Dec 2026 18:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754026;
	bh=R5zrS8vGNCKXpixmdNs7FHYTg+NtJx5LWWU4m5W9V5Y=;
	h=From:To:Cc:Subject:Date;
	b=GoTLdPobHLZ4qRtueIx1zAcxCr1X3vxQ/qfVAP+5aD0K+XBTD9ISVdoH9RvFTdz7k
	 wCGGjiHOjaaF5Ka+V0GwyXHFX9S4bRof2U7a+ScIOipRVRRm1IUYKCU68fOtA/U1Xr
	 rgG75X9hc/upMMqPydgM5ZgYMZDeF5G7Whh1wmmT9SyG2WDhF6zmwNVaI4YCEQoeC8
	 Ex1k/qAo1/ArganncQj07w4hx81IO0aWpG+eeDVI4Fna5jvC4mKwCC5z8BCsShuJS4
	 xtFOLQ0Mdch43ieUJ0VfOZmjslQQUSGpPHBHUCg4/FrNByx+z7FJiEQPKOxseDl1b3
	 O+PAJ6hH2KdAw==
From: Sasha Levin <sashal@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Imre Kaloz <kaloz@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Mark Brown <broonie@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MIPS: PCI: xtalk-bridge: use pci_assign_unassigned_bus_resources()
Date: Tue,  8 Dec 2026 13:20:24 -0500
Message-ID: <20261208182024.3355014-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()") in the
pci tree removes pci_bus_assign_resources(), after converting the
callers that tree has. Commit 258a9415889d ("MIPS: PCI: xtalk-bridge:
assign slots the PROM leaves unconfigured") added a new caller in the
mips tree, so the driver no longer builds once the two trees are merged,
as in linux-next:

  arch/mips/pci/pci-xtalk-bridge.c:701:2: error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

Call pci_assign_unassigned_bus_resources() instead, as the pci tree did
for ftpci100 and Dino. It also sizes the windows of any bridges on that
bus first, which does nothing when there are none.

Fixes: 258a9415889d ("MIPS: PCI: xtalk-bridge: assign slots the PROM leaves unconfigured")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Build tested only (ip27_defconfig and ip30_defconfig, clang), I have no
SGI hardware to boot it on. pci_assign_unassigned_bus_resources() is
already in mainline, so this can go in through the mips tree by itself.

 arch/mips/pci/pci-xtalk-bridge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
index 8270073444933..1c5d7b10ff9db 100644
--- a/arch/mips/pci/pci-xtalk-bridge.c
+++ b/arch/mips/pci/pci-xtalk-bridge.c
@@ -698,7 +698,7 @@ static void bridge_setup_ppb(struct pci_dev *ppb,
 	pci_write_config_dword(ppb, PCI_PREF_BASE_UPPER32, 0);
 	pci_write_config_dword(ppb, PCI_PREF_LIMIT_UPPER32, 0);
 
-	pci_bus_assign_resources(ppb->subordinate);
+	pci_assign_unassigned_bus_resources(ppb->subordinate);
 }
 
 /* Map devio window @win, at its own address, in memory or I/O space. */

base-commit: da9099470a6f50142bdeecec6cd8922e58286fa3
-- 
2.53.0

