Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957631;
	b=DOdActQEhmtUm6VzFHYqU9ppH7aVYHildJG+jF8hMAnzguJJL75voPn6b1vLKxsfqNda
	 FMB5RVYX0rHWYo62EqpG/pXAVDMjEqFjykycO9hKvD86jtIDGD55YOrBTVuvAWLTDTvcX
	 d04VsPHEHX1T5pDRO74C8DTp5LcZyjPQmWJPpTwUTeNY7EZSTZbv0y6jJ3x9f9yW6ktrO
	 /CpXU3bbca/81xIVzvVqzir0kan9HUlYMpHMT4yuPEL/5fF57+CSr1fACWK3L/PJWOsBp
	 oTTDK8ORKq5ZbhRRSMkRgLLfYTCAzpwnL8hiBM9LudPzfYb4R+vN+Yntfu5w1gPE+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957631;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=M5OiRfYMTR1uppfWDbwubNMGsgcWl9qT3k9Ovn3VfEs=;
	b=A0nD+KawFUNPzrht37HnFW9d5PKeodzbCTPt7byKRYkyxYABfL4BdLBgkkOsl8oQIA5r
	 fSwzNKqmop4NX5Vj+5nmJpJQZV0Ei5jOz3aAEzyfSa/P+ZyCVvMm+A/W+A6ITrpvj/uLZ
	 9fJ6UjZjr8KvnYgzYwp3xM8zYCqfkwH7wqggP50tutmig+hU7hQWfBGVnkabGmjtdAHpE
	 GLqi32Vxw8SKEnEKm2XIHwksu+fU0/yaqg+B7lZZbqe7wfYp9ogsscwKeezuBm4y1PSNL
	 tXoOPAuGder2KKe3tSfbrJFAUkoJTt+QuXeECClub0m3Kibq/d7S2xzcnhqzENGi/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=guns4hire.cc;
	spf=pass smtp.mailfrom=guns4hire.cc;
	dkim=pass header.d=guns4hire.cc header.i=@guns4hire.cc header.a=rsa-sha256 header.s=protonmail3 header.b=U6DKGI7k;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839EC606A31C;
	Sun, 29 Nov 2026 13:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839EC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=guns4hire.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=guns4hire.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=guns4hire.cc header.i=@guns4hire.cc header.a=rsa-sha256 header.s=protonmail3 header.b=U6DKGI7k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=guns4hire.cc;
	s=protonmail3; t=1795957626; x=1796216826;
	bh=M5OiRfYMTR1uppfWDbwubNMGsgcWl9qT3k9Ovn3VfEs=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=U6DKGI7kOMcJwSJSFRuHAJvSp3nzs/7ZYGdlIz8bSLOv1lQMIAA8mZAn3th76nn3a
	 JxNo47cFy8lNNZnqp+Pm9OhL8EAek4Y2iVQRt6A/M2MqZdgg6VFesE6xIYum1ktZo1
	 4C8nmxKZbhI7CxhNpmxk8N+B7hsdqbyHmO4caq1BY8/NtyTBgb3Qso5EZ9o4ToFQkv
	 1/jcTMGUWuMAEUZOYQpAasfRchteYx/S5bOGwUfoJyd7c+45Ygwx3eOf0FlDGYqlGA
	 hkSDYKeGF0ka8ISrLKBYtT2bhIE3g2l+tTO8nr+z47xetK1TCudDuxBxPG90xlTRtu
	 oxYO7GkQIV3dw==
Date: Sun, 29 Nov 2026 13:07:00 +0000
To: "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>, "bhelgaas@google.com" <bhelgaas@google.com>, "lpieralisi@kernel.org" <lpieralisi@kernel.org>, "kwilczynski@kernel.org" <kwilczynski@kernel.org>, "mani@kernel.org" <mani@kernel.org>, "robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>, "angelogioacchino.delregno@collabora.com" <angelogioacchino.delregno@collabora.com>, "jianjun.wang@mediatek.com" <jianjun.wang@mediatek.com>, "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "frank.wunderlich@linux.dev" <frank.wunderlich@linux.dev>
From: =?utf-8?Q?=C5=81ukasz_Bu=C5=9Bko?= <lukasz.busko@guns4hire.cc>
Subject: [PATCH] mediatek: mt7988: give each PCIe host its PEXTP clock (BPi-R4 Pro 8X, BE14 WiFi module)
Message-ID: <WPbvQ5bN1rWZUCz7EPql9EZIfTCossuyvgobtVAYvP1JM0m-RohvumoDmBdEAz2H593XEGyTh9T8zn_BYb7OlKc7LePH1RQbjjCel2mu86s=@guns4hire.cc>
In-Reply-To: <20261129123118.187289-1-lukasz.busko@guns4hire.cc>
References: <20261129123118.187289-1-lukasz.busko@guns4hire.cc>
Feedback-ID: 29743494:user:proton
X-Pm-Message-ID: 10f4894a24aebbd463327119a32ece476295e7ed
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="b1=_et0Sr3WzrfxNHYqTTLHAgHScl3rYEVJ2HvdqZg2s"

--b1=_et0Sr3WzrfxNHYqTTLHAgHScl3rYEVJ2HvdqZg2s
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,
Its my first time to commit patch. Email body+attachment.

Each MT7988 PCIe port feeds its SerDes through a per-port transceiver PHY
driven by the topckgen pextp_p<n>_sel mux. The hosts are described with
the mediatek,mt7986-pcie fallback, whose schema pins a host to exactly
four clocks, so nothing ever claims that mux and clk.c keeps it off as an
unused clock for the whole uptime:

  pextp_p0_sel  0  0  0  26000000  ...  N  deviceless

mtk_pcie_parse_port() collects the clocks of a host node with
devm_clk_bulk_get_all() and mtk_pcie_power_up() enables them before the
LTSSM is started, so the host runs its state machine against a PHY with
no reference clock. That is never reported as a missing clock, only as a
link failure:

  mtk-pcie-gen3 11300000.pcie: PCIe link down, current LTSSM state: detect.=
quiet (0x1)

- 991 dt-bindings: PCI: mediatek-gen3 add mediatek,mt7988-pcie, paired
  with the mediatek,mt8192-pcie fallback, and pin its clocks to the four
  infracfg clocks plus pextp_clk.
- 992 DTS: describe <&topckgen CLK_TOP_PEXTP_Pn_SEL> "pextp_clk" on each
  of the four hosts and move them onto the new compatible.

The driver needs no change: the hosts already bind through the
mediatek,mt8192-pcie entry of mtk_pcie_of_match[], so this only
describes the clock the driver has been collecting all along.

On a BPi-R4 Pro 8X with the BE14/MT7996 module both PCIe links come back
on every boot - 11300000 enumerates 14c3:7990 (mt7996e) and 11310000
14c3:7991 (mt7996e_hif) - with the 2.4 GHz, 5 GHz/160 MHz and 6
GHz/320 MHz BSS up, and pextp_p0_sel/p1_sel read `2 2 ... Y
pcie@11300000` / `pcie@11310000` while the two unused ports stay off.

Signed-off-by: =C5=81ukasz Bu=C5=9Bko <lukasz.busko@guns4hire.cc>
---
 ...mediatek-add-MT7988-with-its-PEXTP-r.patch |  67 ++++++++++
 ...-mt7988a-give-each-PCIe-host-its-PEX.patch | 120 ++++++++++++++++++
 2 files changed, 187 insertions(+)
 create mode 100644 target/linux/mediatek/patches-6.18/991-dt-bindings-PCI-=
mediatek-add-MT7988-with-its-PEXTP-r.patch
 create mode 100644 target/linux/mediatek/patches-6.18/992-arm64-dts-mediat=
ek-mt7988a-give-each-PCIe-host-its-PEX.patch

diff --git a/target/linux/mediatek/patches-6.18/991-dt-bindings-PCI-mediate=
k-add-MT7988-with-its-PEXTP-r.patch b/target/linux/mediatek/patches-6.18/99=
1-dt-bindings-PCI-mediatek-add-MT7988-with-its-PEXTP-r.patch
new file mode 100644
index 00000000..a7b1ba09
--- /dev/null
+++ b/target/linux/mediatek/patches-6.18/991-dt-bindings-PCI-mediatek-add-M=
T7988-with-its-PEXTP-r.patch
@@ -0,0 +1,67 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: =C5=81ukasz Bu=C5=9Bko <lukasz.busko@guns4hire.cc>
+Date: Sat, 17 Oct 2026 09:10:00 +0200
+Subject: [PATCH] dt-bindings: PCI: mediatek: add MT7988 with its PEXTP
+ reference clock
+
+The MT7988 PCIe hosts are described with the mediatek,mt7986-pcie
+fallback, whose schema pins the host to exactly four clocks. Each MT7988
+port drives its SerDes through a per-port transceiver PHY fed by the
+topckgen pextp_p<n>_sel mux, so the MT7988 hosts need a fifth clock and
+a compatible of their own to describe it.
+
+Add mediatek,mt7988-pcie, paired with the mediatek,mt8192-pcie fallback
+the driver already matches, and pin its clocks to the four infracfg
+clocks plus pextp_clk.
+
+---
+ .../devicetree/bindings/pci/mediatek-pcie-gen3.yaml | 31 ++++++++++++++++=
+++
+ 1 file changed, 31 insertions(+)
+
+--- a/Documentation/devicetree/bindings/pci/mediatek-pcie-gen3.yaml
++++ b/Documentation/devicetree/bindings/pci/mediatek-pcie-gen3.yaml
+@@ -49,6 +49,7 @@ properties:
+       - items:
+           - enum:
+               - mediatek,mt7986-pcie
++              - mediatek,mt7988-pcie
+               - mediatek,mt8188-pcie
+               - mediatek,mt8195-pcie
+           - const: mediatek,mt8192-pcie
+@@ -268,6 +269,36 @@ allOf:
+
+         resets:
+           minItems: 1
++          maxItems: 2
++
++        reset-names:
++          minItems: 1
++          maxItems: 2
++
++        mediatek,pbus-csr: false
++
++  - if:
++      properties:
++        compatible:
++          contains:
++            enum:
++              - mediatek,mt7988-pcie
++    then:
++      properties:
++        clocks:
++          minItems: 5
++          maxItems: 5
++
++        clock-names:
++          items:
++            - const: pl_250m
++            - const: tl_26m
++            - const: peri_26m
++            - const: top_133m
++            - const: pextp_clk
++
++        resets:
++          minItems: 1
+           maxItems: 2
+
+         reset-names:
diff --git a/target/linux/mediatek/patches-6.18/992-arm64-dts-mediatek-mt79=
88a-give-each-PCIe-host-its-PEX.patch b/target/linux/mediatek/patches-6.18/=
992-arm64-dts-mediatek-mt7988a-give-each-PCIe-host-its-PEX.patch
new file mode 100644
index 00000000..038cd39d
--- /dev/null
+++ b/target/linux/mediatek/patches-6.18/992-arm64-dts-mediatek-mt7988a-giv=
e-each-PCIe-host-its-PEX.patch
@@ -0,0 +1,120 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: =C5=81ukasz Bu=C5=9Bko <lukasz.busko@guns4hire.cc>
+Date: Sat, 17 Oct 2026 09:20:00 +0200
+Subject: [PATCH] arm64: dts: mediatek: mt7988a: give each PCIe host its PE=
XTP
+ reference clock
+
+mtk_pcie_parse_port() takes every clock listed on the host with
+devm_clk_bulk_get_all() and mtk_pcie_power_up() enables them before the
+LTSSM is started. The MT7988 device tree lists four infracfg clocks per
+host and stops there, so the per-port transceiver PHY reference clock
+(topckgen pextp_p<n>_sel) is never among them and is left disabled as an
+unused clock:
+
+  pextp_p0_sel  0  0  0  26000000  ...  N  deviceless
+
+The host then polls a link that cannot come up because its PHY has no
+reference clock:
+
+  mtk-pcie-gen3 11300000.pcie: PCIe link down, current LTSSM state: detect=
.quiet (0x1)
+
+Describe that clock on all four hosts and move them onto the
+mediatek,mt7988-pcie compatible, which the binding now pins to the five
+clocks. The driver keeps matching through the mediatek,mt8192-pcie
+fallback, so this is a description-only change.
+
+Based on the BPi-R4 Pro 8X device tree from the Bananapi vendor tree.
+---
+ arch/arm64/boot/dts/mediatek/mt7988a.dtsi | 28 ++++++++++++++------------
+ 1 file changed, 16 insertions(+), 12 deletions(-)
+
+--- a/arch/arm64/boot/dts/mediatek/mt7988a.dtsi
++++ b/arch/arm64/boot/dts/mediatek/mt7988a.dtsi
+@@ -632,7 +632,7 @@
+ =09=09};
+
+ =09=09pcie2: pcie@11280000 {
+-=09=09=09compatible =3D "mediatek,mt7986-pcie",
++=09=09=09compatible =3D "mediatek,mt7988-pcie",
+ =09=09=09=09     "mediatek,mt8192-pcie";
+ =09=09=09device_type =3D "pci";
+ =09=09=09#address-cells =3D <3>;
+@@ -649,9 +649,10 @@
+ =09=09=09clocks =3D <&infracfg CLK_INFRA_PCIE_PIPE_P2>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_GFMUX_TL_P2>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_PERI_26M_CK_P2>,
+-=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P2>;
++=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P2>,
++=09=09=09=09 <&topckgen CLK_TOP_PEXTP_P2_SEL>;
+ =09=09=09clock-names =3D "pl_250m", "tl_26m", "peri_26m",
+-=09=09=09=09      "top_133m";
++=09=09=09=09      "top_133m", "pextp_clk";
+ =09=09=09pinctrl-names =3D "default";
+ =09=09=09pinctrl-0 =3D <&pcie2_pins>;
+ =09=09=09status =3D "disabled";
+@@ -673,7 +674,7 @@
+ =09=09};
+
+ =09=09pcie3: pcie@11290000 {
+-=09=09=09compatible =3D "mediatek,mt7986-pcie",
++=09=09=09compatible =3D "mediatek,mt7988-pcie",
+ =09=09=09=09     "mediatek,mt8192-pcie";
+ =09=09=09device_type =3D "pci";
+ =09=09=09#address-cells =3D <3>;
+@@ -690,9 +691,10 @@
+ =09=09=09clocks =3D <&infracfg CLK_INFRA_PCIE_PIPE_P3>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_GFMUX_TL_P3>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_PERI_26M_CK_P3>,
+-=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P3>;
++=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P3>,
++=09=09=09=09 <&topckgen CLK_TOP_PEXTP_P3_SEL>;
+ =09=09=09clock-names =3D "pl_250m", "tl_26m", "peri_26m",
+-=09=09=09=09      "top_133m";
++=09=09=09=09      "top_133m", "pextp_clk";
+ =09=09=09pinctrl-names =3D "default";
+ =09=09=09pinctrl-0 =3D <&pcie3_pins>;
+ =09=09=09status =3D "disabled";
+@@ -711,7 +713,7 @@
+ =09=09};
+
+ =09=09pcie0: pcie@11300000 {
+-=09=09=09compatible =3D "mediatek,mt7986-pcie",
++=09=09=09compatible =3D "mediatek,mt7988-pcie",
+ =09=09=09=09     "mediatek,mt8192-pcie";
+ =09=09=09device_type =3D "pci";
+ =09=09=09#address-cells =3D <3>;
+@@ -728,9 +730,10 @@
+ =09=09=09clocks =3D <&infracfg CLK_INFRA_PCIE_PIPE_P0>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_GFMUX_TL_P0>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_PERI_26M_CK_P0>,
+-=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P0>;
++=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P0>,
++=09=09=09=09 <&topckgen CLK_TOP_PEXTP_P0_SEL>;
+ =09=09=09clock-names =3D "pl_250m", "tl_26m", "peri_26m",
+-=09=09=09=09      "top_133m";
++=09=09=09=09      "top_133m", "pextp_clk";
+ =09=09=09pinctrl-names =3D "default";
+ =09=09=09pinctrl-0 =3D <&pcie0_pins>;
+ =09=09=09status =3D "disabled";
+@@ -749,7 +752,7 @@
+ =09=09};
+
+ =09=09pcie1: pcie@11310000 {
+-=09=09=09compatible =3D "mediatek,mt7986-pcie",
++=09=09=09compatible =3D "mediatek,mt7988-pcie",
+ =09=09=09=09     "mediatek,mt8192-pcie";
+ =09=09=09device_type =3D "pci";
+ =09=09=09#address-cells =3D <3>;
+@@ -766,9 +769,10 @@
+ =09=09=09clocks =3D <&infracfg CLK_INFRA_PCIE_PIPE_P1>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_GFMUX_TL_P1>,
+ =09=09=09=09 <&infracfg CLK_INFRA_PCIE_PERI_26M_CK_P1>,
+-=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P1>;
++=09=09=09=09 <&infracfg CLK_INFRA_133M_PCIE_CK_P1>,
++=09=09=09=09 <&topckgen CLK_TOP_PEXTP_P1_SEL>;
+ =09=09=09clock-names =3D "pl_250m", "tl_26m", "peri_26m",
+-=09=09=09=09      "top_133m";
++=09=09=09=09      "top_133m", "pextp_clk";
+ =09=09=09pinctrl-names =3D "default";
+ =09=09=09pinctrl-0 =3D <&pcie1_pins>;
+ =09=09=09status =3D "disabled";
--
2.56.1

--
Pozdrawiam / Best regards
=C5=81ukasz Bu=C5=9Bko

--b1=_et0Sr3WzrfxNHYqTTLHAgHScl3rYEVJ2HvdqZg2s
Content-Type: text/x-patch; name=0001-mediatek-mt7988-give-each-PCIe-host-its-PEXTP-clock-.patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=0001-mediatek-mt7988-give-each-PCIe-host-its-PEXTP-clock-.patch

RnJvbSBhNWYyODcwNTEyNTcwOGViZjJjYWNlOWRlMzExM2JhM2Y3ZDAwZDAxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/PUM1PTgxdWthc3o9MjBCdT1DNT05QmtvPz0g
PGx1a2Fzei5idXNrb0BndW5zNGhpcmUuY2M+CkRhdGU6IE1vbiwgMjMgTm92IDIwMjYgMjE6NDE6
MzIgKzAxMDAKU3ViamVjdDogW1BBVENIXSBtZWRpYXRlazogbXQ3OTg4OiBnaXZlIGVhY2ggUENJ
ZSBob3N0IGl0cyBQRVhUUCBjbG9jayAoQlBpLVI0CiBQcm8gOFgsIEJFMTQgV2lGaSBtb2R1bGUp
Ck1JTUUtVmVyc2lvbjogMS4wCkNvbnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYt
OApDb250ZW50LVRyYW5zZmVyLUVuY29kaW5nOiA4Yml0CgpFYWNoIE1UNzk4OCBQQ0llIHBvcnQg
ZmVlZHMgaXRzIFNlckRlcyB0aHJvdWdoIGEgcGVyLXBvcnQgdHJhbnNjZWl2ZXIgUEhZCmRyaXZl
biBieSB0aGUgdG9wY2tnZW4gcGV4dHBfcDxuPl9zZWwgbXV4LiBUaGUgaG9zdHMgYXJlIGRlc2Ny
aWJlZCB3aXRoCnRoZSBtZWRpYXRlayxtdDc5ODYtcGNpZSBmYWxsYmFjaywgd2hvc2Ugc2NoZW1h
IHBpbnMgYSBob3N0IHRvIGV4YWN0bHkKZm91ciBjbG9ja3MsIHNvIG5vdGhpbmcgZXZlciBjbGFp
bXMgdGhhdCBtdXggYW5kIGNsay5jIGtlZXBzIGl0IG9mZiBhcyBhbgp1bnVzZWQgY2xvY2sgZm9y
IHRoZSB3aG9sZSB1cHRpbWU6CgogIHBleHRwX3AwX3NlbCAgMCAgMCAgMCAgMjYwMDAwMDAgIC4u
LiAgTiAgZGV2aWNlbGVzcwoKbXRrX3BjaWVfcGFyc2VfcG9ydCgpIGNvbGxlY3RzIHRoZSBjbG9j
a3Mgb2YgYSBob3N0IG5vZGUgd2l0aApkZXZtX2Nsa19idWxrX2dldF9hbGwoKSBhbmQgbXRrX3Bj
aWVfcG93ZXJfdXAoKSBlbmFibGVzIHRoZW0gYmVmb3JlIHRoZQpMVFNTTSBpcyBzdGFydGVkLCBz
byB0aGUgaG9zdCBydW5zIGl0cyBzdGF0ZSBtYWNoaW5lIGFnYWluc3QgYSBQSFkgd2l0aApubyBy
ZWZlcmVuY2UgY2xvY2suIFRoYXQgaXMgbmV2ZXIgcmVwb3J0ZWQgYXMgYSBtaXNzaW5nIGNsb2Nr
LCBvbmx5IGFzIGEKbGluayBmYWlsdXJlOgoKICBtdGstcGNpZS1nZW4zIDExMzAwMDAwLnBjaWU6
IFBDSWUgbGluayBkb3duLCBjdXJyZW50IExUU1NNIHN0YXRlOiBkZXRlY3QucXVpZXQgKDB4MSkK
Ci0gOTkxIGR0LWJpbmRpbmdzOiBQQ0k6IG1lZGlhdGVrLWdlbjMgYWRkIG1lZGlhdGVrLG10Nzk4
OC1wY2llLCBwYWlyZWQKICB3aXRoIHRoZSBtZWRpYXRlayxtdDgxOTItcGNpZSBmYWxsYmFjaywg
YW5kIHBpbiBpdHMgY2xvY2tzIHRvIHRoZSBmb3VyCiAgaW5mcmFjZmcgY2xvY2tzIHBsdXMgcGV4
dHBfY2xrLgotIDk5MiBEVFM6IGRlc2NyaWJlIDwmdG9wY2tnZW4gQ0xLX1RPUF9QRVhUUF9Qbl9T
RUw+ICJwZXh0cF9jbGsiIG9uIGVhY2gKICBvZiB0aGUgZm91ciBob3N0cyBhbmQgbW92ZSB0aGVt
IG9udG8gdGhlIG5ldyBjb21wYXRpYmxlLgoKVGhlIGRyaXZlciBuZWVkcyBubyBjaGFuZ2U6IHRo
ZSBob3N0cyBhbHJlYWR5IGJpbmQgdGhyb3VnaCB0aGUKbWVkaWF0ZWssbXQ4MTkyLXBjaWUgZW50
cnkgb2YgbXRrX3BjaWVfb2ZfbWF0Y2hbXSwgc28gdGhpcyBvbmx5CmRlc2NyaWJlcyB0aGUgY2xv
Y2sgdGhlIGRyaXZlciBoYXMgYmVlbiBjb2xsZWN0aW5nIGFsbCBhbG9uZy4KCk9uIGEgQlBpLVI0
IFBybyA4WCB3aXRoIHRoZSBCRTE0L01UNzk5NiBtb2R1bGUgYm90aCBQQ0llIGxpbmtzIGNvbWUg
YmFjawpvbiBldmVyeSBib290IC0gMTEzMDAwMDAgZW51bWVyYXRlcyAxNGMzOjc5OTAgKG10Nzk5
NmUpIGFuZCAxMTMxMDAwMAoxNGMzOjc5OTEgKG10Nzk5NmVfaGlmKSAtIHdpdGggdGhlIDIuNCBH
SHosIDUgR0h6LzE2MCBNSHogYW5kIDYKR0h6LzMyMCBNSHogQlNTIHVwLCBhbmQgcGV4dHBfcDBf
c2VsL3AxX3NlbCByZWFkIGAyIDIgLi4uIFkKcGNpZUAxMTMwMDAwMGAgLyBgcGNpZUAxMTMxMDAw
MGAgd2hpbGUgdGhlIHR3byB1bnVzZWQgcG9ydHMgc3RheSBvZmYuCgpTaWduZWQtb2ZmLWJ5OiDF
gXVrYXN6IEJ1xZtrbyA8bHVrYXN6LmJ1c2tvQGd1bnM0aGlyZS5jYz4KLS0tCiAuLi5tZWRpYXRl
ay1hZGQtTVQ3OTg4LXdpdGgtaXRzLVBFWFRQLXIucGF0Y2ggfCAgNjcgKysrKysrKysrKwogLi4u
LW10Nzk4OGEtZ2l2ZS1lYWNoLVBDSWUtaG9zdC1pdHMtUEVYLnBhdGNoIHwgMTIwICsrKysrKysr
KysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAxODcgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1v
ZGUgMTAwNjQ0IHRhcmdldC9saW51eC9tZWRpYXRlay9wYXRjaGVzLTYuMTgvOTkxLWR0LWJpbmRp
bmdzLVBDSS1tZWRpYXRlay1hZGQtTVQ3OTg4LXdpdGgtaXRzLVBFWFRQLXIucGF0Y2gKIGNyZWF0
ZSBtb2RlIDEwMDY0NCB0YXJnZXQvbGludXgvbWVkaWF0ZWsvcGF0Y2hlcy02LjE4Lzk5Mi1hcm02
NC1kdHMtbWVkaWF0ZWstbXQ3OTg4YS1naXZlLWVhY2gtUENJZS1ob3N0LWl0cy1QRVgucGF0Y2gK
CmRpZmYgLS1naXQgYS90YXJnZXQvbGludXgvbWVkaWF0ZWsvcGF0Y2hlcy02LjE4Lzk5MS1kdC1i
aW5kaW5ncy1QQ0ktbWVkaWF0ZWstYWRkLU1UNzk4OC13aXRoLWl0cy1QRVhUUC1yLnBhdGNoIGIv
dGFyZ2V0L2xpbnV4L21lZGlhdGVrL3BhdGNoZXMtNi4xOC85OTEtZHQtYmluZGluZ3MtUENJLW1l
ZGlhdGVrLWFkZC1NVDc5ODgtd2l0aC1pdHMtUEVYVFAtci5wYXRjaApuZXcgZmlsZSBtb2RlIDEw
MDY0NAppbmRleCAwMDAwMDAwMC4uYTdiMWJhMDkKLS0tIC9kZXYvbnVsbAorKysgYi90YXJnZXQv
bGludXgvbWVkaWF0ZWsvcGF0Y2hlcy02LjE4Lzk5MS1kdC1iaW5kaW5ncy1QQ0ktbWVkaWF0ZWst
YWRkLU1UNzk4OC13aXRoLWl0cy1QRVhUUC1yLnBhdGNoCkBAIC0wLDAgKzEsNjcgQEAKK0Zyb20g
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMCBNb24gU2VwIDE3IDAwOjAw
OjAwIDIwMDEKK0Zyb206IMWBdWthc3ogQnXFm2tvIDxsdWthc3ouYnVza29AZ3VuczRoaXJlLmNj
PgorRGF0ZTogU2F0LCAxNyBPY3QgMjAyNiAwOToxMDowMCArMDIwMAorU3ViamVjdDogW1BBVENI
XSBkdC1iaW5kaW5nczogUENJOiBtZWRpYXRlazogYWRkIE1UNzk4OCB3aXRoIGl0cyBQRVhUUAor
IHJlZmVyZW5jZSBjbG9jaworCitUaGUgTVQ3OTg4IFBDSWUgaG9zdHMgYXJlIGRlc2NyaWJlZCB3
aXRoIHRoZSBtZWRpYXRlayxtdDc5ODYtcGNpZQorZmFsbGJhY2ssIHdob3NlIHNjaGVtYSBwaW5z
IHRoZSBob3N0IHRvIGV4YWN0bHkgZm91ciBjbG9ja3MuIEVhY2ggTVQ3OTg4Citwb3J0IGRyaXZl
cyBpdHMgU2VyRGVzIHRocm91Z2ggYSBwZXItcG9ydCB0cmFuc2NlaXZlciBQSFkgZmVkIGJ5IHRo
ZQordG9wY2tnZW4gcGV4dHBfcDxuPl9zZWwgbXV4LCBzbyB0aGUgTVQ3OTg4IGhvc3RzIG5lZWQg
YSBmaWZ0aCBjbG9jayBhbmQKK2EgY29tcGF0aWJsZSBvZiB0aGVpciBvd24gdG8gZGVzY3JpYmUg
aXQuCisKK0FkZCBtZWRpYXRlayxtdDc5ODgtcGNpZSwgcGFpcmVkIHdpdGggdGhlIG1lZGlhdGVr
LG10ODE5Mi1wY2llIGZhbGxiYWNrCit0aGUgZHJpdmVyIGFscmVhZHkgbWF0Y2hlcywgYW5kIHBp
biBpdHMgY2xvY2tzIHRvIHRoZSBmb3VyIGluZnJhY2ZnCitjbG9ja3MgcGx1cyBwZXh0cF9jbGsu
CisKKy0tLQorIC4uLi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BjaS9tZWRpYXRlay1wY2llLWdlbjMu
eWFtbCB8IDMxICsrKysrKysrKysrKysrKysrKysKKyAxIGZpbGUgY2hhbmdlZCwgMzEgaW5zZXJ0
aW9ucygrKQorCistLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGNpL21l
ZGlhdGVrLXBjaWUtZ2VuMy55YW1sCisrKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvcGNpL21lZGlhdGVrLXBjaWUtZ2VuMy55YW1sCitAQCAtNDksNiArNDksNyBAQCBwcm9w
ZXJ0aWVzOgorICAgICAgIC0gaXRlbXM6CisgICAgICAgICAgIC0gZW51bToKKyAgICAgICAgICAg
ICAgIC0gbWVkaWF0ZWssbXQ3OTg2LXBjaWUKKysgICAgICAgICAgICAgIC0gbWVkaWF0ZWssbXQ3
OTg4LXBjaWUKKyAgICAgICAgICAgICAgIC0gbWVkaWF0ZWssbXQ4MTg4LXBjaWUKKyAgICAgICAg
ICAgICAgIC0gbWVkaWF0ZWssbXQ4MTk1LXBjaWUKKyAgICAgICAgICAgLSBjb25zdDogbWVkaWF0
ZWssbXQ4MTkyLXBjaWUKK0BAIC0yNjgsNiArMjY5LDM2IEBAIGFsbE9mOgorIAorICAgICAgICAg
cmVzZXRzOgorICAgICAgICAgICBtaW5JdGVtczogMQorKyAgICAgICAgICBtYXhJdGVtczogMgor
KworKyAgICAgICAgcmVzZXQtbmFtZXM6CisrICAgICAgICAgIG1pbkl0ZW1zOiAxCisrICAgICAg
ICAgIG1heEl0ZW1zOiAyCisrCisrICAgICAgICBtZWRpYXRlayxwYnVzLWNzcjogZmFsc2UKKysK
KysgIC0gaWY6CisrICAgICAgcHJvcGVydGllczoKKysgICAgICAgIGNvbXBhdGlibGU6CisrICAg
ICAgICAgIGNvbnRhaW5zOgorKyAgICAgICAgICAgIGVudW06CisrICAgICAgICAgICAgICAtIG1l
ZGlhdGVrLG10Nzk4OC1wY2llCisrICAgIHRoZW46CisrICAgICAgcHJvcGVydGllczoKKysgICAg
ICAgIGNsb2NrczoKKysgICAgICAgICAgbWluSXRlbXM6IDUKKysgICAgICAgICAgbWF4SXRlbXM6
IDUKKysKKysgICAgICAgIGNsb2NrLW5hbWVzOgorKyAgICAgICAgICBpdGVtczoKKysgICAgICAg
ICAgICAtIGNvbnN0OiBwbF8yNTBtCisrICAgICAgICAgICAgLSBjb25zdDogdGxfMjZtCisrICAg
ICAgICAgICAgLSBjb25zdDogcGVyaV8yNm0KKysgICAgICAgICAgICAtIGNvbnN0OiB0b3BfMTMz
bQorKyAgICAgICAgICAgIC0gY29uc3Q6IHBleHRwX2NsaworKworKyAgICAgICAgcmVzZXRzOgor
KyAgICAgICAgICBtaW5JdGVtczogMQorICAgICAgICAgICBtYXhJdGVtczogMgorIAorICAgICAg
ICAgcmVzZXQtbmFtZXM6CmRpZmYgLS1naXQgYS90YXJnZXQvbGludXgvbWVkaWF0ZWsvcGF0Y2hl
cy02LjE4Lzk5Mi1hcm02NC1kdHMtbWVkaWF0ZWstbXQ3OTg4YS1naXZlLWVhY2gtUENJZS1ob3N0
LWl0cy1QRVgucGF0Y2ggYi90YXJnZXQvbGludXgvbWVkaWF0ZWsvcGF0Y2hlcy02LjE4Lzk5Mi1h
cm02NC1kdHMtbWVkaWF0ZWstbXQ3OTg4YS1naXZlLWVhY2gtUENJZS1ob3N0LWl0cy1QRVgucGF0
Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAuLjAzOGNkMzlkCi0tLSAvZGV2
L251bGwKKysrIGIvdGFyZ2V0L2xpbnV4L21lZGlhdGVrL3BhdGNoZXMtNi4xOC85OTItYXJtNjQt
ZHRzLW1lZGlhdGVrLW10Nzk4OGEtZ2l2ZS1lYWNoLVBDSWUtaG9zdC1pdHMtUEVYLnBhdGNoCkBA
IC0wLDAgKzEsMTIwIEBACitGcm9tIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiDFgXVrYXN6IEJ1xZtrbyA8bHVr
YXN6LmJ1c2tvQGd1bnM0aGlyZS5jYz4KK0RhdGU6IFNhdCwgMTcgT2N0IDIwMjYgMDk6MjA6MDAg
KzAyMDAKK1N1YmplY3Q6IFtQQVRDSF0gYXJtNjQ6IGR0czogbWVkaWF0ZWs6IG10Nzk4OGE6IGdp
dmUgZWFjaCBQQ0llIGhvc3QgaXRzIFBFWFRQCisgcmVmZXJlbmNlIGNsb2NrCisKK210a19wY2ll
X3BhcnNlX3BvcnQoKSB0YWtlcyBldmVyeSBjbG9jayBsaXN0ZWQgb24gdGhlIGhvc3Qgd2l0aAor
ZGV2bV9jbGtfYnVsa19nZXRfYWxsKCkgYW5kIG10a19wY2llX3Bvd2VyX3VwKCkgZW5hYmxlcyB0
aGVtIGJlZm9yZSB0aGUKK0xUU1NNIGlzIHN0YXJ0ZWQuIFRoZSBNVDc5ODggZGV2aWNlIHRyZWUg
bGlzdHMgZm91ciBpbmZyYWNmZyBjbG9ja3MgcGVyCitob3N0IGFuZCBzdG9wcyB0aGVyZSwgc28g
dGhlIHBlci1wb3J0IHRyYW5zY2VpdmVyIFBIWSByZWZlcmVuY2UgY2xvY2sKKyh0b3Bja2dlbiBw
ZXh0cF9wPG4+X3NlbCkgaXMgbmV2ZXIgYW1vbmcgdGhlbSBhbmQgaXMgbGVmdCBkaXNhYmxlZCBh
cyBhbgordW51c2VkIGNsb2NrOgorCisgIHBleHRwX3AwX3NlbCAgMCAgMCAgMCAgMjYwMDAwMDAg
IC4uLiAgTiAgZGV2aWNlbGVzcworCitUaGUgaG9zdCB0aGVuIHBvbGxzIGEgbGluayB0aGF0IGNh
bm5vdCBjb21lIHVwIGJlY2F1c2UgaXRzIFBIWSBoYXMgbm8KK3JlZmVyZW5jZSBjbG9jazoKKwor
ICBtdGstcGNpZS1nZW4zIDExMzAwMDAwLnBjaWU6IFBDSWUgbGluayBkb3duLCBjdXJyZW50IExU
U1NNIHN0YXRlOiBkZXRlY3QucXVpZXQgKDB4MSkKKworRGVzY3JpYmUgdGhhdCBjbG9jayBvbiBh
bGwgZm91ciBob3N0cyBhbmQgbW92ZSB0aGVtIG9udG8gdGhlCittZWRpYXRlayxtdDc5ODgtcGNp
ZSBjb21wYXRpYmxlLCB3aGljaCB0aGUgYmluZGluZyBub3cgcGlucyB0byB0aGUgZml2ZQorY2xv
Y2tzLiBUaGUgZHJpdmVyIGtlZXBzIG1hdGNoaW5nIHRocm91Z2ggdGhlIG1lZGlhdGVrLG10ODE5
Mi1wY2llCitmYWxsYmFjaywgc28gdGhpcyBpcyBhIGRlc2NyaXB0aW9uLW9ubHkgY2hhbmdlLgor
CitCYXNlZCBvbiB0aGUgQlBpLVI0IFBybyA4WCBkZXZpY2UgdHJlZSBmcm9tIHRoZSBCYW5hbmFw
aSB2ZW5kb3IgdHJlZS4KKy0tLQorIGFyY2gvYXJtNjQvYm9vdC9kdHMvbWVkaWF0ZWsvbXQ3OTg4
YS5kdHNpIHwgMjggKysrKysrKysrKysrKystLS0tLS0tLS0tLS0KKyAxIGZpbGUgY2hhbmdlZCwg
MTYgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25zKC0pCisKKy0tLSBhL2FyY2gvYXJtNjQvYm9v
dC9kdHMvbWVkaWF0ZWsvbXQ3OTg4YS5kdHNpCisrKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL21l
ZGlhdGVrL210Nzk4OGEuZHRzaQorQEAgLTYzMiw3ICs2MzIsNyBAQAorIAkJfTsKKyAKKyAJCXBj
aWUyOiBwY2llQDExMjgwMDAwIHsKKy0JCQljb21wYXRpYmxlID0gIm1lZGlhdGVrLG10Nzk4Ni1w
Y2llIiwKKysJCQljb21wYXRpYmxlID0gIm1lZGlhdGVrLG10Nzk4OC1wY2llIiwKKyAJCQkJICAg
ICAibWVkaWF0ZWssbXQ4MTkyLXBjaWUiOworIAkJCWRldmljZV90eXBlID0gInBjaSI7CisgCQkJ
I2FkZHJlc3MtY2VsbHMgPSA8Mz47CitAQCAtNjQ5LDkgKzY0OSwxMCBAQAorIAkJCWNsb2NrcyA9
IDwmaW5mcmFjZmcgQ0xLX0lORlJBX1BDSUVfUElQRV9QMj4sCisgCQkJCSA8JmluZnJhY2ZnIENM
S19JTkZSQV9QQ0lFX0dGTVVYX1RMX1AyPiwKKyAJCQkJIDwmaW5mcmFjZmcgQ0xLX0lORlJBX1BD
SUVfUEVSSV8yNk1fQ0tfUDI+LAorLQkJCQkgPCZpbmZyYWNmZyBDTEtfSU5GUkFfMTMzTV9QQ0lF
X0NLX1AyPjsKKysJCQkJIDwmaW5mcmFjZmcgQ0xLX0lORlJBXzEzM01fUENJRV9DS19QMj4sCisr
CQkJCSA8JnRvcGNrZ2VuIENMS19UT1BfUEVYVFBfUDJfU0VMPjsKKyAJCQljbG9jay1uYW1lcyA9
ICJwbF8yNTBtIiwgInRsXzI2bSIsICJwZXJpXzI2bSIsCistCQkJCSAgICAgICJ0b3BfMTMzbSI7
CisrCQkJCSAgICAgICJ0b3BfMTMzbSIsICJwZXh0cF9jbGsiOworIAkJCXBpbmN0cmwtbmFtZXMg
PSAiZGVmYXVsdCI7CisgCQkJcGluY3RybC0wID0gPCZwY2llMl9waW5zPjsKKyAJCQlzdGF0dXMg
PSAiZGlzYWJsZWQiOworQEAgLTY3Myw3ICs2NzQsNyBAQAorIAkJfTsKKyAKKyAJCXBjaWUzOiBw
Y2llQDExMjkwMDAwIHsKKy0JCQljb21wYXRpYmxlID0gIm1lZGlhdGVrLG10Nzk4Ni1wY2llIiwK
KysJCQljb21wYXRpYmxlID0gIm1lZGlhdGVrLG10Nzk4OC1wY2llIiwKKyAJCQkJICAgICAibWVk
aWF0ZWssbXQ4MTkyLXBjaWUiOworIAkJCWRldmljZV90eXBlID0gInBjaSI7CisgCQkJI2FkZHJl
c3MtY2VsbHMgPSA8Mz47CitAQCAtNjkwLDkgKzY5MSwxMCBAQAorIAkJCWNsb2NrcyA9IDwmaW5m
cmFjZmcgQ0xLX0lORlJBX1BDSUVfUElQRV9QMz4sCisgCQkJCSA8JmluZnJhY2ZnIENMS19JTkZS
QV9QQ0lFX0dGTVVYX1RMX1AzPiwKKyAJCQkJIDwmaW5mcmFjZmcgQ0xLX0lORlJBX1BDSUVfUEVS
SV8yNk1fQ0tfUDM+LAorLQkJCQkgPCZpbmZyYWNmZyBDTEtfSU5GUkFfMTMzTV9QQ0lFX0NLX1Az
PjsKKysJCQkJIDwmaW5mcmFjZmcgQ0xLX0lORlJBXzEzM01fUENJRV9DS19QMz4sCisrCQkJCSA8
JnRvcGNrZ2VuIENMS19UT1BfUEVYVFBfUDNfU0VMPjsKKyAJCQljbG9jay1uYW1lcyA9ICJwbF8y
NTBtIiwgInRsXzI2bSIsICJwZXJpXzI2bSIsCistCQkJCSAgICAgICJ0b3BfMTMzbSI7CisrCQkJ
CSAgICAgICJ0b3BfMTMzbSIsICJwZXh0cF9jbGsiOworIAkJCXBpbmN0cmwtbmFtZXMgPSAiZGVm
YXVsdCI7CisgCQkJcGluY3RybC0wID0gPCZwY2llM19waW5zPjsKKyAJCQlzdGF0dXMgPSAiZGlz
YWJsZWQiOworQEAgLTcxMSw3ICs3MTMsNyBAQAorIAkJfTsKKyAKKyAJCXBjaWUwOiBwY2llQDEx
MzAwMDAwIHsKKy0JCQljb21wYXRpYmxlID0gIm1lZGlhdGVrLG10Nzk4Ni1wY2llIiwKKysJCQlj
b21wYXRpYmxlID0gIm1lZGlhdGVrLG10Nzk4OC1wY2llIiwKKyAJCQkJICAgICAibWVkaWF0ZWss
bXQ4MTkyLXBjaWUiOworIAkJCWRldmljZV90eXBlID0gInBjaSI7CisgCQkJI2FkZHJlc3MtY2Vs
bHMgPSA8Mz47CitAQCAtNzI4LDkgKzczMCwxMCBAQAorIAkJCWNsb2NrcyA9IDwmaW5mcmFjZmcg
Q0xLX0lORlJBX1BDSUVfUElQRV9QMD4sCisgCQkJCSA8JmluZnJhY2ZnIENMS19JTkZSQV9QQ0lF
X0dGTVVYX1RMX1AwPiwKKyAJCQkJIDwmaW5mcmFjZmcgQ0xLX0lORlJBX1BDSUVfUEVSSV8yNk1f
Q0tfUDA+LAorLQkJCQkgPCZpbmZyYWNmZyBDTEtfSU5GUkFfMTMzTV9QQ0lFX0NLX1AwPjsKKysJ
CQkJIDwmaW5mcmFjZmcgQ0xLX0lORlJBXzEzM01fUENJRV9DS19QMD4sCisrCQkJCSA8JnRvcGNr
Z2VuIENMS19UT1BfUEVYVFBfUDBfU0VMPjsKKyAJCQljbG9jay1uYW1lcyA9ICJwbF8yNTBtIiwg
InRsXzI2bSIsICJwZXJpXzI2bSIsCistCQkJCSAgICAgICJ0b3BfMTMzbSI7CisrCQkJCSAgICAg
ICJ0b3BfMTMzbSIsICJwZXh0cF9jbGsiOworIAkJCXBpbmN0cmwtbmFtZXMgPSAiZGVmYXVsdCI7
CisgCQkJcGluY3RybC0wID0gPCZwY2llMF9waW5zPjsKKyAJCQlzdGF0dXMgPSAiZGlzYWJsZWQi
OworQEAgLTc0OSw3ICs3NTIsNyBAQAorIAkJfTsKKyAKKyAJCXBjaWUxOiBwY2llQDExMzEwMDAw
IHsKKy0JCQljb21wYXRpYmxlID0gIm1lZGlhdGVrLG10Nzk4Ni1wY2llIiwKKysJCQljb21wYXRp
YmxlID0gIm1lZGlhdGVrLG10Nzk4OC1wY2llIiwKKyAJCQkJICAgICAibWVkaWF0ZWssbXQ4MTky
LXBjaWUiOworIAkJCWRldmljZV90eXBlID0gInBjaSI7CisgCQkJI2FkZHJlc3MtY2VsbHMgPSA8
Mz47CitAQCAtNzY2LDkgKzc2OSwxMCBAQAorIAkJCWNsb2NrcyA9IDwmaW5mcmFjZmcgQ0xLX0lO
RlJBX1BDSUVfUElQRV9QMT4sCisgCQkJCSA8JmluZnJhY2ZnIENMS19JTkZSQV9QQ0lFX0dGTVVY
X1RMX1AxPiwKKyAJCQkJIDwmaW5mcmFjZmcgQ0xLX0lORlJBX1BDSUVfUEVSSV8yNk1fQ0tfUDE+
LAorLQkJCQkgPCZpbmZyYWNmZyBDTEtfSU5GUkFfMTMzTV9QQ0lFX0NLX1AxPjsKKysJCQkJIDwm
aW5mcmFjZmcgQ0xLX0lORlJBXzEzM01fUENJRV9DS19QMT4sCisrCQkJCSA8JnRvcGNrZ2VuIENM
S19UT1BfUEVYVFBfUDFfU0VMPjsKKyAJCQljbG9jay1uYW1lcyA9ICJwbF8yNTBtIiwgInRsXzI2
bSIsICJwZXJpXzI2bSIsCistCQkJCSAgICAgICJ0b3BfMTMzbSI7CisrCQkJCSAgICAgICJ0b3Bf
MTMzbSIsICJwZXh0cF9jbGsiOworIAkJCXBpbmN0cmwtbmFtZXMgPSAiZGVmYXVsdCI7CisgCQkJ
cGluY3RybC0wID0gPCZwY2llMV9waW5zPjsKKyAJCQlzdGF0dXMgPSAiZGlzYWJsZWQiOwotLSAK
Mi41Ni4xCgo=

--b1=_et0Sr3WzrfxNHYqTTLHAgHScl3rYEVJ2HvdqZg2s--

