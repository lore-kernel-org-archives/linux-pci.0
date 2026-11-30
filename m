Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016355;
	b=TLm671UPIF3zPkzaFDe2kATeaJhbv9jPfbM9GX3TBB6GL+DCNrQoGBPhUP5DJbvlcPud
	 ecfALU2Kbl2dCCSFovq6brb1kUqJqqc6ASdbxwYKXroIqvknLydgxvxHHtmgls21WKpHc
	 nfkEABuoWXDEV70AzwUP2J2NWZRGbJvLv/m3vcPb9zPUWWOcyP545IWNBNwC5avMhysgG
	 Cle1aq0X/x+9VcBD+SlVs7vytTF+yPrO5azX+FKFxrMjw/XNIy2VBMklj4OmBSspg/6gr
	 +jP/Uulj7vQMhXlG/1eCFHeaDr3drVNz2cXoBWZ4bD/0L6aoWRvttiq0bYlJOIb7uCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016355;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/sgs6O5uG6bur0lkBS8Bwi7NhjhmhznhD3ccfBsmf24=;
	b=EkULpxP8WJ72sulakJ34HGnlzrBvVhk1y3dFTeRedhGSBu7sDEivt/CUDmPbBs0JWktV
	 8KH/uTsao3IbXr0x1aaGGaSQ03ZEiELUphkTLw0ge3K+Mig3zAVm56vgo71IMav2p2j/S
	 xhtX9zsCYU0tAkH3LOt3SnSPtWAyrFSek3V61KOvNhK4z53EmN3ACfAJW2eCSwKUagCuh
	 N4ciaOLIqCL6OR3zqNi4yLwt3oonRAVxfHX7gYtgnLlzxvfFkISDqlrGh1BbML1+9in0W
	 epOu48zYYGW+Jbsa+zYAGo/0vRDVhkFyIhfo7GoCLmSBG/0Ef3dX9LXvfJnLX95aL2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="XqrJwoN/";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA59606A32C;
	Mon, 30 Nov 2026 05:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA59606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=XqrJwoN/
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 92E9C45857;
	Mon, 30 Nov 2026 16:25:46 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016346;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/sgs6O5uG6bur0lkBS8Bwi7NhjhmhznhD3ccfBsmf24=;
	b=XqrJwoN/YvyRPq1faJi14ScjzUHh4h1Hj3dcH17JpQOOlfleLd2t6UExtMe41bltlFDv7s
	SM11ScMjCM0v8QDw0Hj9JzpruKOOQpD4A0QYHesRn0nTuNl3CNt0FSrZQDy9V39EgDIhMA
	V8Sw4e2nYnf9v/c4zv9x0FNxHpSl9aiQUEXK4u4GqRJnO9hzSNU0TQLVwZHcB0GuTMOJkJ
	Fpy308NvJqy4EMoxK0Zb9zCsmVRoBJdj8aolc9ZyGYgEjiZ7MMx9yXOEDDnVKUdvyZWL6O
	1BKftu5CR1OGpCeMs4xIPxkAgTRjh62I/NbMBBInrsvn8SvJapW2pRKa8ZKJjw==
X-GPT-Reason: legitimate personal/technical correspondence. The
	content is a technical patch description related to hardware/software
	development (Linux kernel/Device Tree), which aligns perfectly
	with the sender's identity (alastair@d-silva.org) and the mailbox
	purpose. There are no signs of marketing, phishing, urgency, or malicious
	links; the email uses a standard technical "Signed-off-by" signature
	and describes specific hardware components (Cadence Combo PHY,
	Radxa Cubie A7S) consistent with professional engineering communication.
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
Subject: [PATCH v2 8/9] arm64: dts: allwinner: cubie-a7s: Enable PCIe
Date: Mon, 30 Nov 2026 16:24:49 +1100
Message-ID: <20261130052450.177136-9-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052450.177136-1-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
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

Enable the Cadence Combo PHY and PCIe Root Complex for the 16-pin FPC
PCIe connector on the Radxa Cubie A7S.

Use CLDO5 for the 1.8V PHY supply, PD20 for PCIe power enable, and PD22
for PERST# per the v1.10 schematic.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
index 98a878a2d739..de69fcc2709a 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -59,6 +59,16 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0_sys>;
 	};
 
+	reg_vcc3v3_pcie: regulator-vcc3v3-pcie {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc3v3-pcie";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&pio 3 20 GPIO_ACTIVE_HIGH>; /* PD20 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v0_sys>;
+	};
+
 	reg_vcc5v0_sys: regulator-vcc5v0-sys {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc5v0-sys";
@@ -68,6 +78,11 @@ reg_vcc5v0_sys: regulator-vcc5v0-sys {
 	};
 };
 
+&combophy1 {
+	phy-supply = <&reg_cldo5>;
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
@@ -129,6 +144,12 @@ &mmc0 {
 	status = "okay";
 };
 
+&pcie {
+	reset-gpios = <&pio 3 22 GPIO_ACTIVE_LOW>; /* PD22 */
+	vpcie3v3-supply = <&reg_vcc3v3_pcie>;
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
 	vcc-pc-supply = <&reg_cldo5>;
-- 
2.53.0

