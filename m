Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016301;
	b=Uy+qsQUWmyVcYuQ8m3l5NOi9bEEck+oiKtErd0RVgpGls3LRlDz+m8iz6dYgxBeho3M3
	 jx83G3J0rw6TaT/7DJObZ7HwM/aZ9sguPLeyh4PPFZk/7hAoid1mW0ZIuU90Qp6vastF5
	 wFlAPHHgJLoGLI+FVlPIQsfwQAa3T6iLKjWvzoLBiCS9rudOmrlDmyKQ2dDPTKJD8o8K7
	 MwoxozUBa5HOkU1AofAA398beZekQB+CWC5ENVe9fwwYVFs4ne7HV/5FPfnj9QHgYUe8y
	 YEQhHx/trkzv00LV4MT9bKoSIvRZTDXRkgrvIHLQgZEAoWo8NybfLw+aWUaaB29SWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016301;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7pBLsvmBD8o0izWrQTmYkFxkwUYlJGByLWXIVZ3MBu0=;
	b=QRSFEC2zNy4kXEjT67Do0RQOHYXJeAoqwDNpM1Dt+6hUSggAZMCAe3qP0aFtWNAj2Crq
	 nht231GBwcBozWuXBZmk+TfrSIkraic/1i5wW4PKIUCsndK23hViBlqMysuBuB5OzCeJV
	 E/pyXl5DH8gdBU8Y/BvrgwVZUkoSQgexGfkdwY7mkKteYUXYk0HAKSINwhdenyNfcB4Pd
	 7QGvU7r6BFPyPfg1FxOBSUhwOEy8/qn2R590mZK9nVRPiKT95Y+0G/NxxjbvgSTZb4XB3
	 mN6JlwF9i9FogLdHGTsmW/GlW6mRwlRMC4aI8Bz+LmM55afi5ZNQgLc33XTB1+CdlqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=K7vEfOlz;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F08606A325;
	Mon, 30 Nov 2026 05:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F08606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=K7vEfOlz
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 2B41C411A9;
	Mon, 30 Nov 2026 16:24:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016290;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7pBLsvmBD8o0izWrQTmYkFxkwUYlJGByLWXIVZ3MBu0=;
	b=K7vEfOlzy2MAjbBrw6tGDKwDj7fbVHDaJ53YA54ZglijTB/ne2jNMjQpRcmm5bmKKJQN0x
	7Vu8UHGiIZFoflQEaQJPDCKMuZQ1xn2iK5Sxc6F18Zgwj4//1yQYRRDU5sjqjUEmac21Aw
	pPsrZlb90vFPTsYEVeEpEpmZ014o8NeTZBD/vIQuuf2lab7XPpZ3TLrn1bK73mw0krvV7B
	ql1ZYUIPvC4iY3jxuFuGmsIsCRnLNdpsbmRq4JSiajq3k5yJGzvAtrpXz3092VK9iaQQrf
	2AtcoBiup89oX71Q5IYYkYUgvW9tBlRXI4Hi3/hE7L9pU55k15arej8CIhd8Hg==
X-GPT-Reason: legitimate; the email is a technical software patch
	for the Linux kernel, which aligns with the expected content for
	a technical/personal mailbox; the sender's domain (d-silva.org)
	matches the "From" header; the URLs provided (lore.kernel.org)
	are legitimate technical infrastructure domains; there are no signs
	of urgency, phishing, or unsolicited marketing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 0/9] Add Allwinner A733 (sun60i) PCIe and Combo PHY support
Date: Mon, 30 Nov 2026 16:24:41 +1100
Message-ID: <20261130052450.177136-1-alastair@d-silva.org>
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

Add Devicetree bindings, drivers, SoC nodes, and board enablement for
the Allwinner A733 (sun60i) Cadence Combo PHY 1 and DesignWare PCIe
Root Complex controller.

Tested on Orange Pi 4 Pro with a Micron NVMe SSD (1344:5410) on cold
boot and warm boot (after U-Boot pci enum):
- PCIe Gen3 x1 (8.0 GT/s) link up
- 9 MSI-X queues and Root Port PME/AER on legacy INTx
- Uncached direct read (476 MB/s) and write with SHA-256 verification
- Root filesystem booted from /dev/nvme0n1p1

Radxa Cubie A7A, A7S, and A7Z board nodes match their published
schematics and compile cleanly; they are not yet hardware-tested.

Patches 5-9 depend on:
- "[PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support"
  https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
- "[PATCH v2 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support"
  https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org
- "[PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller"
  https://lore.kernel.org/r/20261130005242.3366676-1-alastair@d-silva.org

Changes since v1:
- Rebase onto linux-next (next-20261127) and update renamed DesignWare
  PCIe DBI register macros.
- Drop unused phy.h include from allwinner,sun60i-a733-combophy.yaml.
- Depend on standalone PCK-600 power domain controller patch.
- Enable PCIe on Orange Pi 4 Pro, Radxa Cubie A7A, A7S, and A7Z.
- Drop deprecated Assisted-by tags.
- Add base-commit and prerequisite-patch-id metadata.

Alastair D'Silva (9):
  dt-bindings: phy: allwinner,sun60i-a733-combophy: Add binding
  phy: allwinner: Add Allwinner A733 Cadence Combo PHY driver
  dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add binding
  PCI: sunxi: Add Allwinner A733 DesignWare PCIe host controller driver
  arm64: dts: allwinner: sun60i-a733: Add PCIe and Combo PHY nodes
  arm64: dts: allwinner: orangepi-4-pro: Enable PCIe
  arm64: dts: allwinner: cubie-a7a: Enable PCIe
  arm64: dts: allwinner: cubie-a7s: Enable PCIe
  arm64: dts: allwinner: cubie-a7z: Enable PCIe

 .../devicetree/bindings/mfd/syscon.yaml       |   1 +
 .../pci/allwinner,sun60i-a733-pcie.yaml       | 187 +++++++
 .../phy/allwinner,sun60i-a733-combophy.yaml   |  84 +++
 MAINTAINERS                                   |  16 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |  21 +
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   |  21 +
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |  21 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  |  26 +
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi |  76 +++
 drivers/pci/controller/dwc/Kconfig            |  15 +
 drivers/pci/controller/dwc/Makefile           |   1 +
 drivers/pci/controller/dwc/pcie-sunxi.c       | 505 ++++++++++++++++++
 drivers/phy/allwinner/Kconfig                 |  13 +
 drivers/phy/allwinner/Makefile                |   1 +
 drivers/phy/allwinner/phy-sun60i-combophy.c   | 372 +++++++++++++
 15 files changed, 1360 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml
 create mode 100644 Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
 create mode 100644 drivers/pci/controller/dwc/pcie-sunxi.c
 create mode 100644 drivers/phy/allwinner/phy-sun60i-combophy.c


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
prerequisite-patch-id: cdfb39a40db2a16f92458a1b49ad6192e8aa69d6
prerequisite-patch-id: a3e883da50bf03e8f522444def66fec7f996ffbe
prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
prerequisite-patch-id: b5871e4b44b9b1eb7304601cf984a646bbdbbb86
prerequisite-patch-id: c598480f753e36b7f6230129b864c559b9f185d5
prerequisite-patch-id: f86b468a896a40f132adfcba885700327dff1bc5
prerequisite-patch-id: a733e6bbf6de77dd9f260e65912894fd4d97aa78
prerequisite-patch-id: 090c5ff78d4e2150804aa8d294581cd338b1e971
prerequisite-patch-id: af0aebcae7c38d58354925119c412178b5821b5e
prerequisite-patch-id: beb8a098ba14724e316ff243bdf8e00e729243c1
prerequisite-patch-id: 63342c5ec38e8eb9e55c8c74d3c5a81a630d5f69
prerequisite-patch-id: 1dc8d70f80674c98b2b15d09556dd27f643b20da
prerequisite-patch-id: 4555860586ef50f27bf787a23f6ba693e9c3b0d6
prerequisite-patch-id: 0279f281cd59cf54bceee39b0fa4d0b6a7b87c48
prerequisite-patch-id: 14424bd8324b6cae2b8c4d6840df0db626d1385f
prerequisite-patch-id: 7b42728bc8271e5dfd57fffec47a7f5745eff357
prerequisite-patch-id: 74f5c7d066477024a374a789b3180e841398fb07
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: b27be6461a0725baf9c6accc3815859e4e485f17
prerequisite-patch-id: b302709123a938272f5ddc8f88e269c0ef3e7cf3
-- 
2.53.0

