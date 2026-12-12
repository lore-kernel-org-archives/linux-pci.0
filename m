Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797063593;
	b=03z6Ccq/+Lt1aHzfdTuSyWiAz7N9nSQiheq3Aipvcl//8VdpZcJ+R4QtPltgwaNr3FSz
	 NSl+5umpoJRCSRceqTkzmdhSfwDkfMg8tnG7a9CSPEesPgXw+Uvfmd+yFnjMnyRvTKLJa
	 FgIZLj7gVj9huA+EU9RFHyqs2rH6qY9vfzwSE1a9Eb726SmKZdWDzTakjrn8x6lc6sz2K
	 JgIqxfBq7EjKK2oFaq4uZf4Emw1ZjnKKY8X67PtF7LbIEimgoHu/AJwCYfw+E6Wa220rM
	 EQB8N3hgyuk3d7uty4sh46u5BX51O2DG0DRwfOi2Beg+GKLH9swGZ5iagJM4RSXpahA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063593;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WgIPpn6cb52ejDq+/dMazlB6NFQJOc+Eq7u5NZ21au8=;
	b=NTzjYL2J1vpciHCEGv7t9iQjfzH1lLBmJ+iygsFnNeiDoRLoC2tshMhB1OdDLEm/XqhX
	 m6/YVDG3q580pYCjYKh0e/dN5m56XFWnaSo47xnwqL1/Fl41D0HZwsw3Tk4LymElGGtOz
	 B6TQoT7/3M2GO+mK/mcHIe3FYITa6guklJjBUTEtdCVsPoBWuofldY7FUDMvkr5FO4HK9
	 tPZotC1iy/j5fPRJ+aZakJqdMThee1xio9La5W7UiF3D0EZqpTmW9i2O5HfpEGpxHe0F8
	 hrSvgtxPJk4DNzMoMay30Lktk5biLzX+IJHDX3ZKxbxq0LAcjnQ2vIj9dcCMr3qc8aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReDLqapc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2ED606A32F;
	Sat, 12 Dec 2026 08:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReDLqapc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063592;
	b=BUmgfZcEZ68Cwwh0Y8FSah/fmbUybuTe6n5EvlWGgVxikofalRJOnkbLVHXhtXHbtB/K
	 DL3GA2M7VEe6oi+1+KwflWI5eNz+nVm5SiQeHoTe+Ift9JOctx1u++uozGsFP+RJDmCtp
	 RxvECOi7Y73sPxG3e69/yhLUC/TOsw8OQMY0czIRvJ+GTr24FjCnbgd358HsSbRziWV73
	 VjZ+u9Gr/GpzH6e55TjCKLyuRK9/TeZ5OsmLLEtyJ9yDv1/oQnpc5f6LRZY2Bl6yUnIzE
	 PTDVK+7KtPTthxmlTK3lNJhwOO3go00ocbLvxbTFlKWO/1vZyIAx2us7xyNT8NndUBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063592;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WgIPpn6cb52ejDq+/dMazlB6NFQJOc+Eq7u5NZ21au8=;
	b=LVcx1mVJN4dGxUVVYEwb/EsfOo98fwXl/Fy47EpWmnusvBMhs6l5hDmUw9s6W9hk7Azv
	 RtkXl59fFcgB3to4va2+cHVf+D67P+htMF03Fk0Hgb4f6t2YyZnBc33ybSgRNngWNNhoR
	 G+6m/WxzOUI5pkYx/LYSiMwlT+OyG7uaD1q6O1a+d2xr1wXcnee2HyZmrKenaheKfmMXo
	 nuK/WfZGobwCXzI/w1Stc+Jms0i28WZXyDUH41kL+Vxp2sj00NkDGWrEprDxrmMcqyumw
	 TFa0pmByrvLG/TV4cECI9i//63cqFtq6WdcrNa5a9XAoLwcuMa8rS3rwadEzs7ub6Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 60A391F00936;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063592;
	bh=WgIPpn6cb52ejDq+/dMazlB6NFQJOc+Eq7u5NZ21au8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ReDLqapc/oMFpmLG2a14vqynvXvgBV8q3JuKkiwVwOCd8PVte3HfqFy228JKf6ZnY
	 cXV4XELsLHetZUYOppmgqVDU2KxwPkrhxnYIBwTaxGgYPTEEAnKK0RY5XlKHxfQd7y
	 jwwrzoO+rzDH1tPSEFV/e+okbrsnWRrnJgBongIw0NviYKAeJCddi/L7ubn2mHzWdx
	 ToAwnIRfmnXtrw0BVZ9Q9AhdOPY4vFYl0oJLJH9OvjuxmHYHiNSNAsx7sID3mAhCoD
	 pEfZhXwhLjN5Sjs1XWyAUJHvZmPmbNKfsyTDSUFQMMd8ouwGZL6s/1B130yZh4cCfD
	 H3aE7q9PzfL4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B367F52D3B;
	Sat, 12 Dec 2026 08:19:50 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v5 0/7] PCI: cortina: Add CS7542 PCIe host and PHY support
Date: Sat, 12 Dec 2026 11:19:48 +0300
Message-Id: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzW7CMAwA4FdBPpPJcZM05cR7TDs0jguZoEUNq
 zahvvtSdoCBtqN/Psv2BbKMSTJsVhcYZUo5DX0J7HoFp1G69Hmtvb79xPkjvAufSwagZPYpn4f
 x64onvfQBITmtqVLBKM61NaROnERNWqEyHMUS6mjQbHfHNh1eeDjCMnyi/zkV3lnftA1HDNI98
 uqe10+8Kjygq31t2brYPnJz44T2iZvCXUSNOpDX4dfyc/G8b/udqBSXz/x1A5GRyjbsXeNhnr8
 BIag+8XsBAAA=
X-Change-ID: 20261123-b4-cs7542-pcie-224e359c8698
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=3476;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=KwmdSAJDVvrsM8MVtugb5lRSTNbPmZ8H7rtaY9fQaUo=;
 b=CVRW66iAc/kNNIiUtNQGPOuIeHZ4TFIxI9bkQC19vLx0wklrJBTDFw9o34qw3wrXnB2sJi8DU
 JX0MxFQkxtoCVunv/vHRzr0Dd27NlnzuxLu+cSQP0uwAaOX4E3IsFpp
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

This series adds the Snow Bush SerDes PHY and the DesignWare PCIe
host driver used on the Securifi Almond+. The first two patches
export the common MSI dispatcher and let a host explicitly reuse a
live link when registering a new Root Port bus.

On this board both Wi-Fi cards share PERST# with the USB controller
on the third port. Retraining a Wi-Fi link on host rebind can leave
the card inaccessible. Resetting all three endpoints also disrupts
USB storage. The new host driver keeps the two Wi-Fi links active
when their buses are removed. A rebind recreates the windows and
interrupt domains and checks for a live link before scanning.

Changes in v5
- Limit the binding to one Root Port and reject extra properties.
- Make the examples independent of local clock and reset headers.
- Use the reset framework for the shared endpoint reset.
- Mask the application sources before requesting the parent IRQ.
  Synchronize dispatch before releasing the MSI domain and free the
  parent IRQ before disposing of the INTx mappings.
- Use level handling for INTx and leave disabled assertions latched
  until the child can service them.
- Reject nonzero Root Port devfn values and arm Link Down after
  initial training.

The series applies to v7.4-rc6 without board DTS changes. The test
kernel also included local clock and reset providers. The reduced
clock v7 series does not supply the three PCIe gates. Their parents
are still under investigation, so board enablement remains separate.

ARM builds and DT binding checks passed. In a RAM boot on Almond+
I unbound and rebound the two Wi-Fi hosts individually and then
removed both before binding them in turn. Both radios scanned again.
All twelve passive scans on ath9k saw networks and INTx activity.
The xHCI controller on PCIe2 stayed bound throughout 167 direct reads
with matching checksums and continuing MSI activity.

OpenAI Codex helped review the v4 feedback, draft the driver and
binding changes, prepare this message and run the board tests.

Link to v4: https://lore.kernel.org/all/20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com/

---
Fil Dunsky (7):
      PCI: dwc: Export the multiplexed MSI interrupt handler
      PCI: dwc: Allow a host to reuse a configured link
      dt-bindings: phy: Describe CS7542 Snow Bush SerDes
      phy: Add CS7542 PCIe SerDes support
      dt-bindings: PCI: Describe the CS7542 host controller
      PCI: cs7542: Add CS7542 PCIe host support
      MAINTAINERS: Add CS7542 PCIe support

 .../bindings/pci/cortina,cs7542-pcie.yaml          |  165 +++
 .../bindings/phy/cortina,cs7542-serdes.yaml        |   67 ++
 MAINTAINERS                                        |   10 +
 drivers/pci/controller/dwc/Kconfig                 |   12 +
 drivers/pci/controller/dwc/Makefile                |    1 +
 drivers/pci/controller/dwc/pcie-cs7542.c           | 1098 ++++++++++++++++++++
 drivers/pci/controller/dwc/pcie-designware-host.c  |   27 +-
 drivers/pci/controller/dwc/pcie-designware.h       |    2 +
 drivers/phy/Kconfig                                |   11 +
 drivers/phy/Makefile                               |    2 +
 drivers/phy/phy-cs7542-pcie.c                      |  237 +++++
 11 files changed, 1624 insertions(+), 8 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261123-b4-cs7542-pcie-224e359c8698

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


