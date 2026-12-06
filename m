Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596040;
	b=G+I0J5ZyYQqUDf+QXUoyhNOdhwIvXsrRarcQzT9tXjQrFX3Y7mv0VUHsQh60h1TeXp51
	 Bo3yqHVSziYI8omXG2SvZ6hMriv8xGSqrOj4gePjbokJ9Sh4Mt71fUR/Od/vWewgnH3om
	 paf8e6bv05hthiuUcL97zJR377yeYSWBwfWlQz/YnxduWiSrHZrZD/v4SwFsT7crvuMrN
	 q9iWQW9kGQJtrZSwKDnChtH9l/PZjRdRFeP8aBwaQL8w3GSKSTEPEJXq22Qo54dEKH9OF
	 bneFtfwzM+SEW1cLHeyPUG/+ainzXobJO39UgN4GFsovvyZrNnpcpdzImpAXeQje56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=a6bSqMwKCuy/dkMt+EFWBSywzfrtO32CFXTc1KPkxSc=;
	b=Qu09N5z4QIdml0ucyeqC4CrqmQjVGUPIVi2eBvGSI9NhplOUUvWacOgJHMEx0i/BwLl0
	 cU1xMZVkLqjXRJRHkzQ9XSh6+Rzbh34qDwaetWmREfnAI9ATJakYdLNs3IQsHQ20xUgJq
	 diCLEP6am2r8qzgAYteEZdIiNZTGtsUAtpym1vDdeLkkD1Nhkj4tGhKNZS8TPQDmU7lUp
	 kVuPTrbQTmq9N0oOZlvRTiZj+gGeMTKTvzd97URxaduCdnQRILRzaSTBkQQsEaDMh5Iq7
	 GpngMys6GowBivu7M4Ix4LjGEg6bexkOsQ3uZPRCY1SFuMt+H4Z36AuvPjbbL8kgDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovozltsk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78573606A31F;
	Sun,  6 Dec 2026 22:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovozltsk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F011D1F0093B;
	Sun,  6 Dec 2026 22:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596040;
	bh=a6bSqMwKCuy/dkMt+EFWBSywzfrtO32CFXTc1KPkxSc=;
	h=From:To:Cc:Subject:Date;
	b=Ovozltsk2bK1ZpK4Y6D8uJb1rf2ys4J/A9PixEI+g7B6SwH2AwSTuR+s8GQq4tXey
	 vFaAByKPd+Ac11eJejscXpPWIfokLMs5BpGTf+423wmh2rb3efAtaxMKoa+koC2wkO
	 VInq6rLo9ruM4ZK8XCt3X5oknwOV3V8+jfpATfIXmsR+4HNT0IyEL2k8dd5cnZuIO3
	 2o7JZqie75gCrF90jB7KBRHrz5R5WJdeAx94AUrXtZoOnUrdkDxgAdPyKsz7E8XEAj
	 TM50tldt3WaM034eZRUmuWQHzopRAysPpQz/MV8pVRWM11kohg2zN2mNRgUxJ0A83h
	 00ITk7I3hHySQ==
From: Niklas Cassel <cassel@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Koichiro Den <den@valinux.co.jp>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 0/5] PCI: Describe the reference clock architecture of a Link
Date: Sun,  6 Dec 2026 23:26:07 +0100
Message-ID: <20261206222606.2922399-7-cassel@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6965; i=cassel@kernel.org; h=from:subject; bh=tIoXmqPQxGLiC+kKrZLvNM9EgDTpe/EYXfzlZVOrqOU=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/yr+/1s4gneOes5Dvy5/G2Ng6iGUXVfenzen9Wra ndd4NtW0VHKwiDGxSArpsji+8Nlf3G3+5TjindsYOawMoEMYeDiFICJXOpmZJjKyzz9H6P5zeMz rpqxB61don/FW9BQsXvy4hK7C7KmezsYGR6uW2n3bcGJC692/P8wYa1G7qH9Gy7uVVlUILP7b2L h74nsAA==
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

This is the first non-RFC version of the ref-clk-mode proposal [1].
Anyone is welcome to take over the series. I've personally mostly moved
on from PCI stuff, but still want to help contribute to a generic
binding to describe the refclock architecture.

A generic property is still needed: S32G dropped "nxp,phy-mode" until
we agree on a generic binding [2], and a patch for R-Car Gen4 hardcodes
SRIS mode per SoC [3], although the reference clock (REFCLK)
architecture depends on the board.

Having a generic property would allow e.g. R-Car Gen4 and S32G to use
this property rather than to hardcode.


Patches 1-2 are for dt-schema, patches 3-5 are for the kernel.

Rob, in your review of RFC v1 [4] you wrote:

> I think we're mixing SSC and clock sources which are mostly
> independent things to describe. SSC is configuration on top of what
> the clocking topology looks like.

Agreed. The property no longer encodes SSC, nor which end supplies the
REFCLK:
- The REFCLK that a Root Port supplies to its Link is described with
  the clock binding in the Root Port node (patch 1), as you suggested
  for Marek's slot clock [5], and as several R-Car DTs already do.
- SSC is configured with assigned-clock-sscs (frequency, depth and
  method, not just on/off).
- The same property is used for both ends of a Link (patches 2-3).

> Let's assume we define a 'clocks' entry to represent the PCIe clock.
> We could define no clock to mean 'using the slot clock'.

I tried, but the clocks cannot reliably tell the architecture:
1) An absent clock would need a meaning ("no REFCLK supplied", "uses
   the REFCLK of the host"), but in existing DTs it only means "not
   described", so this would change how existing DTBs are interpreted.
2) A supplied REFCLK does not have to be used, e.g. by an FPGA card set
   to its local oscillator, or by a ROCK 5B in endpoint mode. The DT of
   the host is then correct, but does not tell the architecture, unless
   it describes the oscillator of the card.
3) Both ends need SRIS mode if either REFCLK uses SSC, but the SSC of
   the other end is unknown. Always using SRIS is not free either: DWC
   based controllers do not support L0s in SRIS mode, and send SKP
   Ordered Sets about ten times as often.

So this series adds one property, for what clocks cannot express:

  refclk-mode = "common" | "srns" | "sris";

i.e. Common Refclk, Separate Refclk with No SSC, and Separate Refclk
with Independent SSC. It can replace vendor specific properties like
"nvidia,enable-ext-refclk", "nvidia,enable-srns" and
"rockchip,rx-common-refclk-mode", and drivers keep their default when it
is absent. It also helps discoverability: an endpoint which does not use
the REFCLK of the slot can report Slot Clock Configuration = 0, so that
the host does not enable Common Clock Configuration. Patch 4 does this
for DWC based controllers.

Which value to use depends on which REFCLKs spread (both ends of a Link
use the same value):

  REFCLKs   Host SSC  EP SSC  refclk-mode  SSC setting
  --------  --------  ------  -----------  -------------------
  common    either    -       "common"     host, if it spreads
  separate  no        no      "srns"       -
  separate  yes       no      "sris"       host
  separate  no        yes     "sris"       EP
  separate  yes       yes     "sris"       host and EP

"SSC setting" means assigned-clock-sscs on whichever clock does the
spreading, if its SSC is configurable.

Examples:

  /* Sparrow Hawk: one 9FGV0441 feeds the Root Port and the M.2 slot */
  &pciec0_rp {
          clocks = <&pcie_clk 1>;
          refclk-mode = "common";
  };

  /* ROCK 5B in RC mode, connected to a ROCK 5B in EP mode */
  &pcie3x4 {
          refclk-mode = "srns";
  };

  /* ROCK 5B in EP mode, in a host whose REFCLK uses SSC */
  &pcie3x4_ep {
          refclk-mode = "sris";
  };

  /* Endpoint with an on-board REFCLK that uses SSC */
  &pcie_ep {
          assigned-clocks = <&refclk_gen 0>;
          assigned-clock-sscs = <31500 50 CLK_SSC_DOWN_SPREAD>;
          refclk-mode = "sris";
  };

As in the examples, refclk-mode can be specified in a Root Port node,
or in the host bridge node (like num-lanes), e.g. for RK3588, whose DTs
have no Root Port node (patch 5).

Tested on two ROCK 5Bs, one in RC mode and one in EP mode, using the
overlays from patch 5. For the EP, lspci -vv on the RC showed SlotClk+
in LnkSta and CommClk+ in LnkCtl before this series, i.e. Common Clock
Configuration was enabled although the REFCLKs are separate, and
SlotClk- and CommClk- with this series.

Changes since RFC v2 [6]:
- Add patch 4, which was sent as a reply to RFC v2, as a user of the
  property, like Krzysztof asked for on RFC v1 [7].
- Add patch 5, which sets refclk-mode in the ROCK 5B PCIe overlays.
- Add a table of which refclk-mode to use to the binding descriptions,
  and make it clear that SSC configuration is optional.
- Keep refclk-mode valid in both host bridge and Root Port nodes, which
  was an open question in RFC v2, since e.g. patch 5 uses the host
  bridge node.

Changes since RFC v1:
- Rename ref-clk-mode to refclk-mode (Mani).
- Drop common-clk-ep and common-clk-ep-ssc, and describe the REFCLK
  source and SSC with the clock binding instead (Rob).
- Add the property for Downstream Ports as well (Rob).

[1] https://lore.kernel.org/linux-pci/20250425092012.95418-2-cassel@kernel.org/
[2] https://lore.kernel.org/linux-pci/20251121164920.2008569-1-vincent.guittot@linaro.org/
[3] https://lore.kernel.org/linux-pci/20261129154135.277882-1-marek.vasut+renesas@mailbox.org/
[4] https://lore.kernel.org/linux-pci/20250519145636.GA2090206-robh@kernel.org/
[5] https://lore.kernel.org/linux-pci/20250410204845.GA1027003-robh@kernel.org/
[6] https://lore.kernel.org/linux-pci/20261130225254.204664-5-cassel@kernel.org/
[7] https://lore.kernel.org/linux-pci/51fa853a-61d6-4c8f-8636-80cce90d0a94@kernel.org/

Niklas Cassel (5):
  schemas: pci: bridge: Document the REFCLK supplied to the Link
  schemas: pci-bus-common: Add 'refclk-mode' property
  dt-bindings: PCI: pci-ep: Add refclk-mode property
  PCI: dwc: Clear Slot Clock Configuration for separate REFCLKs
  arm64: dts: rockchip: Set refclk-mode in the ROCK 5B PCIe overlays

 dtschema/schemas/pci/pci-bus-common.yaml                   | 30 ++++
 dtschema/schemas/pci/pci-pci-bridge.yaml                   |  9 ++
 Documentation/devicetree/bindings/pci/pci-ep.yaml          | 33 +++++
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtso   |  1 +
 arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtso |  4 +
 drivers/pci/controller/dwc/pcie-designware-ep.c            | 11 ++
 drivers/pci/controller/dwc/pcie-designware.c               | 48 +++++++
 drivers/pci/controller/dwc/pcie-designware.h               | 14 ++
 8 files changed, 150 insertions(+)

-- 
2.56.1
