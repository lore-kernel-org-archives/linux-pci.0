Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016348;
	b=clwPyEFTDasM0Ag1ic6b07rwE6E10ueAA3VnE8kHHqADVOBpS4ksn1VCKeQ53kONGX+6
	 nXinUk/Vdh/6S/dUSkQ5a59GHRcZSbdDldMYoWvrXjIWq/0uEbzS1T6GAcNmuteWt82RF
	 MHMPbUpkn5wdQW21M4g9Bpp4vVohiaIr9YGsBNBSFJlb00EenzuJ5g1MLP+CShzw8KhaR
	 8HlaD0AOSvqbyTHrBrAz1+UJWrJSloZYky+Fgrq6whxwHBmQuHLxIBP/Xw8n7kqHUCAxK
	 prA+MCvPom/1qOrvKAt7ZNdd4QK3kmfNlMMP2OywPICpTtn9poPLKCjnUP/qRbqB5nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016348;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8PwHUWmfyR3ca79Y4I6zEUQxyhMT8knGCzp2WB+t+y4=;
	b=O8y9/phRNy2xsk4Ie0phSHD2h58o7idM0kiHG2GulRze+eFKu1C6rtzYC3bUKTLDHVrk
	 XgsNSNb2xH/5alfUBrFfjJfRdkWhR5I8H0oeyJLWYXU3J8fTBzB4+1WBksYnVvgF2VQNq
	 +eYvWcrd9/kYjZ/1lici+NgXPATfEKdPkeXTCdc5KQJ2meWIGemlLX0I/G9lTi3HN6mqb
	 ZgLeGQ9Om6TWo91WeX74XeBmDSgr9lUTJZp/gwfCiiE1JWGsL/WpEFlsSk8I02XEWSJlI
	 Md/dlzYh1FK5YFs3mnIMthaOitR5iXXFK8M/fwO18S9VUVyKS46iuCalgERx3b24YIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=beD8uL5m;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6435606A32F;
	Mon, 30 Nov 2026 05:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6435606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=beD8uL5m
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 35C4D4585E;
	Mon, 30 Nov 2026 16:25:40 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016340;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8PwHUWmfyR3ca79Y4I6zEUQxyhMT8knGCzp2WB+t+y4=;
	b=beD8uL5mU84lr3wrCc3x9i8TcEbL20rVw9FV9VnM656k6EWY+rHZ0HMCCZ45KAshkGs+bW
	7sauzCsP3iYTPZf1qj3gNeaTOu09vHmo/tZHvdT9PCoDwMWiXVB3+ZzLO/dcuQeP85oWET
	LELcOxUbnEltI1xnVJfVMEutU+sggU3pn5LJR2XEZYBg/P6S03TK3B9B1VznIcsO2LyusL
	OTQWsi/ezzg/lc4TCm6akPeE0dF/5osCFv4nb3I5NIkIMyAl3eJmXr6K1i1jfDgIIeaVtH
	radFbOfnwRK9R1+lxh9BA850wIs8+ahuBwnV+l36Po20meyncNJBF6bXmYBu2g==
X-GPT-Reason: legitimate; the email is a technical contribution
	(patch) that perfectly aligns with the personal mailbox of
	alastair@d-silva.org; the "From" domain (d-silva.org) matches
	the recipient domain, indicating a self-sent or internal organizational
	message; the content describes specific hardware engineering changes
	(Cadence Combo PHY, PCIe Root Complex) and lacks any marketing,
	phishing, or malicious indicators.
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
Subject: [PATCH v2 7/9] arm64: dts: allwinner: cubie-a7a: Enable PCIe
Date: Mon, 30 Nov 2026 16:24:48 +1100
Message-ID: <20261130052450.177136-8-alastair@d-silva.org>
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
PCIe connector on the Radxa Cubie A7A.

Use CLDO5 for the 1.8V PHY supply, PE11 for PCIe power enable, and PE13
for PERST# per the v1.10 schematic.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..a82f89c14fd1 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -69,6 +69,21 @@ reg_vcc5v: regulator-5v {
 		regulator-max-microvolt = <5000000>;
 		regulator-always-on;
 	};
+
+	reg_vcc3v3_pcie: regulator-vcc3v3-pcie {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc3v3-pcie";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&pio 4 11 GPIO_ACTIVE_HIGH>; /* PE11 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v>;
+	};
+};
+
+&combophy1 {
+	phy-supply = <&reg_cldo5>;
+	status = "okay";
 };
 
 &cpu0 {
@@ -132,6 +147,12 @@ &hosc {
 	clock-frequency = <26000000>;
 };
 
+&pcie {
+	reset-gpios = <&pio 4 13 GPIO_ACTIVE_LOW>; /* PE13 */
+	vpcie3v3-supply = <&reg_vcc3v3_pcie>;
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	// via VCC-IO
 	vcc-pc-supply = <&reg_cldo5>;
-- 
2.53.0

