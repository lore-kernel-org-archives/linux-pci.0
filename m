Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946098;
	b=Tlbq3+el+8T3EFsuB4Y9/ThLH0y8y9nDGAxNo4NI0ckxhRl1ZwaveeFCKyR59uDT5NlM
	 /zVCWb7x1KiyhxomFWRoHBUY8hF2ajXUrEQpzt1p5kaJsTVRmrtlKWlO53jxiE+vEnS46
	 Pimka9sz9DIK9ray8hiiMTYxgqyAdFOhVncAgsqR1M3zhraN+QcgMjUGy29Tp1QGR+NUW
	 YSy/zprDoOqOjDG7r6P8SyddoiBB9wm1jQtDCXe3dxHX86zQW1MvN2/lOaF+m2EEOVGZU
	 6qsjQoitPHMixty5OziFBRbIq7aErE0SayhV8YOCcfbZ318Z7HI1DM83gyiB0neHvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOZI56aJ0LweIVRNO0SbCsYqYIYvO6MeX9mBTS1opas=;
	b=ZkBQ8/h/5I5jjBs5CHFJIW+M8VoD12SmqRALXhopKsm//yPYZU48BE13No4wyF9x5oYK
	 WWe61MWyb/ymO595Z/C8LFylhEXFA6bDUYwp7EVyqUhgMCc6rzvwIL0l+7glRel0oQpX2
	 DMMMMXPmA6HxedxEXEBhHoRFEeQ+BJOHwVO97Pk6g50k4P41qxQbQO5odCfOK00pTd8P9
	 z1e/NxAA4lO9ZPjNHYjszrEIq3Cpz9D3Oub8UmApO0rxYaIC0hNV0gh12vvmE55TheFSn
	 uf1/x3U571hFdWIg8CGffOTg4Cz3F4xsMjU20hRxYoQ1h803NtDnlZ1wDvl7eVljYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKVX3dKC;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA328606A697
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 23:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA328606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKVX3dKC
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so602785eec.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 15:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946097; x=1797550897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOZI56aJ0LweIVRNO0SbCsYqYIYvO6MeX9mBTS1opas=;
        b=mKVX3dKCvAl+xaUaw9OgFRF+f0XwL8ZUxS7P5H2JdDjObdWu5sYUPj1DIgjONOjIYf
         2tNvERiyYXybdtQOvfKKsxaiXX7g3HuRu/P+k1Qw4NbFZeXZD+CmChZpN8BBUAELbyDL
         SLRTFN3Hz0y8XiyUfXN8EUDc/FM02/stXfEIZSI42FQKsUS2pgcUbC1f5/Q15u+U4Wch
         Ca+K6gIacwTY0qdN7gEhjPjKAUuNhy+l9i64Wg5RehIbMwyL9DSbYwCdxOemRwoLkJki
         NueARGfq3tnfL4dmp9pFJYlu4glQNF7Q5xTr62j+telk/HlKoljTw09JxMZTzOSdmib/
         fN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946097; x=1797550897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOZI56aJ0LweIVRNO0SbCsYqYIYvO6MeX9mBTS1opas=;
        b=GnXVVJfECl8HdQoMdxxaoqwtkrcrujI9aNO1SRlpqOXt6KaeaSgNcnpnFumwWnQT2A
         aUswnar0K4szlGl6cdQ8ZsLH2++Q2bGKoNniFf1/2F+bbCYQ89YGB3uFVcEQ8Rmkq6Hg
         yGJ2WWi+SyR+YGgfVpWC+NBlXk7W9idFxU2h497Eafhw1HQLKXSmPTYXrNvJdixmWMxM
         zwtMZzzRsqMvpeHe2KhcCBYpVGyReMEBsDxBC74ngdeCNyMSpGTEq9nO/k9l81sZsTqs
         vEyfKe+yU36JoCrAH2EpcGDDc3VmWV+x/mBp/9INEiovVjs+XXNWMofeg9868kENzD3k
         qEXQ==
X-Forwarded-Encrypted: i=1; AL+hErE7ITB+nmtB+s0eWdJLX74q1hD3gX24CJmbEZ3+MoKOjF98MoQ21YtUDqFQNPhF0BT+/thSzxKzkWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlttdatGi5w55ZZzZ8bnM3cg7fT0nhsjsIURFBKR2mhWJXftz0
	OxJG1tngDF23NrBSYaaKfNljENIBIwVm3Y8WkWCVpaKRh2f60kbu2iv7
X-Gm-Gg: AZFdTZeyFjaOsrheb6wXkwrfxHydmhpWGjCCOnSRtNb7yDuw3N3cIaYHM+boqfUWGeB
	0qgkhyYcitVnx3RMGigi+uM7+w3U23n2pm3r3EvrbSixC4WZAXRBCMC2NgUBBTK2xoTGfZiwD8Z
	Wkpvx8bUUeDbxmkeJK9t/hfvN+4VS6T7zdx7lgBke6cU7e/9S4UR+rw6IKZ2DUVtMWwjkAij1/R
	pyW3Egw1j2zp+eOMHgx7QFGjgmYj74/WrnbIwDD/4/lFrw/cN1J4+QyPmjd0fKo2aDS46UmMVJc
	z07Be0KFUBoRDbosXnk8tbSLs14d9vCWrph69BWp1I0O1YJ/2qNkG0FlqYlWkFDWldqr6MJYdJo
	WXsKUge/vrOOxKq7nW65ffr6WFzyFLsHooJ563Cs4/Ez3KBrFp85oIlAN7bS6BTkL+Pnixh60iy
	RXhKT1oBU/Ww4GeI3UlZ/yl8y5XeYjYCnpOiopaWcvhqpgzgcnSDjK3vGa0VAbwZsS7mh0SSsG4
	hRCD15FEc/cA+/F3SXiBqc6KRBaKcwtg3Ad6fBC6vsX23rEHrjWbwtQrNJDdgo0/kV7y25IE/Ws
	wxwisnLsBb5/a08Flmz8ifC7zx/3yg8FkQwOgFD5o6d7pp5SDm6seCl2SuAElNfMz0bhCa/8aGz
	BtPjrpVPHj1fDnqx7C8tSZgm2hlELVRhgPVNwpwc4iWZECsvc6IDCgFro9Bx+uoJY9lBWjkT1VW
	5AwHk12nNJTMeb78dLs5fy88+N9l1Uj0+NnIUteA==
X-Received: by 2002:a05:7300:e619:b0:387:48ee:d9e with SMTP id 5a478bee46e88-389e35bb1b0mr761989eec.6.1796946096842;
        Thu, 10 Dec 2026 15:41:36 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 0/3] PCI: mvebu: Reset Root Ports with PERST#
Date: Thu, 10 Dec 2026 15:41:19 -0800
Message-ID: <20261210234128.373447-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Some devices don't reset fully on the in-band hot reset that a bus reset
of a Root Port triggers: the Marvell 88W8864 and 88W8964 Wi-Fi chips
only return to their boot ROM on PERST# or power-on, so once their
firmware has run the driver can't be bound to them again until the board
is rebooted. Patch 3 implements reset_root_port() in pci-mvebu to pulse
PERST# on ports that have a reset GPIO, and keeps the hot reset on the
others.

Patch 1 fixes the core side: pcibios_reset_secondary_bus() restores the
Root Port's config space after reset_root_port() without saving it
first, so it restores the state saved at enumeration, with memory
decoding and bus mastering off. Patch 2 exports
pci_reset_secondary_bus() for pci-mvebu's fallback, as the driver can be
a module.

Tested on a Linksys WRT3200ACM (two 88W8964 radios): unbinding and
binding mwlwifi again reloads the firmware of either radio. That test
was on v1; the changes since are compile-tested only (arm,
mvebu_v7_defconfig with PCI_MVEBU=m, W=1).

Changes in v3:
- Patch 1: drop PCI_ROOT_PORT_RESET_FAILED and always save the Root
  Port's state before reset_root_port(). The flag only protected this
  path (PM suspend saves the state regardless), stayed set when the port
  recovered without another reset, and then made a later reset restore
  stale state, e.g. with AER interrupts disabled after aer_root_reset()
  (review).
- Patch 3: return 0 when the link doesn't come up after PERST#, like
  qcom and rockchip do, so that the Root Port's config space is still
  restored (an empty slot has no link either); the device's readiness is
  checked by pci_bridge_wait_for_secondary_bus(). Downgrade the message
  to dev_dbg() (review).
- v2: https://lore.kernel.org/linux-pci/20261206094043.971494-1-rosenp@gmail.com/

Changes in v2:
- Patch 1: don't save the Root Port's state again after a failed
  reset_root_port(), so a retry restores the state from before the
  failure instead of reset defaults, and doesn't read the config space
  of a controller left with its clocks off (review).
- New patch 2: export pci_reset_secondary_bus(), which pci-mvebu calls
  and which broke the PCI_MVEBU=m build (review).
- Patch 3: explain the state save/restore in the commit message.
- v1 of patch 1: https://lore.kernel.org/linux-pci/20261204060150.1239223-1-rosenp@gmail.com/
- v1 of patch 3: https://lore.kernel.org/linux-pci/20261204060752.1243189-1-rosenp@gmail.com/

Rosen Penev (3):
  PCI: Save Root Port state before resetting it with reset_root_port()
  PCI: Export pci_reset_secondary_bus()
  PCI: mvebu: Reset Root Ports with PERST#

 drivers/pci/controller/pci-mvebu.c | 59 +++++++++++++++++++++++++++---
 drivers/pci/pci.c                  |  7 ++++
 2 files changed, 60 insertions(+), 6 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.1

