Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034001;
	b=NVfLvMr09esqBehoX0+nQTt5NlPblLBU4bwqAswfNq2gPrg1nVWx7QJPoz03clEAkM4i
	 kCu63JQjLhm9WT2BTwRShCyDtCCeDnb575JhLJmVaMgGu4f/BGfopCtxrTr+XOh4AGaW6
	 BaqsVxqzmBfWgmDP4HjnHe8RRrp1sYRwb3NkbcGN2CsMIHhoar787in/Nao0JNJNMeDFk
	 1GtooGyn2y37m+XtEPxqP5bUnkBjDnEfRpQDfEipLqeo3HghL21re28szmFdqNzTVzQLK
	 jgQ8ehZ9d08NYbwOslCMRFSE+hiArOIfIn3S4IOednR+7kE0YhZdxMjbSMZgDTjILXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034001;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=2G7qa6W2x4Ni4MWapPRl8pi/SHO7k2VCbuu6T+rlkcM=;
	b=bpTsrsZBAVIcw5hvnOsFj+5T/PIFgKRyE7x2UVwqNZrYRA7tQXPYEuEfoihS41hqM6R5
	 E6Usz3ursl6JFjrCBax9Vt/HbSyFS8MNDoI4jeT7kyfaT2Rx1OBhXIcaOKlb8PLizn9Zu
	 zEvV0miyHgk+SCx7HlSPFFpaRYC9Cx7OYdqjQkpwXV5rfOtmaqss1IbATVab8bgO6HOde
	 pbO2ym41gIdUeOUNkN2ajkQsZ+GxKhwmpeOpc1Lrqc1Ql8w3kkvznh5EOm/bTDSplEyfS
	 aCgw624MaGuXbajVi/qvUb17vTtVpI9aacsan3ssjjf5gJivlzwiWtr/7x4DWhdHJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLuRgt8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3F5606A684;
	Wed, 23 Dec 2026 13:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLuRgt8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0661F000DB;
	Wed, 23 Dec 2026 13:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034001;
	bh=2G7qa6W2x4Ni4MWapPRl8pi/SHO7k2VCbuu6T+rlkcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BLuRgt8fMz0kFXaz3Oq43rBECtlVmo/cnT18W+UOGGwA+1kj4TvKdcnLoUg2ws8kR
	 GbGEp8chI9rFeNqnsIndsW+GaT4L5EmtNuXmIAYzrQdUh/JzQHn5tujGz0vnqsT7vH
	 a12E/RXcuBANzV2JryadzblLA7cujfHw1KHYUzs5h9BacSguEO9FVkdmUGsWpLvHCC
	 ieHz/NWzwKaUNDccXCOs4hlGBuQpWPsuY6LeDwQPqLphI7dUc/apQow+ZY1ss5Xe7e
	 d4LkUH3O1l7K2y/Xi+WQ4CuPqQ6QgGqMynLCexOpXL4LcY2Tsax8tVaCtWzu3zzal5
	 mdV+0vHOKASDQ==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Wed, 23 Dec 2026 07:53:04 -0600
Subject: [PATCH 2/2] x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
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
Message-Id: <20261223-amd-usb4-rp-no-msi-v1-2-edf94f443358@kernel.org>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>, 
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
X-Mailer: b4 0.16.0

On AMD platforms with integrated USB4 routers, generating a PME MSI while
the tunneled PCIe Root Port is in D3hot can trigger UR/DPC errors. These
Root Ports have no legacy INTx pin (PCI_INTERRUPT_PIN == 0) so MSI must
remain enabled for pciehp, and disabling native PCIe PME permanently would
drop in-band PM_PME from downstream tunneled devices while the Root Port
is in D0.

Add a PCI final fixup for AMD PCIe Root Ports that checks for the ACPI
"usb4-host-interface" property. When present, set no_d3_pme_irq so
pcie_pme disables PMEIE and clears PCI_EXP_RTSTA_PME while suspended, and
clear pme_poll to avoid 1s polling in D3hot before the first ACPI wake.

Reported-by: Freeman Z <SHD-ISAC@outlook.com>
Closes: https://lore.kernel.org/linux-usb/TYCPR01MB1092795BE7AB51121BBAB292496862@TYCPR01MB10927.jpnprd01.prod.outlook.com/
Reported-by: Aico <igotmysoul@gmail.com>
Closes: https://lore.kernel.org/linux-usb/20261219211716.211218-1-igotmysoul@gmail.com/
Reported-by: Marco Sousa <marcomsousa@gmail.com>
Closes: https://lore.kernel.org/linux-usb/CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com/#t
Link: https://github.com/omacom/omarchy-pkgs/pull/5210
Reported-by: "Joe Curzone" <jcurzone@gmail.com>
Closes: https://lore.kernel.org/linux-usb/!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com/#t
Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
I've adde added a number of other bug reports that I think are the same
manifestation of this.  I could be wrong, if it doesn't fix some of them
we might drop them.
---
 arch/x86/pci/fixup.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index 795d81c7a4de4..0bc86ba694083 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -7,6 +7,7 @@
 #include <linux/delay.h>
 #include <linux/dmi.h>
 #include <linux/pci.h>
+#include <linux/property.h>
 #include <linux/suspend.h>
 #include <linux/vgaarb.h>
 #include <asm/amd/node.h>
@@ -1180,3 +1181,29 @@ static void quirk_tuxeo_rp_d3(struct pci_dev *pdev)
 }
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1502, quirk_tuxeo_rp_d3);
 #endif /* CONFIG_SUSPEND */
+
+/*
+ * On AMD platforms with integrated USB4 routers, generating a PME MSI while
+ * the tunneled PCIe Root Port is in D3hot can trigger UR/DPC errors. Keep
+ * native PCIe PME enabled while in D0 so in-band PM_PME from downstream
+ * tunneled devices works, disable the PME interrupt while suspended in D3,
+ * and clear pme_poll since ACPI handles runtime wakeup from D3hot.
+ */
+static void quirk_amd_usb4_rp_no_d3_pme_irq(struct pci_dev *pdev)
+{
+	if (!pci_is_pcie(pdev) || pci_pcie_type(pdev) != PCI_EXP_TYPE_ROOT_PORT)
+		return;
+
+	struct fwnode_handle *fwnode __free(fwnode_handle) =
+		fwnode_find_reference(dev_fwnode(&pdev->dev),
+				      "usb4-host-interface", 0);
+	if (IS_ERR(fwnode))
+		return;
+
+	pdev->no_d3_pme_irq = 1;
+	pdev->pme_poll = false;
+	pci_info(pdev, "Disabling PME IRQ in D3 for USB4 tunneled root port\n");
+}
+DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMD, PCI_ANY_ID,
+			      PCI_CLASS_BRIDGE_PCI, 8,
+			      quirk_amd_usb4_rp_no_d3_pme_irq);

-- 
2.55.0

