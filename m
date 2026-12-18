Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566200;
	b=MvvENkG+Iz/eHfo892SGoczXDdy3HnvToN6no8Ofx6JlVysugsO90gXeHXxeUnNibFE8
	 KRXggLts48MlQcV/agbQM8hd1IELMu7p7Rm9kFkT0dqLmXmHOzqmgUtcg11k5A1/e8FaT
	 YjPZye2T+6rOsqGNz67bc2OsShsinI7+HY1PbgdRgieKVD94Tw3VO5U/QoDmiDMBzYAF2
	 vxebrPJerfwBFKIk/jlklqId8V0joGh1btVxnfG3jQmMvdcIY+20uAZrhzv9Yb2BwEwpS
	 2YQcjhmbB2NkjsTvQi/MoE4FgFHNOAmTeur0s5Pqds8fGJON+WfngPTQG66cEXaU5dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Z39HyumUou4ukGX5U6xkxROBpnzxYmse7T83jJBwjo0=;
	b=V7SSA0vRCqW+uU9lQK/+IcAZEO43uH1uNa7K91MfSuUK8s5Orv8s+o6Yc/5OzPx+X+v7
	 Hud7IxcTI8+lE1bUGnQ10w5gttL6uRTuB3MRPoIqsb75avEnNbHHtVr3OyXXEJKuAZ3Ns
	 ywe5yyuuJ3Xi9psqDNqemIWlle9TIUrXHFUfMc7M4sI1o2F3I+hj2cJLjqCmZGINRj91O
	 te49gv+4hGNLGFVJDje5oN6HXOkGYjlLF4gs6LWRASxnYTJQgduhY78i5K8u8ikWXhmJS
	 geBjygyYfNCLKpZQeW7pRVER/osgu8FBYEm7PptnOq7hmCVTQhInO6QRyBmfvIhz1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WxXsTJzQ;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC98606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WxXsTJzQ
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5735cd94235so1864206b6e.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797566199; x=1798170999; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z39HyumUou4ukGX5U6xkxROBpnzxYmse7T83jJBwjo0=;
        b=WxXsTJzQ6FUv2ouFFdsxs3bn7Tvb3hPO6Dz/06hm55TsA1dXgSwzRZA6RMjuhHbZ2J
         sDUEqvvSzeCfY0Te5V9pXiIT0sppa1XRXtM7aQTbL6IMcdoRtWITUoIYUZfAFq7mmz/Y
         A8+26ESUQqpH5ojrKXVj3nHyyyBtCrTeqwj3oCLxnhfhA91TVJyXFF9EmTUC9gQZom1d
         4N8RTfATb0FME7tyUmJOlWQYRMmr2AZDv5fJLgYfQLJsuBhhjfEmrTX8VFxHaSKMcbij
         bzyTDKgoVePce19PxGwGKRcFYppk8ykOPL+fiBA0eYBEDTOyqi1jRl3qgWph1y+U0z8U
         tbAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566199; x=1798170999;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z39HyumUou4ukGX5U6xkxROBpnzxYmse7T83jJBwjo0=;
        b=V+b6tliksdrXXmM39cZbzhtwL6INFBc9HOWz+x4oeEB5D74sbZMegToqzaeFdDUE2+
         RnUAp7z3livxU71f8MJoZx1ToJXHEA7W4S+Kr+mBGIhPy4jI5RyFbm9zLcbykoSrbdPA
         VwQBy9wMWLmRNGJZt4bI3CpWXrRkrVaBhOgRC6I1Jk2FCuNYYzqMJpZIlZ798QE774B5
         zTAHVegRUPO6wokYPaEJ6L56Z2AKla1mhKgIbOriCwGUiSh4F0nwGJ85h99p+MWtN/d6
         VJ7cKeSrK0MHoOIJliOWL+CSDyrZfhen26qMgHk9LL//bELR0FitRIdkXtB/ycgF8Nwg
         nXfQ==
X-Forwarded-Encrypted: i=1; AL+hErHDCTkl3DOBsl2nD1YkIB2ZDPk1x30pobELtIv1ig3+9py3976xaz/vz3FrJr4obp/vCEpuiagMSek=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL5wbH7wzsfrseV4ToJq/xdreG8mtoDifujkB0ZGj1Ozv8enan
	wIH9fjXtcEThQ0pIFgR1LKTlJ/VCxvT/dOyMmKHHATktmaQbxOcbDK/DVNqcwvq2BsyRHLTgDHS
	/O/yiE6xEiKffovPYjskhldqYZsHIjm539g==
X-Received: from ilbek16-n1.prod.google.com ([2002:a05:6e02:4f10:10b0:54e:9371:e0d7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f07:b0:573:399d:d487 with SMTP id 5614622812f47-583c0cbb995mr799922b6e.65.1797566198899;
 Thu, 17 Dec 2026 19:56:38 -0800 (PST)
Date: Fri, 18 Dec 2026 03:56:38 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218035638.3506594-1-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Fix DPC Control read-modify-write on enable and disable
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Keith Busch <kbusch@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dpc_enable() and dpc_disable() do a read-modify-write of the DPC Control
register (PCIe r7.0 sec 7.9.14.3):

- If the read fails and returns ~0, the write-back sets DPC Software
  Trigger and the enable bits of optional features that software must
  not Set unless they are supported.  In dpc_enable() it also enables
  DPC, so a write that reaches the port triggers DPC immediately.

- DPC Trigger Enable is a 2-bit field in which 01b and 10b both enable
  DPC, but dpc_disable() only clears bit 0.  The kernel only ever writes
  01b, so this matters only if something else, e.g. setpci or firmware,
  changed the field after probe, but in that case DPC stays enabled
  after suspend or driver removal.

Abort without writing DPC Status or DPC Control if DPC Control reads ~0,
warn and return -EIO from dpc_enable() so dpc_probe() fails cleanly
instead of logging DPC as enabled, retaining the threaded IRQ, and
registering a DPC save buffer, and clear the whole Trigger Enable field
on disable.  Have dpc_resume() continue returning 0 so
pcie_port_device_resume() still resumes sibling port services.

Fixes: 26e515713342 ("PCI: Add Downstream Port Containment driver")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Notes:
This patch sits on top of "PCI/DPC: Don't inherit firmware ERR_COR
signaling settings" (https://lore.kernel.org/linux-pci/20261217021529.2588799-2-rathodpriyank@google.com/).

I verified this exact commit in QEMU q35 (pcie-root-port with native port
services, CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_ATOMIC_SLEEP=y) using an
out-of-tree pci_ops proxy and kprobes test module emulating a PCIe DPC
Extended Capability and injecting 0xffff reads on DPC Control:
- dpc_disable() with DPC Control Trigger Enable = 10b (0x000a): clears
  full PCI_EXP_DPC_CTL_EN_MASK (0x000a -> 0x0000), instead of leaving 10b
  (0x0002).
- dpc_disable() with DPC Control reading 0xffff: aborts with 0 DPC
  Control writes, instead of writing back 0xfff6.
- dpc_probe() with DPC Control reading 0xffff: logs the warning, issues 0
  DPC Status/Control writes, fails probe with -EIO, unwinds the pcie-dpc
  IRQ, and skips DPC save-buffer registration, instead of writing 0xfe6d
  and succeeding probe.
- Normal bind/unbind (0x0192 -> 0x0009 -> 0x0000) works unchanged; during
  suspend/resume (pm_test=devices), dpc_resume() with DPC Control reading
  0xffff logs the warning with 0 DPC Status/Control writes and returns 0
  so sibling port services (including pcie_bwctrl after dpc) still
  resume.

 drivers/pci/pcie/dpc.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 3d936615d007..ef2302c1304f 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -447,12 +447,18 @@ void pci_dpc_init(struct pci_dev *pdev)
 	}
 }
 
-static void dpc_enable(struct pcie_device *dev)
+static int dpc_enable(struct pcie_device *dev)
 {
 	struct pci_dev *pdev = dev->port;
 	int dpc = pdev->dpc_cap;
 	u16 ctl;
 
+	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
+	if (PCI_POSSIBLE_ERROR(ctl)) {
+		pci_warn(pdev, "cannot read DPC Control, DPC not enabled\n");
+		return -EIO;
+	}
+
 	/*
 	 * Clear DPC Interrupt Status so we don't get an interrupt for an
 	 * old event when setting DPC Interrupt Enable.
@@ -460,7 +466,6 @@ static void dpc_enable(struct pcie_device *dev)
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_STATUS,
 			      PCI_EXP_DPC_STATUS_INTERRUPT);
 
-	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
 	/*
 	 * DPC events are signaled with DPC interrupts.  Disable ERR_COR
 	 * signaling of DPC and DL_Active events, which firmware may have
@@ -470,6 +475,8 @@ static void dpc_enable(struct pcie_device *dev)
 		 PCI_EXP_DPC_CTL_DL_ACTIVE | PCI_EXP_DPC_CTL_SIG_SFW);
 	ctl |= PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN;
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
+
+	return 0;
 }
 
 static void dpc_disable(struct pcie_device *dev)
@@ -480,7 +487,9 @@ static void dpc_disable(struct pcie_device *dev)
 
 	/* Disable DPC triggering and DPC interrupts */
 	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
-	ctl &= ~(PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN);
+	if (PCI_POSSIBLE_ERROR(ctl))
+		return;
+	ctl &= ~(PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_INT_EN);
 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
 }
 
@@ -501,9 +510,11 @@ static int dpc_probe(struct pcie_device *dev)
 		return status;
 	}
 
-	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
-	dpc_enable(dev);
+	status = dpc_enable(dev);
+	if (status)
+		return status;
 
+	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
 	pci_info(pdev, "enabled with IRQ %d\n", dev->irq);
 	pci_info(pdev, "error containment capabilities: Int Msg #%d, RPExt%c PoisonedTLP%c SwTrigger%c RP PIO Log %d, DL_ActiveErr%c\n",
 		 cap & PCI_EXP_DPC_IRQ, FLAG(cap, PCI_EXP_DPC_CAP_RP_EXT),
@@ -523,6 +534,10 @@ static int dpc_suspend(struct pcie_device *dev)
 
 static int dpc_resume(struct pcie_device *dev)
 {
+	/*
+	 * Ignore dpc_enable() errors so pcie_port_device_resume() still
+	 * resumes sibling port services.
+	 */
 	dpc_enable(dev);
 	return 0;
 }

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
prerequisite-patch-id: 78c41b59f470abdcc787831a851a7b4671dbe2c9
