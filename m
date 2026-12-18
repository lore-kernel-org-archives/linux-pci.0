Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578954;
	b=1B1HxVIYmqRpYaSubyFq2naahYLi1JvaBcYNfBMDn937CF2Pm4jotfa5vZeaNDgWsPN4
	 A7JS34Muq5Fy8R+6KuKopciFvOD5Lr0RYi2TVjGHfZZn8WmrpYwuWVYSmP1i39NxC7o0N
	 L7LeTQQDvp1s8O/UXezGMOVWaN05Gd/CWyV+Dlt3P1UUFAvass3yXWxzwZRBk/1EJCZY1
	 6vD7ByRPo7Ap/qPV/uvL+PzZjLGgEtI4h/aIc/6Ka5TX78z/7cPlArM18Pvl+uEfZ5K0i
	 DeVpgijumryCmtaosvyqHBGP/SKn4JIBOiLsbVhgfwCHc0F/yFHsRMo6NwMV2cbXO5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
	b=Bc5qvPy1VwXOkANZW9+f75+Ji22559q6q3Bf0t3GuzYAdXTYV9B8cigZYnhHkTyVZoEC
	 A7bKOcFVsji4O1clIGSRBETGWYS70U0OidmhQb8Ggn8taswmU3PbRIyJ42G1QpXWq0E9L
	 BXkDKkwTJwVSdIASfxtAprP/qdr7OUUUJp+IPt54BZOXZnGOHaHDqE6EzFBgehdhA/D2r
	 jdxnGUPD7ybL0ridZszhYB/t1KmP/zyteSPOcqgTaTh3c6tCQOXbgdL6G4GEiyj1Bf+Gd
	 wEPb78q6zVDU1Kt4djOhLAo2D4K3u4uXqPss5sDwzlOrMkS1smx0LvtYN6pxqK5pISQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZimJP2+L;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FEE606A6AE
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FEE606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZimJP2+L
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e6cea06b1fso1401380b3a.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578953; x=1798183753; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
        b=ZimJP2+LVAkHPCdrjUJbrd2KHTqX81Bf34/Ws8CzCpmROpT+Tyy6AdevPTKgCwSi90
         MGprCwXiFM9r43UCuJMieJjwmlfD8Vlf50G3zuFiEXP09/URb0wTemqUsnmvVZjJZY6E
         /3S2NGYhFC2L8U/YYzoE8OIg6dySOuPdyGzqobFuWZ2lJ+9pRGE5DqazhkjexMhclqvO
         I05jXWTR8i4psFOVWLCXkjXhNosXpJlpnsAefoRAHRy825l1gw237qNz/cJLGQWVIikM
         1RXTm9PRwXOtqaikcbHAsJlYKVdTkVO1zsKJtGzUEE0VygIQllzpwC3pWtiCQjj8T0lL
         vmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578953; x=1798183753;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
        b=TbISys6byWkmgEdlKMgrfDuBK+qv3jYTRKNZlcksTFnf6L216pW59bWe6h5DnpFKaN
         Ze+CDfla++jD1W9AdPuQBzfXNXKPar2c9jECoKDq2TaEqXuhnZ1xi4rySG50dD+27rKJ
         avs5vCC0IqcgtYAfabyeyQs3BdzO4dc5BVmWxBop0UKoYtpkjCPOrtqDGft+dbNQT0lr
         rP2lXnORlL8LtFTaoYs5nellgEQSxYYTNXdO9OdPlb7AC42p1gnf9+25sHDo14wgZeDe
         UlIIiKrzzyI9S0nqYaiaOPYIVTCGNWUgLdCPwcl+9FKehuNCGt3azrdqbEv0Ah2MeWVB
         864A==
X-Forwarded-Encrypted: i=1; AL+hErHy1a66V9jQWgAxfpDwrXLglqUAulyX61TlO0zwm6jO//7EmxZsQwN8rFKshKa/ObKUMMy42JF8j2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZLF8ls8c3LHKlrHfCgHNaR6OSm/AjN3V3ChbLdVIUIB/JKPBM
	HNxykG+jhzy6jjx5R8rgxjn902DqCDIhlICCBCamwZXnBTn2x4R1nqMtv9XVahIOLSHro7WtPIw
	kBI3izUBWLu0CBOSUXay1gg==
X-Received: from pfbmy26-n2.prod.google.com ([2002:a05:6a00:6d5a:20b0:8e1:650:7daf])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:929e:b0:8ef:2a3a:cfaf with SMTP id d2e1a72fcca58-8f22c5d3bb0mr1060595b3a.44.1797578953152;
 Thu, 17 Dec 2026 23:29:13 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:35 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-9-cchihchien@google.com>
Subject: [PATCH 8/9] PCI: Protect Device Control 2 Register with RMW locking
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PCI_EXP_DEVCTL2 holds independent controls on a Root Port, including
PCI_EXP_DEVCTL2_LTR_EN and PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN, that can be
updated concurrently via read-modify-write accessors.  For example,
clearing PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN on a Root Port during hot-remove
below a Switch Downstream Port can race with pci_bridge_reconfigure_ltr()
setting PCI_EXP_DEVCTL2_LTR_EN on the same Root Port during a sibling
function reset (which does not hold pci_rescan_remove_lock).

Add PCI_EXP_DEVCTL2 to the locked cases in
pcie_capability_clear_and_set_word() so RMW updates to Device Control 2
are serialized under dev->pcie_cap_lock, matching commit 04af8a399fa4
("PCI: Protect Link Control 2 Register with RMW locking").

Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 Documentation/PCI/pciebus-howto.rst | 1 +
 include/linux/pci.h                 | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/PCI/pciebus-howto.rst b/Documentation/PCI/pciebus-howto.rst
index 9cc133ccdeec..a25fae05623f 100644
--- a/Documentation/PCI/pciebus-howto.rst
+++ b/Documentation/PCI/pciebus-howto.rst
@@ -219,6 +219,7 @@ RMW Capability accessors (pcie_capability_clear_and_set_word(),
 pcie_capability_set_word(), and pcie_capability_clear_word()) protect
 a selected set of PCI Express Capability Registers:
 
+* Device Control 2 Register
 * Link Control Register
 * Root Control Register
 * Link Control 2 Register
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 8b0c6d0d7efc..353221062493 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1413,6 +1413,7 @@ static inline int pcie_capability_clear_and_set_word(struct pci_dev *dev,
 						     u16 clear, u16 set)
 {
 	switch (pos) {
+	case PCI_EXP_DEVCTL2:
 	case PCI_EXP_LNKCTL:
 	case PCI_EXP_LNKCTL2:
 	case PCI_EXP_RTCTL:
-- 
2.98.0.rc1.299.g237ac43ce3-goog

