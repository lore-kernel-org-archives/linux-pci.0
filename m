Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157587;
	b=AJ8R8qsoZCMNQ5DZpsM+pmrAvDciFNcO879TPmGrZ05a1DOlXnuEzV6qUZ4CZOVSq9h9
	 EiucVEupRcYSZeL2l4vcSs//KFstT5rHEw3PYK38F33Dtx7kRJTVGT97+CqV5iRQpTK+O
	 aAkcMT1rdBBtZ4pVXsaOSqsau015kOwLM6n9tjiHovT/U7QtQHID2lCUN8jO3Qco0+Upp
	 1dTJEM8s45UyOaqAJ+F+bvzdBDXGFzV4aqCCn5VucX97gYtgjvQ0R2Gi3d8BRMX4272su
	 cS+i9Ps30yPuaonbp/slOgU35yl6UW1dW+1dfUyN/6/i1KPnqnoJH9izLEKHrQ8iRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
	b=i9tPfJe9EoKDjb3yKpdLTgQIqEuuys2pmE+LF32U40iX9rwfW/ei8Jp2GmyRcMusOC55
	 RPq9jcuhE5gje5ADLlAhLOippveAIbbJaaBtFvyoMC45l4JTYuF0L3SN/SX8iCVDSbqfU
	 w1i/p2ZVi6fH+1I9XxJjAbnRTK/wF5Ky2pymYk5yxShbnp3lhg9z5TaELz/PcL+D/yZQk
	 yC7vKUcDeuBizuGbFk/IW8tTlKGPIkRB4OnAyDPTjKl0LpLcuNQLpz6LynyZP3R0mLICf
	 ex67a7Rtuf013+JF+jxTffHh6DsUex4HXMRV5BcAHiqzjvttCgjh0eSnzWjfFt5fzeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JEPsSrui;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14B8606A329
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 10:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JEPsSrui
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so337060166b.0
        for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 02:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157585; x=1797762385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
        b=JEPsSruix6k+can8pPgQCFb/22t8u05nLXluWj0XI2/pfgQmA0GNznTt6O+ZxsmMKs
         pKCcplsykxc8h6WiSKKpsAmefFiKu19acphUsrrUfO9xHq8dMN1+J2TMvf0I/QZ4aQGD
         2QLWmUXQ/6xrCgzBVH2/779Qehubu3wD5z6nFNmvbV88dCO8770WlwmctQNlKT3iD6rQ
         r8WKyHaPGjDugQETPeN91HSzPeOx2VAe4S6XdaX+NIg7rcUTz/Ip0vLxHqDmZbwpOsvU
         evm+dYna2xoWZ/IYFeRmowwg+FeM/l7ttrKrnFsJn03GRP5uHgd9ucCaSMU7B1V4kew2
         wIJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157585; x=1797762385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
        b=FrB7uiVzKPujLwPKKtxb5Cyq2/Qe9XwekiNIX/dxO0hOCHBJOKIA8Jc17bsVtgPrky
         5N4kLSgWvTHv/1TzMbOl1gMYv0hgu8e5ZajnB9IO655xCFiy5lmTlO87+/ZmRPEAP5B2
         iWlDS3iqdGL8JXe6VzTem7/PDW6SGC7NWG+YyDCVEWDyorgzy1OSOB1k/ALLA8Rh7UGR
         us9jl3h+II38Y8L9Nq8E/TTmdMkd6RsgRufF+RNAsrp/Rta/31nInpoHhKpOx8Di8Izh
         MoYiKVziBDb17gr65g/7jVNflGPHj62HhPbtm4C7/kEwL2B+OgPlvcEMA9t/fU4yNSi/
         iVEA==
X-Forwarded-Encrypted: i=1; AL+hErE3EP3yqumIzRq7l2DcUeyCm3XronyqPHhgg92JOZfo2lASOfa4UWh+gZX7rncOFrHspC1q62k72ts=@vger.kernel.org
X-Gm-Message-State: AB4q+uEABH13OMyvWK+RYNdKDCvpVvv8vXAMiFz1y6k2wJ9svgTYrAfY
	U2MwKXymyx6rtwGddaf3ZpEG+ljZAdT3YX0jLHqWdTpfdFHg3zKvM1/lnibFDeT7sA4=
X-Gm-Gg: AZFdTZf96uKv7JTtdqjbQwr5xjz33M65Niql30b2OJrRdJEVPqyR6dpGYdBBYQIuYEs
	SHgic0EozWr+2xS1JcQFfxdQm3M4Rz5dhGXpgFg/ceK6ah6oiSi8dmmuc4vLq4lL3ZQr11comPl
	IRBWFAwWI4AKIi0M8TszMRnUU8ebsN85lDlOQEkEe7NpL+8Te21wJSk0KnLvKGXYOzq6CDg3wGF
	a23Fv6va9Y7T46ZzAC1FeobWs8FmlJVy1EIreYsPPiSug5MMH1XOR3vDnsGBxVpqBzVxNkjWkhZ
	mhbN+xacZMr7FqmXZU2ux2HB9pIcNfbSGXAbeGkZKyKocjAFfq3clESwLFbH+W/tjt2zn/4DAm6
	CVl9/uh7NUFJHeD2E+8Ci80dHopuidh9+N+0TQT1RIb/2iVE3yZ3iSUgeBuFfFjdmsLJiwrjgpq
	nJoWi3nxvymhtvTFnyGFc3o6+O2X8+YiY7L5M0oXsw7l8j8YzplgKz4lRl2NYw/lAHbp5n/zato
	uHGBlTF01+bbdvSi0RfbsPuMOJD8k/Ue8/D3G5oDj2/ihKlAFYKZ4lPyw6tONA28doQVVyt1Wcg
	D5icDA5bg0wtpNmaeK4pmA0v
X-Received: by 2002:a17:907:3d90:b0:c55:8df1:402d with SMTP id a640c23a62f3a-c55edd661a2mr238508966b.35.1797157585124;
        Sun, 13 Dec 2026 02:26:25 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm51981866b.83.2026.12.13.02.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:23 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	vkoul@kernel.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	linux-pci@vger.kernel.org
Subject: [RFC PATCH] arm64: dts: qcom: sc8180x: Use the x1 PHY layout for PCIe0
Date: Sun, 13 Dec 2026 13:26:20 +0300
Message-ID: <20261213102620.872440-1-admin@mswin.me>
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

The SC8180X QMP PCIe configuration selects the two-lane layout with
PCS at offset 0xa00. On the Huawei MateBook E Go LTE (gaokun2),
PCIe0 PHY initialization times out with this configuration.

The downstream SA8195P description places the status and power-down
registers at 0x814 and 0x840 for the PHY at 0x1c06000, but at 0xa14
and 0xa40 for PCIe1. The first pair matches the v4 x1 layout used by
qcom,sm8150-qmp-gen3x1-pcie-phy.

Select that layout for PCIe0 and describe one lane on the controller.
Together these changes removed the PHY timeout. With the power
sequencing module available, the QCA6390 trained at Gen2 x1 and
ath11k could scan. Leave the other three PCIe instances unchanged.

The initial comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d without the board overrides for lane count or PHY
compatible. The PCIe0 controller and PHY nodes matched the patched
Qualcomm tree byte for byte. The live DT showed one lane and the
SM8150 x1 compatible. The controller reported a Gen2 x1 link, sysfs
showed 5.0 GT/s at width x1, and a fresh Wi-Fi scan with ath11k
returned nine results.

An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

Fixes: d20b6c84f56a ("arm64: dts: qcom: sc8180x: Add PCIe instances")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sa8195p-pcie.dtsi#L175-L183
Signed-off-by: Roman Linev <admin@mswin.me>
---
Commit 1db6b0a4246c ("phy: qcom-qmp-pcie: sc8180x PCIe PHY has 2 lanes")
says all four PHYs have two lanes. The negotiated width alone does not
establish the PHY layout. Do the PCIe0-specific register offsets and
observed behavior warrant reusing the SM8150 x1 compatible, or does
this instance need its own binding and tuning? No Gen3 rate was tested.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -1727,7 +1727,7 @@
 			device_type = "pci";
 			linux,pci-domain = <0>;
 			bus-range = <0x00 0xff>;
-			num-lanes = <2>;
+			num-lanes = <1>;
 
 			#address-cells = <3>;
 			#size-cells = <2>;
@@ -1806,7 +1806,7 @@
 		};
 
 		pcie0_phy: phy@1c06000 {
-			compatible = "qcom,sc8180x-qmp-pcie-phy";
+			compatible = "qcom,sm8150-qmp-gen3x1-pcie-phy";
 			reg = <0 0x01c06000 0 0x1000>;
 			clocks = <&gcc GCC_PCIE_PHY_AUX_CLK>,
 				 <&gcc GCC_PCIE_0_CFG_AHB_CLK>,

base-commit: 90a44fb36062b767370792952417b1bf5ba729dd
