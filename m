Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494282;
	b=hPyfpY9NB3rGio87Fel8MdWjQ2znsB2ddfo/H4kWYWf9UxaBjmzSb71MIF1QU/VN7OAQ
	 fK5WD9NpwU/JAtveXTdrYeOSGNcVg4Ms1d6fArK9Iqr2+xEveMoNlIw8nP88rHc9h9fPv
	 Z2bxnRoOv5SYVF361yTzlKKnEX/navB9Som+FHH9GNmDnW/8YPn6gjG9NkjreXKysRXPz
	 3t99M/BG3oVyYN9yn2/nttVzq7s8reRKUSNyDtW/1j/rKEkCw8yGxQb9Ou8VBqRN0poX9
	 vKJFq10a84HXYF8mNLDh0r/z7DKLFbXy3DFdfjGdkD18UN+rzhIJfqZPkoMbL7Xp2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494282;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=X5Ulexo+QpMcPPcYlytDQ1C4SoVZ3/cUhyDFixVE6mg=;
	b=Al4+sHvhmREQOHH/cmmwtLNPbT/NjnlZRvT7yem//Pc4LLzh0xinMXGBpMvN97ozG5Ur
	 h7Ne/b7dDvaxGZPoOIYJcJc32DdHnkZ45j0Y6kuITcM0icG5iEz9Cf95a0jA2ZpexKQ3i
	 0Gek5Q3LmsfVJxZeIOmqoTklasvXRWoiqBYv4u3Xy5O7TW5jo1dwPpAqmFBZWGyB8E83h
	 L9xB8MyzNpOTrKIz+CfItVrEUGcT1T2GmVWYrvjYTkS7CFyhxeoTYO54nDs8YctT+FQ2e
	 LhK7KAz8gZwOYXQo9iMwMvENqHLxKAQk7AFd6VphKYru2R7YzRg8pOYR+liy9A0Q75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVbwliEV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D44606A68A;
	Mon, 28 Dec 2026 21:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVbwliEV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047DD1F000DC;
	Mon, 28 Dec 2026 21:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798494282;
	bh=X5Ulexo+QpMcPPcYlytDQ1C4SoVZ3/cUhyDFixVE6mg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iVbwliEVTYiXQBIC7ECRJr8svWHbNuJ2ZBZLxHB/eMpj+ZMDLG+swau0mN50SMHed
	 vecb4Sr1XJLET91WROrJjwkawOYi/1x39tg7iXRNpgXOKcYCLsquTJx/AuZvrAQX/Y
	 +3TUYq53P8Nzft8ya6lTXAOwuU62cbSpCglTAZu1wbRzxXGE3OskHY5h5NfbFRhYQQ
	 GV4dZnpKfc0PmPcVEhMendnKe3DScD03nG9qnwmlTFE+AfIRARl/TK8POrSQXzBOTO
	 EPL8uI7KREPDQ0YHHaQwVBGn4K6PtuLR1EdP9+zHZiyBamaSdzGI7cji62ZAfITD2j
	 lg5XyfIHzuMgQ==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 15:44:35 -0600
Subject: [PATCH v3 3/3] x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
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
Message-Id: <20261228-amd-usb4-rp-no-msi-v3-3-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>, 
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
X-Mailer: b4 0.16.0

On AMD platforms with integrated USB4 routers, the PME for a tunneled
PCIe Root Port is internally shadowed while in D3 and generating a PME MSI
in D3hot returns an Unsupported Request (which can trigger DPC on some
platforms). These Root Ports have no legacy INTx pin (PCI_INTERRUPT_PIN ==
0) so MSI must remain enabled for pciehp, and disabling native PCIe PME
permanently would drop in-band PM_PME from downstream tunneled devices
while the Root Port is in D0.

Add a PCI final fixup for AMD PCIe Root Ports that checks for the ACPI
"usb4-host-interface" property. When present, set no_d3_pme_irq so
pcie_pme disables PMEIE and clears PCI_EXP_RTSTA_PME while suspended, and
clear pme_poll when ACPI wakeup is available to avoid 1s polling in D3hot
before the first ACPI wake.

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
I've added a number of other bug reports that I think are the same
manifestation of this.  I could be wrong, if it doesn't fix some of them
we might drop them.
---
 arch/x86/pci/fixup.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index eb3703e1cdbea..15f4571e6b8b3 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -3,10 +3,12 @@
  * Exceptions for specific devices. Usually work-arounds for fatal design flaws.
  */
 
+#include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/dmi.h>
 #include <linux/pci.h>
+#include <linux/property.h>
 #include <linux/suspend.h>
 #include <linux/vgaarb.h>
 #include <asm/amd/node.h>
@@ -1226,3 +1228,33 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a48, intel_pcie_pme_unreliable);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a49, intel_pcie_pme_unreliable);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a4a, intel_pcie_pme_unreliable);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_INTEL, 0x7a4b, intel_pcie_pme_unreliable);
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
+#ifdef CONFIG_ACPI
+	if (acpi_pm_device_can_wakeup(&pdev->dev) ||
+	    (pdev->bus->bridge && acpi_pm_device_can_wakeup(pdev->bus->bridge)))
+		pdev->pme_poll = false;
+#endif
+	pci_info(pdev, "Disabling PME IRQ in D3 for USB4 tunneled root port\n");
+}
+DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMD, PCI_ANY_ID,
+			      PCI_CLASS_BRIDGE_PCI, 8,
+			      quirk_amd_usb4_rp_no_d3_pme_irq);

-- 
2.53.0

