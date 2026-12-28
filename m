Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494279;
	b=042sbOv14/Rw63A4NapAS5SbMgpzgy9Ju5BFS7l+3K6TcvRCvNym2OIf7o1D0euQr518
	 Py+sG68YWcU+yLvK9dBLO1U9Wdptt7LuGp3YnrpPomlEGhsG61cQYoIoOxp+6BRBmRxhi
	 YC/FMlgc+ZgUQhNKYZah/U4lroBNRcNUoRg/Xewc1S7vkSPO46hdO+CB/npWC6haEhzDN
	 aUAlAswfUYHlJ2USbuhYlwdMLAggU4YRTpSUOP7lvz9T4tDg6cfti6kkf1OgomqQA9fBp
	 FMmKNdr5XQQJBiM4qR72vXqvsGx4j6l5X/ayVbFrqcFHSiO/B/YfiyeCrdKyKbxib+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494279;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=zMiDEFK5gn2w4Gg05VHzWZBmk1qTzMOn/DCoxAbRRWg=;
	b=lVL/iWWIRZRKHxROfh+UxPpZX2HmKC2al0RjretYy9M0lZBXtM/bc7o6jYXXwXgKV+qS
	 ZE64cOy5chZpTnUUO6cponOdn9yNyCC7QKTJqxGkX+kcIxfA9EpREa/1DqwrwpQu1rNgg
	 Vlxo2VcYW2EJajN8sd3fx4k/+8Gy+Nu5XLaUZkzwto+rI70S978XQCmv2/t6tS8PhHU76
	 3rhWl8N3Y/67SzFkzLnJMRneBkC6/+Ws+S5VQTHTuTKto5pKQuWE64TtnwVHzDfaNvvcm
	 hZynwv01hYnXdeQ+JboANSbG/g9H982mG01I9WMb7b+1+vpgKqlwsNMXikI12JkPaaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKI+d0fh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC111606A68C;
	Mon, 28 Dec 2026 21:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKI+d0fh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8904B1F000DA;
	Mon, 28 Dec 2026 21:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798494279;
	bh=zMiDEFK5gn2w4Gg05VHzWZBmk1qTzMOn/DCoxAbRRWg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RKI+d0fhvCvL8gDkAruwy40U4NFZKE0D9W6LV/ay7a/8KjY1r8KQN/8J8cK5Ebl1V
	 P/QPSI6sgkVVTR/DeYEdXSWh75cZFKS2fuW6sL6yahUfnExYsVl+5PXB8sKfaEdvXT
	 lEQVweb7EPZzOgywEZ6R0+irzuu/04H0svLKDXNxXn2zoCvqouQn5gNdI3IK1OXuh1
	 3EFrngIQ6F4za/2laqREkgtQXUXDcY0Mm7pTMGeZYKz/g88e4CnREQGFvzHENOvCDz
	 lNRhBOZvPR1Bu99jzWPDouz5bB31c1VRzo7nHNX3UJkRej/M0h/de0zmo40a8ygUWH
	 LNuV9ljavZoiA==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 15:44:33 -0600
Subject: [PATCH v3 1/3] PCI/portdrv: Refresh saved state after resuming
 port services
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
Message-Id: <20261228-amd-usb4-rp-no-msi-v3-1-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
X-Mailer: b4 0.16.0

pcie_portdrv_probe() calls pci_save_state() once after registering port
services so that error-recovery paths calling pci_restore_state() (such
as pcie_portdrv_slot_reset() or host->reset_root_port()) restore the
active D0 configuration.

However, during runtime suspend and system suspend, port service drivers
(pciehp, aer, dpc, and pcie_pme) disable their interrupts before the PCI
core calls pci_save_state(). That overwrites the probe-time saved state
with the suspended, interrupt-disabled register values, and portdrv never
refreshes saved state after port services re-enable their interrupts on
resume.

Call pci_save_state() at the end of pcie_port_device_resume() and
pcie_port_device_runtime_resume() when the port is back in D0 so that the
saved state matches the active configuration. This is safe with respect to
state_saved tracking because pci_pm_runtime_suspend() and pci_pm_freeze()
unconditionally clear state_saved, and pci_pm_suspend()/pci_pm_poweroff()
clear it whenever the device is not runtime-suspended.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
 drivers/pci/pcie/portdrv.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dce..97fc7e2402f4c 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -416,7 +416,14 @@ static int pcie_port_device_resume_noirq(struct device *dev)
 static int pcie_port_device_resume(struct device *dev)
 {
 	size_t off = offsetof(struct pcie_port_service_driver, resume);
-	return device_for_each_child(dev, &off, pcie_port_device_iter);
+	struct pci_dev *pdev = to_pci_dev(dev);
+	int ret;
+
+	ret = device_for_each_child(dev, &off, pcie_port_device_iter);
+	if (!ret && pdev->current_state == PCI_D0)
+		pci_save_state(pdev);
+
+	return ret;
 }
 
 /**
@@ -436,7 +443,14 @@ static int pcie_port_device_runtime_suspend(struct device *dev)
 static int pcie_port_device_runtime_resume(struct device *dev)
 {
 	size_t off = offsetof(struct pcie_port_service_driver, runtime_resume);
-	return device_for_each_child(dev, &off, pcie_port_device_iter);
+	struct pci_dev *pdev = to_pci_dev(dev);
+	int ret;
+
+	ret = device_for_each_child(dev, &off, pcie_port_device_iter);
+	if (!ret && pdev->current_state == PCI_D0)
+		pci_save_state(pdev);
+
+	return ret;
 }
 #endif /* PM */
 

-- 
2.53.0

