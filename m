Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744241;
	b=3iBGyeCT1J3EMp3k04wVafNuFDMMKSKLYG0h85H6Y2EHbZ9zNS5ZM9g1hx7i6unJNOfI
	 S5tVAbBvYGhC3kUkBHZjyJE+fQmW9CyIm9RZoOKReX0NjF2820UScz3cU1fnNbsnGGMfX
	 ZfreQA/TQdlSqKKe/+fZ70m6tRBCXu187keN7nwCoicjWcrjoFtuf6ItdHPcgCp0+o2BK
	 qwALYY5FyaRMwJH/b7+JcbNMa+d67yQ5ffjVhxQ0X4Ao6/qKV9AKevMi1JqLGjNU+sdce
	 oi/1jl6MS2b9dQ7m6iIIhA6z0/Ek0Ei8NV2APRufCN18NAt7oM3trFKmfRwvNlh0+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DlO+51m7DtNT72cpucfp5n8JmJ+5+3Njy0s2WN5i6v4=;
	b=vWJEUs1ILtyLxCOzWAVIpmMplhvqXR9dKNYcXLtgfOEF/5KaQ/rzrx5TQThEx2Q1UdLR
	 WVnuOrmyKMNSS65EqPWv016B7tcfuTZpAiWtW8/K+UKOJimo0ZzUilRvpHh60FPtwzDTB
	 yC9uorTy3qeBVIW0/5GgXxBr4vZvg+0EjafhjM7YKp25S2A+Wi+wdRetLG34VG8KjktO2
	 vfFZyLArWY8PVhqqKkDW3Sw6BFZ5T1cUKWaMqpB5fnHRmeNDERVfsYkqfquKAnxZ7P9OT
	 c8pmvUG3Sehvxix9B49kqCDo3vl1cJ104H2Z8WCORhGn8DDKbA4kl+rU38OqHSsJSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5x09hmp;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF755606A330
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 15:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF755606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5x09hmp
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2866239a91.3
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 07:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744240; x=1797349040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlO+51m7DtNT72cpucfp5n8JmJ+5+3Njy0s2WN5i6v4=;
        b=E5x09hmp4wRbjTvw0FD+F8M01hdOB8XUfr2xv++Mg+rbB8VBqKsNmkDWrZVUk79x6d
         TYGNXM+1QGBWRvM02+e/Z+HNu6gFZRe2iBaCmLgDf0hW8kYImi1vPtbYZ/lXx/IEgvi7
         bJQcDkVE1/7Ix/8/hhpsMTcmd7gjZvZRCs/M4fEpiOfWe1INGGqRWxCd7rCYb8WyzPMq
         h663t2IVNrRdK5hZG1T94i7lWsM+2kg9x3+OW5AX/h63YB6q1zCW8rrPeMi9Cx4qpwOC
         EfziyNlu3VfphqJFHqvndZsbue/VYayTjDJUxaF3Uxp5sPYbND89mN2URTEEhIpzgBGt
         uBaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744240; x=1797349040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlO+51m7DtNT72cpucfp5n8JmJ+5+3Njy0s2WN5i6v4=;
        b=QMzTZ2etvTRchng9qS6FLChvpz8IEN+vNlzw9+dfFphNHBNQtmwXg8aRjTcxMS/EGF
         kYENDOW8b4V6M9hgvkb6BMt2fj6DUz1bv6/HFbG/NhD5s0172IxP2sU737AwXHEkPvOs
         rfQ4Q/RDqNorbEg7LbRERAKzHv+Odq2ZoNv6P597zVEclXhLnwKCYrb46sTlEmJCyQKH
         /x6moOnPstjo2CJU8wD23rb0d4mBT/aP09HW9LkFwOei7u+6AkVg5663JiS72IJqlA0M
         A/sEFAqfVE86tLkp/KkpuLwvk2lmk91PO0q1zsdPYstwi96hpUsfPp6jHZv/Xtkq5hhA
         iFNA==
X-Forwarded-Encrypted: i=1; AL+hErF9X+3fm3czBd6IFwJ/45If/2soP4gKgPYG+ykdrTSWBywSJWZMf+Y+K5Jp9CQT2I1gR6znEEfwP3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL21RVpWgxy6wtSL+X3AvTC+lNYqre7wwa8+yHf8W42G9Bw8XJ
	AyEa+4UDomqTHDWXSqLZeKkCEWms7sBCxi+q6XzT5+sVVfUwBCMgWqoH
X-Gm-Gg: AZFdTZcSF/9kMdena3H15gYhyqmqsMJJsv0o4kRwGcxKC3ffkHaJRayLmr2NcOSiqaW
	skB12D9gl67okqTWUKmloRdxg6/dKJZLLYyIpZTomZrHyo8lwUZWaWU1KTDMWELNUX7Mwi1oiLk
	G5Tn5QQiq3GDrP0s0KtOQqsjmp10VUu/nRY/UdfHkRBfrvwNH/+RIbZbLmiXjwP5gfq8p4kzgTu
	tXe+dVJm+qsbK4pq7aWXhz69MC717IIiUbjsi9Rpz32yIVUTGI4yTO8MocdNFkD13MqDzlfZ8jH
	MVWK/mH7kd5bwgWH1ANurri/TuWdyvmI4sX5uqRUXk4+HccaccF6dWxvaIvTdQvdR4AJciLLbVr
	+Ct54vA586VtWxh6V6GXlwOLua+cI8eo+YmU8FHqyAKVgwLbq4lyauUoRl5UxQojeJtTe8bjvvX
	wgJiBFTQbSIlYUyYX9ZfEptcvAVprWCmYLr5aR4Xg0ys4JfetXa/ic+i+YzoQbxR7qT2VM0MURi
	iv83hBEhxZXzYHs2eUIdJvQVbzjMK6p3w3qtkdNxMsQ/kY4JDnmc/Wys5JXtSnDoIhBhkw84F5F
	PgdJf8Wtwx7iE3FSI90+Fhii/jXA7ad2Qi5gIw==
X-Received: by 2002:a17:90b:3901:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b5e06c6053mr13435766a91.65.1796744240093;
        Tue, 08 Dec 2026 07:37:20 -0800 (PST)
Received: from lsgdev.mshome.net ([167.220.232.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm3030175a91.15.2026.12.08.07.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:37:19 -0800 (PST)
From: Tianyu Lan <ltykernel@gmail.com>
X-Google-Original-From: Tianyu Lan <tiala@microsoft.com>
To: bhelgaas@google.com,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org
Cc: Tianyu Lan <tiala@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	mhklinux@outlook.com
Subject: [RFC PATCH 1/1] PCI: hv: Keep MSIX table decrypted in the CoCo VM
Date: Tue,  8 Dec 2026 23:37:07 +0800
Message-ID: <20261208153708.130491-1-tiala@microsoft.com>
X-Mailer: git-send-email 2.53.0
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

MSIX table should be decrypted in the CoCo and hypervisor
may get guest interrupt information to emulate
interrupt deliver.

MSIX table locates in the PCI Bar and these MMIOs are mapped
as decrypted now in the CoCo VM. PCI device with T-Disp support
in CoCo VM may support decrypted MMIO and so the MSIX also may
be mapped as decrypted in the MSI core code.

To keep MSIX table to be mapped as decrypted in T-Disp case, remap
the table in PCI Hyper-V driver and T-Disp capability check will be
added in the future.
---
 drivers/pci/Kconfig                 |  1 +
 drivers/pci/controller/pci-hyperv.c | 66 +++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 0c7408509ba2..afb184043143 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -235,6 +235,7 @@ config PCI_HYPERV
 	depends on ((X86 && X86_64) || ARM64) && HYPERV_VMBUS && PCI_MSI && SYSFS
 	select PCI_HYPERV_INTERFACE
 	select IRQ_MSI_LIB
+	select VMAP_PFN
 	help
 	  The PCI device frontend driver allows the kernel to import arbitrary
 	  PCI devices from a PCI backend to support PCI driver domains.
diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index 824cf27e85e6..0dae582eeee9 100644
--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -52,6 +52,7 @@
 #include <linux/acpi.h>
 #include <linux/sizes.h>
 #include <linux/of_irq.h>
+#include <linux/vmalloc.h>
 #include <asm/mshyperv.h>
 
 /*
@@ -565,6 +566,7 @@ struct hv_pci_dev {
 	 * read it back, for each of the BAR offsets within config space.
 	 */
 	u32 probed_bar[PCI_STD_NUM_BARS];
+	bool msix_remap;
 };
 
 struct hv_pci_compl {
@@ -1879,6 +1881,41 @@ static u32 hv_compose_msi_req_v3(
 	return sizeof(*int_pkt);
 }
 
+static void __iomem *msix_remap(struct pci_dev *dev)
+{
+	resource_size_t phys_addr;
+	u32 table_offset;
+	int nr_entries, i;
+	unsigned long n_pfn, pfn;
+	unsigned long *pfns;
+	u16 control;
+	void *vaddr;
+	u8 bir;
+
+	pci_read_config_word(dev, dev->msix_cap + PCI_MSIX_FLAGS, &control);
+	nr_entries = ((control & PCI_MSIX_FLAGS_QSIZE) + 1);
+
+	pci_read_config_dword(dev, dev->msix_cap + PCI_MSIX_TABLE,
+			      &table_offset);
+	bir = (u8)(table_offset & PCI_MSIX_TABLE_BIR);
+	table_offset &= PCI_MSIX_TABLE_OFFSET;
+
+	phys_addr = pci_resource_start(dev, bir) + table_offset;
+	n_pfn = PFN_UP(nr_entries * PCI_MSIX_ENTRY_SIZE);
+
+	pfns = kvmalloc_array(n_pfn, sizeof(*pfns), GFP_KERNEL);
+	if (!pfns)
+		return ERR_PTR(-ENOMEM);
+
+	for (i = 0, pfn = PFN_DOWN(phys_addr); i < n_pfn; i++, pfn++)
+		pfns[i] = pfn;
+
+	vaddr = vmap_pfn(pfns, n_pfn, pgprot_decrypted(PAGE_KERNEL_IO));
+	kfree(pfns);
+
+	return vaddr;
+}
+
 /**
  * hv_compose_msi_msg() - Supplies a valid MSI address/data
  * @data:	Everything about this MSI
@@ -2126,6 +2163,33 @@ static void hv_compose_msi_msg(struct irq_data *data, struct msi_msg *msg)
 	msg->data = 0;
 }
 
+void hv_pci_msix_prepare_desc(struct irq_domain *domain, msi_alloc_info_t *arg,
+			   struct msi_desc *desc)
+{
+	struct pci_dev *pdev = msi_desc_to_pci_dev(desc);
+	struct hv_pcibus_device *hbus;
+	struct hv_pci_dev *hpdev;
+	void __iomem *base;
+
+	hbus = container_of(pdev->bus->sysdata, struct hv_pcibus_device, sysdata);
+	hpdev = get_pcichild_wslot(hbus, devfn_to_wslot(pdev->devfn));
+
+	/*
+	 * The msix remap should only work in CVM with T-Disp
+	 * and will add such check later.
+	 */
+	if (pdev->msix_enabled && !hpdev->msix_remap) {
+		base  = msix_remap(pdev);
+		if (!base)
+			pr_err("Fail to remap MSIX table.\n");
+		else
+			pdev->msix_base = base;
+		hpdev->msix_remap = true;
+	}
+
+	pci_msix_prepare_desc(domain, arg, desc);
+}
+
 static bool hv_pcie_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
 				      struct irq_domain *real_parent, struct msi_domain_info *info)
 {
@@ -2135,6 +2199,7 @@ static bool hv_pcie_init_dev_msi_info(struct device *dev, struct irq_domain *dom
 		return false;
 
 	info->ops->msi_prepare = hv_msi_prepare;
+	info->ops->prepare_desc = hv_pci_msix_prepare_desc;
 
 	chip->irq_set_affinity = irq_chip_set_affinity_parent;
 	chip->irq_retrigger = irq_chip_retrigger_hierarchy;
@@ -2757,6 +2822,7 @@ static void pci_devices_present_work(struct work_struct *work)
 	spin_lock_irqsave(&hbus->device_list_lock, flags);
 	list_for_each_entry(hpdev, &hbus->children, list_entry) {
 		hpdev->reported_missing = true;
+		hpdev->msix_remap = false;
 	}
 	spin_unlock_irqrestore(&hbus->device_list_lock, flags);
 
-- 
2.53.0

