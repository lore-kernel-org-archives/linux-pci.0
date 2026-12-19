Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661790;
	b=2ysWOpU7DBuR1B7864ZqKnsIwQghN+26JQQEQROaFPADPq/VcLb+Trn6m7ZpPsNjWzzU
	 HSTL6QzcAWtFAgymE+B6s40Er2MBZWZB+QLoJZ9fOavdOrDd+lcjMqyZMrh9yDyXnOTPe
	 Xlkc8kLsitprpxKqsEtD6YXFGLHkyr4mVbdA+1uSEIQt8nN/7Bdi92DWfQmqKD4s4XJTY
	 oZ6q6f3ouqQ5ll1y9vHl2crkjpv3Il52NbWtgXtnNUxuvgGmEqXOZMvhvtvFCiS8OQbe/
	 vqmizaGEO9LKG+RS/vbLuuGZkMjO/5djxiMqCZtluSou+sKJ0l23188OLW3/CXnuKBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661790;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c99mots2W1qtYbjGRXISztXQgoebVEHpwWAJ7j05UhE=;
	b=vWG0eOum8lrMD9jdZ5sokE/JkXR88fqAokokLyWtJKlXG5xcvHrNwnYGNKNfyKDmJqav
	 286+gRNia1tMOtch8VPF3f/a5+wj/GqxpSGjmDDzFZ6nPna49CGyk5+tYrxZW2vcdgq8B
	 duQm9p2kb6BGaeEWiS5VgycwDD5IdLk7taby15FRHDTmmMWCRfBmtLZAHsFoskYX/isdd
	 IP+b3AYGgk2o9m5o1nFrAp0qsfuAzfFd/1P1AnmRET1E2cZ3CWyYOryL/uiy6TwoRrX08
	 /skYYqJfUwmwW1Hsg6l07pYT+AseA6vWVeo47fyfgho5P0GLMTyISDrGGC9eAsvAshg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMjexmqG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE13606A32D;
	Sat, 19 Dec 2026 06:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMjexmqG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797661790;
	b=jKkMcpRVfw/zC4fTcQMC7ZhlzX2j0u1/Ie32KhaXxfTk/j1BWq0cSl9BeWkxS4fM9fM9
	 LvjC4a55UkN6MAaaALXVnBmDN9vtj9DhOQUsJn11t9yBo+N0kqHEqBTTMKs3NmGL3rbIm
	 Y25r1u5wMGzyXkIIPgjy0SyI1SyGk3Ly6S4JJTW0xtIOK1YjwdhN1k1HMLt6gZSJ0Lhmc
	 yodIeZW5DCRsemDZoWzW1SAvrHrIx0vucbyus5EyF87VqWVkF/519x3PQv9I7w042d+X7
	 gBo92W/yxtvRFTPYmkUEmo5pwuB/NCldbcPf7QfvJ6wBYAnhAz3piY6245h4+YPaIkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797661790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c99mots2W1qtYbjGRXISztXQgoebVEHpwWAJ7j05UhE=;
	b=uLvCs/LY4cEwTIawyAfzVDP3QK52mfTuyEORwsM1wVlQ89ebKfU3F/AvmbSzn182sMt7
	 q4SL2BaFZKCUAI5zsK9K5x1HPeuxHMjs+1TqyiP6ioMusaj81sko7Tg2WRBBiM6l+Q1EM
	 mn7zOK8/oloh18kxWSEnE3SpKpoIPUUNWGmcCqMLB5YlprqNP2mKIwUlFy23SS8TA9Pbt
	 B6rMnIXDTf56lMvueDtWr8O6n2m4dQ0G7Xcuy1QywvsBtJQBRrWOyccZuRP3ASIG2iF5c
	 k8dZMsOdllm9BmkyJghdtxBRjmFMNTY+07A6Nuyco6Os7Qb8ee8H/lLTQQIjRMYcTmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83D471F000D9;
	Sat, 19 Dec 2026 06:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661790;
	bh=c99mots2W1qtYbjGRXISztXQgoebVEHpwWAJ7j05UhE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JMjexmqGAcS5xRy9ifDdkpn1QprYNSQaxR0gKoJoOivpEhEdFQeSqaWFNHjDvgO86
	 XeXHu8nU7BEfIli/VF24zyQrv2cLDPYkdfY4rxuBHaawHVFsPN/+qB+iO3obsnJ5TL
	 Q7YLYwrVVrvshAV/5FdMr5mt4VU+MN6xuVNLTxRFvX77hadCdvHUsiJFzz67NoZ1oI
	 N4Ig+TTKTG0pBfQl5h5RqbU0idGkQ1GW08b02zKfCDiRoKZnDtZys4gx0hH3R4iVLI
	 +anCtbMvqqDY1uCjArOXzyc79hlbaZDYuzNJ4wkNpNT+vUkGIOacKJgoXyeGKr/Lj4
	 S5vnkBy+3jjZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16B12556F5;
	Sat, 19 Dec 2026 06:29:49 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sat, 19 Dec 2026 06:29:42 +0000
Subject: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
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
Message-Id: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQ5AMBBA0avIrE2iRamriEXLYBZKOiIScXeN5
 Vv8/4BQZBLosgciXSy8hwSVZzCuLiyEPCWDLrRRWln0FR4j40ayBww4n4LekitNQ21tLKTwiDT
 z/U/74X0/NFNKyWQAAAA=
X-Change-ID: 20261219-b4-pci-meson-n-fts-b9ea367e8569
To: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3845; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=qqjujkx2gY1HOiWjW3A0vjKQtmUGw5AzKlZnsTQTNNI=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlqKtH3dv75nW4zVfm4xJTMxZ6Rxvvb/ad9Wq8eKzPh4
 J/tNoeyOkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEtCQZGebOYjv2b7KpUbuW
 mXSkxdobuXWLVivFaJ3iP5s+Oa3oUSAjw6rEO53d2p95DKYzu5jYXt9u5OaQXRsTzujBUX9/+j9
 XBgA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

The driver leaves N_FTS, the number of Fast Training Sequences the Root
Port needs to get out of L0s, at the hardware default of 44.  On
ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
SATA ports, loses the ASM1061 after 2 to 17 rounds, until it gets PERST#.
Since v6.18 the ASPM core turns both states on by default on devicetree
platforms if both ends of the link support them.

More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
maximum, as pcie-dw-rockchip does.

255 FTS take about 2 us at 5 GT/s, but the Root Port advertises an L0s
exit latency of 512 ns to 1 us.  Advertise 2 us to 4 us, which is what
the RK3568 Root Port reports, so that the ASPM core leaves L0s off for an
endpoint that accepts less.  The ASM1061 accepts at most 1 us, so
ODROID-HC4 now runs with L1 only.

Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Igor Velkov <iav@iav.lv>
---
This is the N_FTS change that the cover letter of the meson PCIe suspend
series v3 mentions; it does not depend on that series.

The 1700 rounds with 255 were run with L0s on and the old latency.  With
this patch L0s stays off on ODROID-HC4: 200 rebinds, then 3 s2idle, 5
suspend-to-RAM and 3 hibernation cycles (on top of the suspend series),
no loss and no error in AER.

With L0s on, the Root Port logged a Replay Timer Timeout in every round I
checked, with N_FTS 44, 128, 192 and 255, and with 255 mostly a replay
number rollover too; with L1 alone there was none.  I do not know which
end of the link is at fault.

Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
G12B or AXG board to try it on.  If you have one and see a device drop
off the link with ASPM on, please try this patch.

Yue, which N_FTS does Amlogic recommend for this controller?
---
 drivers/pci/controller/dwc/pci-meson.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index fcfdd032d925..37d3a6780b93 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -287,6 +287,22 @@ static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
 	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
 }
 
+static void meson_set_l0s_exit_latency(struct meson_pcie *mp)
+{
+	struct dw_pcie *pci = &mp->pci;
+	u8 offset = dw_pcie_get_pcie_cap(pci);
+	u32 val;
+
+	dw_pcie_dbi_ro_wr_en(pci);
+
+	/* 2us to 4us: 255 FTS take 2us at 5 GT/s */
+	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
+	FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, 0x6);
+	dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
+
+	dw_pcie_dbi_ro_wr_dis(pci);
+}
+
 static int meson_pcie_start_link(struct dw_pcie *pci)
 {
 	struct meson_pcie *mp = to_meson_pcie(pci);
@@ -346,6 +362,7 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
 	pp->bridge->ops = &meson_pci_ops;
 
 	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
+	meson_set_l0s_exit_latency(mp);
 
 	return 0;
 }
@@ -373,6 +390,9 @@ static int meson_pcie_probe(struct platform_device *pdev)
 	pci = &mp->pci;
 	pci->dev = dev;
 	pci->ops = &dw_pcie_ops;
+	/* With the default N_FTS of 44 the link can drop with L0s and L1 on */
+	pci->n_fts[0] = 255; /* Gen1 */
+	pci->n_fts[1] = 255; /* Gen2 */
 	pci->pp.ops = &meson_pcie_host_ops;
 	pci->num_lanes = 1;
 

---
base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
change-id: 20261219-b4-pci-meson-n-fts-b9ea367e8569

Best regards,
-- 
Igor Velkov <iav@iav.lv>


