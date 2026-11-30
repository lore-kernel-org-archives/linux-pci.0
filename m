Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016342;
	b=1DA6Drtql8iS8adkKOfks8SuKnC1UpubPCg7LTzQQGzx09t/8wGGHPgCm1oTp08bClXO
	 2q7cNeCWIt5WLwXKoWMrQUNwPPR01tvUDCe5JRB1+iGHWkCWAQEWLqFCaVmKAKuPm21e+
	 c9isE57drip3AzetDtoIDeyAClotM+UHod5bW1TZZ0WmLm55q25LLsCGiAi55L/ux5hEL
	 PHxOd54n2VmjUg0/qn05meuWiH5ppFEe/epocMf+R8cELDL+izKHndKanTXcCaStn7Fph
	 S/ml5n1zcR5Tnf1u5XSD2G7oOlr9oXRHjSsfUxBol9db5azTzhzwQMAsMBGgndupQ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016342;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ldfTCRdn7HkmEtZH2qMVjkSn4LIDJoux66ZmM/3G+ak=;
	b=xV/9U6QADj81/ONMmeQKZN5eIXaU1ckOYFVz/iRWxIg4ldet5b8QlhFyYkwpLv4FoUN6
	 TSjKzZvDTpn3ik0bzSOm24rRXqRQS6d5nxvt8s+pUSBUQ8ZCfzV5oqL0Pzzu8TxF2SuGv
	 J/Z4cM1556CDgx3+ffllJxl+jjhsG/9hEWXB9uVsOt5v4rDRZEtg/SY2mA8vpXq0upiQ6
	 FsZdZpauaNnoyPqqL+oLUdEDZq68N0fDQsdTyw/xhb/pDoBlvkieuW7S6eul7mbdljkmF
	 KbOtN81cN31EOwGPvzGtKbR1yrz/oK+br7QZBXllhp2tASQlBzFs9TTpQPbvHszIsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=NysApikK;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAC9606A32E;
	Mon, 30 Nov 2026 05:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAC9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=NysApikK
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E926B45861;
	Mon, 30 Nov 2026 16:25:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016333;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ldfTCRdn7HkmEtZH2qMVjkSn4LIDJoux66ZmM/3G+ak=;
	b=NysApikKg/1ofL9bXneRjszton7ohZU/3GT10asESM2oXuPlGP8mYmyGNh2pGZdZrfjJiv
	g8wJN1BBZD0ljhiL8dZys/VZpzeQH53p1rfbrvWakgPpI0AsdEGRLxSmahY9x/2WgGSF0d
	eMx3yjA/lj8DBKgGa5r1zJKhJpl/8mSQvQHhkBRP7ynDGdCxNc0SHZJeZj7IUWWgoTNty1
	wF0q1H1S0ZY6moa9txlZZT15QCBMrHVS19NB9URjDItrKx6iZMvVIkx676EKgQPoFMdugy
	uPjCBjGi0j8Qns9/ak9kgeVKsmHyOrmERDQTBVtNAYHygpot8Ccw8UveYkDr6g==
X-GPT-Reason: legitimate; the email is a technical patch submission
	that perfectly aligns with the recipient's mailbox purpose
	(alastair@d-silva.org), the sender domain (d-silva.org) matches
	the recipient's domain exactly, and the content is a specific, non-marketing
	technical update regarding hardware configuration (PCIe Root Complex
	and M.2 Key-M slot) with no signs of phishing, urgency, or external
	links.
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
Subject: [PATCH v2 6/9] arm64: dts: allwinner: orangepi-4-pro: Enable PCIe
Date: Mon, 30 Nov 2026 16:24:47 +1100
Message-ID: <20261130052450.177136-7-alastair@d-silva.org>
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

Enable the Cadence Combo PHY and PCIe Root Complex for the M.2 Key-M
slot on the Xunlong OrangePi 4 Pro.

Add the CLDO5 1.8V PHY supply and PL3-controlled 3.3V slot regulator,
with PERST# on PD22.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 68ad09bb5d3b..57cd8a1bf46d 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -21,6 +21,20 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	reg_vcc3v3_pcie: regulator-vcc3v3-pcie {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc3v3-pcie";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&r_pio 0 3 GPIO_ACTIVE_HIGH>; /* PL3 */
+		enable-active-high;
+	};
+};
+
+&combophy1 {
+	phy-supply = <&reg_cldo5>;
+	status = "okay";
 };
 
 &hosc {
@@ -35,6 +49,12 @@ &mmc0 {
 	status = "okay";
 };
 
+&pcie {
+	reset-gpios = <&pio 3 22 GPIO_ACTIVE_LOW>; /* PD22 */
+	vpcie3v3-supply = <&reg_vcc3v3_pcie>;
+	status = "okay";
+};
+
 &r_i2c0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&r_i2c0_pl_pins>;
@@ -50,6 +70,12 @@ axp318w: pmic@36 {
 		#interrupt-cells = <1>;
 
 		regulators {
+			reg_cldo5: cldo5 {
+				regulator-name = "vcc18-pcie-combo";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
 			reg_dcdc2: dcdc2 {
 				regulator-name = "vdd-cpu";
 				regulator-min-microvolt = <500000>;
-- 
2.53.0

