Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798583757;
	b=WjCkdIjVBHLuwSLKnOOcbuhyH39gRFd+pFTN/LcmUE6rUbejGakpwKe2DlitYQXXqc0m
	 O45a+XSbS6c1hXdqktEUQ9zJQ4X8UYVdzZ2hPqf3a3jUt4Kxr/BY4w5izgFZ1zyBG6r1K
	 YEpwa2LTCUGUugr9lY0xi3T06jGdBDgIZp+e5QeQlUG7jyRCcYcV6ckAT1H8g/LlKj/Qk
	 ZnIBnaz/wb+B+3DmbB3tyYe8U/6pCLe+7tlf9rGom1H86JAkZ2DAQcrQJkHYs0uqxT9n8
	 y42R2HQaU8x4W3nsOIMSk/xMlQwijuCK7NZ1w7yvDOhr9r2UWSGJWZ4lqgJX1jei/0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583757;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iFEuE4tjNREal0JgYwIf+IbCJi0JawQ8/O//ePW6sm8=;
	b=cY3Mk/IoH5qWjp/anpjcDmKtb/c823yR01VVo6+y0Gzw11jtrSFLZwOgITi93Bm8JsjO
	 6NC71ukeep/ruu5tWIiAcFlFfUrKHpL9t8JaLA8WpaILpmxUue29kphSNIPrqICJ2yeEo
	 /VHzo/hT3gpWQb4h1Ccu7opVYXyiBK7DJQO9kEr/Y20L/yVGysynciUHKTtUpKNiNiPiP
	 ESwZUqe6MS55nMrOMosnMwFDlYC+9VVkI0TwX1WqNG8O7QECNasmF539yXU2OSjHn/noi
	 ORt0vfhncUpiYxXJNuXiMqFuepsmHYXHBrdFjC73Xs9nklGjeLfcwGlo+l108Q1/f+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQcgGmvC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997B5606A31F;
	Tue, 29 Dec 2026 22:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQcgGmvC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798583757;
	b=RFGsRNv0AyU6hBQLrLItmNqQYy59q1+26zEvn6wcOl5vIPcCPUe6JuTnzFtnIj7LrXtW
	 PRfhy1jBVIli8BSyvk/zCpvnBo/WE34eBPDsAATSBOCNGItLOK9oJB9tHf1WgIv/V9Bcu
	 xDYvOodTmQhTJ29OlL/uYjRdrn1gS/hbxpvnxF9gr+/INUSo68QSTf0l/eWFydmx7virC
	 JcaLItO4RzuCZpvG0CPK6AivQZTz7eHlv+s+h7KNbKxeCCSyTSU+saXDdARxmvKEEWiEt
	 7l29LQ0Tsdo4pUPx2xgPXcU5tiXZ0HYzfTaFExi3Lm1oVFMfElG78RLz7x3KCQINg3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583757;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iFEuE4tjNREal0JgYwIf+IbCJi0JawQ8/O//ePW6sm8=;
	b=K5VBJFnDAgDpGsQT7PCQdAruLff59gVeY8uGAJKWZBMu/+GwC/Uz2DdlgT0N82H0KCTa
	 /K522hQ4ZTuaVgTd6Yf7PfpEiElwEQNYGO0J/S1d0bcNNK2rX7hRMELB8HPXoO/+7tx7u
	 Qgc2WWgNpvniL71vaWh471MNkO7b3czkM4/O0vB0ln65CsX0O1Et+3bv7nVdVkxE62hcE
	 I9Bc7kiXeDwda02GmiYmACBdg6EpxnVoeFI1HdcEnpDbfaKN6yKH5l0ZnHi/OfGKuDUIl
	 k54Ygup+aIYSCgYFTDSpcfH5V/PUuOmb/UoLx9MrDMEZSopj4tSEVqdQiiXNWuM+GrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC2971F000D9;
	Tue, 29 Dec 2026 22:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583757;
	bh=iFEuE4tjNREal0JgYwIf+IbCJi0JawQ8/O//ePW6sm8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JQcgGmvCBys/fB67JIKSzU8srerjnoLclKoU2XJE3eGzL08TrRASn7Iu3C2IbxbP8
	 Rq2pRMjfkAZeR2CFGfIh2n7IXaTlxi6Y1MhAnG76IxLXJsWX7ESiCDwPNsnEzBhNH0
	 Gqm/ZERJpoQhK1xtiQw8iwUeRaYC/cK4DacKfwn3TtIq5RVGd9kKbOAEBbHWfk/7dU
	 LZLIKUTy6oTvy0y1+Sy9d4/MAuSVqrKA0bBnjfrjKrp66jPY8YXCHw0lUyBb/AXD+z
	 Fo+R2QD+zEkkf4N/t1fn4S392IKzgxGHodh6u4Zo/VgOvvOyHEcBrApZZWYzYukz2a
	 U8p8AQGbiWDxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D47B588EE;
	Tue, 29 Dec 2026 22:35:56 +0000 (UTC)
From: Alexander Sowarka via B4 Relay <devnull+alexander.sowarka.linaro.org@kernel.org>
Date: Tue, 29 Dec 2026 19:35:43 -0300
Subject: [PATCH] PCI: dwc: wait for the MSI status clear before handling
 the interrupt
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
Message-Id: <20261229-dwc-msi-ack-v1-1-f6d9f4a07134@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3ZTyZN3c4kzdxORsXVPzVMukRAtTQ8NUEyWgjoKi1LTMCrBp0bG
 1tQDvVmD7XQAAAA==
X-Change-ID: 20261229-dwc-msi-ack-57e9ba8511e4
To: Jingoo Han <jingoohan1@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Marc Zyngier <maz@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexander Sowarka <alexander.sowarka@linaro.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798583755; l=2260;
 i=alexander.sowarka@linaro.org; s=20261210; h=from:subject:message-id;
 bh=mBswCoqlzDDGmxUacLnuyZ/74homT55grNl9a+7fHYc=;
 b=fL2zlnhInccT9ZFZbHYiJnWJ3oEoooS3x2flaRAq6okbJbvIydoawl3RIX4Jc8loNFJ7xJAEw
 +XwFQRJAFUkDOidXAAMUkSJcHvMpG5lGR1B4PbzdJmI5FVrzk1Chhc5
X-Developer-Key: i=alexander.sowarka@linaro.org; a=ed25519;
 pk=oSYh11wid4qEzMbs6O8yuMq1qKM1+nALtONn8UHAEbA=
X-Endpoint-Received: by B4 Relay for alexander.sowarka@linaro.org/20261210
 with auth_id=1826
X-Original-From: Alexander Sowarka <alexander.sowarka@linaro.org>
Reply-To: alexander.sowarka@linaro.org
Content-Transfer-Encoding: 7bit

From: Alexander Sowarka <alexander.sowarka@linaro.org>

dw_pci_bottom_ack() clears the MSI status bit, but nothing waits for the
write to complete. The device's handler can run before the write reaches
the controller. If the device raises the same MSI again after its handler
has looked for work, the late write clears that MSI as well and it is
lost.

With an NVMe SSD on a Qualcomm SM8550 and the MSI interrupt handled by a
fast core (Cortex-X3), this shows up as

  nvme nvme0: I/O tag 109 (b06d) QID 3 timeout, completion polled

and the request hangs for 30 s. Only the last request before a queue
goes idle is affected, otherwise the next interrupt picks up the
completion.

Read the status register back so that the write has completed before the
device's handler runs.

Fixes: 3f7bb2ec20ce ("PCI: dwc: Move interrupt acking into the proper callback")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Sowarka <alexander.sowarka@linaro.org>
---
Measured on a Qualcomm SM8550 with v6.18. By default its MSI interrupt is
handled by a little core (Cortex-A510), where I could not reproduce the
loss. I saw it after moving the interrupt to a faster core, which needs an
additional patch that is not in mainline. The missing wait is in common
code, so platforms that handle the interrupt on a fast core by default may
be affected without that patch.
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 869a39107a81..d7ac375c3b18 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -155,6 +155,9 @@ static void dw_pci_bottom_ack(struct irq_data *d)
 	bit = d->hwirq % MAX_MSI_IRQS_PER_CTRL;
 
 	dw_pcie_writel_dbi(pci, PCIE_MSI_INTR0_STATUS + res, BIT(bit));
+
+	/* Read back to ensure the clear has landed, or it may drop a new MSI */
+	dw_pcie_readl_dbi(pci, PCIE_MSI_INTR0_STATUS + res);
 }
 
 static struct irq_chip dw_pci_msi_bottom_irq_chip = {

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261229-dwc-msi-ack-57e9ba8511e4

Best regards,
-- 
Alexander Sowarka <alexander.sowarka@linaro.org>


