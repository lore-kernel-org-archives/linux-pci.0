Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677168;
	b=FiNbtTxedNDtbFFMDn8vfQEbfawWoEI9f2jfLJt9kZJO73mOiYk3/V0rLAxHgf5WUiwf
	 7Tfrr5ZmhlxVjd/I6+LaYTdNHGbuJWqd2o5AwkHxb0rMT62ZfqsKgnzPtFoFaJI6CuaG2
	 LEb4ID3w2S5EZybKqEmgwpEBSP2Gsvw8zEPf4L5CdCYTk5NftVgnuoXewlePAv8WnswOE
	 9NCK/gFwbP2auPPE0+DBZrCP04BsCsl8p7MyxMAV/vJbyA0zbYlw9Oo9bwk2n32dMc4UN
	 CWgvih9F8ynHVxNsVi7kpP4L289epY5hNKk5Z6V/2bdQYQ90GZ67Acekcq7ZQzh1HeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xpsDDeWT/1iqtflh+chFAwVV7kLXKF6xLVQR9zh2bxY=;
	b=0EU4YS2xBt5Lw4CJNHfQsO9EkveJm0RQcCyPZXC3RQd2YIWpx5Ud5VypYEwxSbR1rAaI
	 +3RSc7GqxvPr/D6rfI00gWs7bTDGpUAMhcoKZCM5Q3NQftrQVwSYcJaIfLSzUEhh0yJdC
	 HbHN4Gd4nK/5d8hEj7X/7StgnmU/cSQfWk2JdHHTGnceqrIM7V1X2pnvfsnI2wmnfGN9N
	 w6+CekDwVYzmA0EMPLfe8KRdrtGRV8EmRL3oL4WhiFBQUZPDY5JUlPeEJmKpJFp1y7TKW
	 ooq4CSQ03wpp+BwX9avptQROFhXrhGqQIKONjGHlUrrHrfG5WU3KPm6otMIpTix9iWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dN2jLwLo;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7879606A33C
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 20:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7879606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dN2jLwLo
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1731257b3a.3
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 12:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677167; x=1797281967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpsDDeWT/1iqtflh+chFAwVV7kLXKF6xLVQR9zh2bxY=;
        b=dN2jLwLoVoIsgbaDCQseutuuYl5L4HRL3Jo/mblF9PAuRuErX5t3uamzJ2JHDRSvEl
         Kns5kMuGXVUPFBRe3rGM22ywtP9MEYZk6Dw0iyQSEiy7hbE8XS4M/JOvpq37/QBYSEW+
         t/nwG6VUd8sD2sxr/mgeH7XPDYKQiczBzZFf5zl6yZk0okNqJrwkgKyHMSCG0V8da83x
         Uvu9ZRsOqusfbmI3hdtabbZTq2cjaieD4GNN+ViqfH32VnQEyHDn4xBnKZJlKNzclEa4
         GBNmz1za/xF3SZYZBYLHz91E1axu3mPPDHmBQGGEKcm1PQEjeU3FUefQFpjORGeenEEr
         3Q6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677167; x=1797281967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpsDDeWT/1iqtflh+chFAwVV7kLXKF6xLVQR9zh2bxY=;
        b=x/jPgiO/ZcDT+BzAkjTKwJhFxTq9ttZSsH2NhH/FQtpJO8oQiYqQhBD77/t91UU5FE
         0YG8joBV+Ck8Xv3mKPxY8EuA1vLDQuRCXf2Ha8/iy4ZpdRvyLaGq8Utpd7hV61WOKyYX
         AGZzM82r+y25wQkIn40YVFWAGA/aEzPGKlloQEQtzSlrTVqemwOA2Ja4FuVeYsjBs88K
         GgolQsvBXzYUXncqfg7t4EpL8zIupikkoc0/Z7lGK2UkNplFxh7fLn81gPoDZTddzRK8
         G68pm6IBNzl4il/FlKi9l4L4VVz3Tfu4hZbPoweMEJ2Jd76tKKo9AJaHwf4T/vuH2yGF
         S11w==
X-Forwarded-Encrypted: i=1; AL+hErEAWZhl3hToMHWgoLonsB75i6aCqy+A2vxfmS+8zH263MVc78YQ6p1QD5bquXz0IQaccS8tREWGxp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMaxtLKn8yfv8OikjoW2zKx+8vhOI4D1tqf03W8fsgqx7YJoyj
	vhdVejN/ahbSfEFvAvs7k24tmFthuYYefU4yL+eeoOZ8sYJoNx6JIWBW
X-Gm-Gg: AZFdTZde5ej8Zvk8bqKIYQiUMk8HxX4cmjxCgtodKtLY9O5ht6uPw2vG8fROS3gvUkX
	icEAk7UGDU77pcY2JC6bzkiJPFjcaIBgOcJYN3mQxvM2G6CMTMKxg/R1l31CSP2NeimHGTeB9k7
	2CEBAkmEJ/NUs4d2ch6I5C66ouF7ZiMXsmt7SIvCTxkvnWbfa5spYkT/6RVHMlPpH8LG/m/UiU4
	PqOb/GH94BlPjF0KDEI3BBfQQO3mII3y2q7t0LHPQfiQXoLBqp81FUwzVLrp0Vl/H+eaa0kOU+w
	jPhPztR2OFn9W9Q99xRf3a5frGVSz5L6SXTEZLrNVs/jN7zjrBRyWrESxq3PR/FEBnLqyo6rb/5
	bMCf/m2kX/0Bd79PfuPx8q5R0uPfo6Q9H1d5fd6qsAuZOyAmSw5meKyU8BIiUCW03YgxjU67LPj
	NcAHjdgVAga1n2lsLgScG21pNf7XJF2am7aZgM9Tj38f+T2KVerIsTcphvTObBtRiJS0jwXTDhS
	P5/lThMHxQT4MnZNFfXClhnjv/utSymCLx+9wFPZQyGe2J6WdB+/1pOx1Yg4nUX9AYes6KXEcXV
	0AWvEE+Vw8sLXOUrQT+HzzFKoSbndlABR09rbplm173QuN2VzhwPmPxX5AjuUPa1h43YBeOSFzb
	CazAjB8to1dx5uFmlfYxDUGdBaubsMlyyeji04P7IDMChP0MX5XrJtiSS2BFxzaljP0OU3sCbsQ
	==
X-Received: by 2002:a17:90b:52d0:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b5e0623fc8mr9611430a91.11.1796677166869;
        Mon, 07 Dec 2026 12:59:26 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd2066asm842106a91.7.2026.12.07.12.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:26 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org,
	kuba@kernel.org,
	bhelgaas@google.com,
	robin.murphy@arm.com,
	saeedm@nvidia.com,
	leonro@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: [PATCH bpf-next 02/12] net: bpf_nic: Let a device reach the arena and nothing else
Date: Mon,  7 Dec 2026 20:58:48 +0000
Message-ID: <20261207205900.4033348-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

The rings and buffers of the driver are in its BPF arena. The driver writes
their DMA addresses into descriptors. The verifier cannot check them. With
a wrong address the card would overwrite kernel memory. Let the IOMMU check
them:

                         +-- page that bpf_nic_dma_map() has mapped
  card ----> IOMMU ------+      -> page of the arena
        DMA address      |
                         +-- any other address
                                -> fault, kernel memory is safe

Add bpf_nic_dma_map(). It maps pages of the arena for the card, until the
next reset. Nothing else maps memory for it.

bpf_nic holds a reference to each mapped page, even if the driver frees
the page. So NAPI can find the page without a lock and put it into an skb.

At the reset a socket can still hold some of these pages. Uncharge them.
Otherwise sockets that nobody reads fill the cgroup of the driver, until
its probe() runs out of memory.

Refuse a card that the IOMMU does not isolate, or for which the platform
has mapped other memory.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 Documentation/networking/bpf_nic.rst |   1 +
 drivers/net/Kconfig                  |   2 +
 drivers/net/Makefile                 |   1 +
 drivers/net/bpf_nic/Kconfig          |  15 +++
 drivers/net/bpf_nic/Makefile         |   3 +
 drivers/net/bpf_nic/dma.c            | 170 +++++++++++++++++++++++++++
 drivers/net/bpf_nic/nic.h            |  33 ++++++
 7 files changed, 225 insertions(+)
 create mode 100644 drivers/net/bpf_nic/Kconfig
 create mode 100644 drivers/net/bpf_nic/Makefile
 create mode 100644 drivers/net/bpf_nic/dma.c
 create mode 100644 drivers/net/bpf_nic/nic.h

diff --git a/Documentation/networking/bpf_nic.rst b/Documentation/networking/bpf_nic.rst
index 0fe41d4e24ce..d85710c87410 100644
--- a/Documentation/networking/bpf_nic.rst
+++ b/Documentation/networking/bpf_nic.rst
@@ -234,3 +234,4 @@ Reference
 =========
 
 .. kernel-doc:: drivers/net/bpf_nic/ops.h
+.. kernel-doc:: drivers/net/bpf_nic/dma.c
diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index ff79c466712d..b812358f9edc 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -507,6 +507,8 @@ source "drivers/net/dsa/Kconfig"
 
 source "drivers/net/ethernet/Kconfig"
 
+source "drivers/net/bpf_nic/Kconfig"
+
 source "drivers/net/fddi/Kconfig"
 
 source "drivers/net/ipa/Kconfig"
diff --git a/drivers/net/Makefile b/drivers/net/Makefile
index 88e4c485d6b2..c90e965a597b 100644
--- a/drivers/net/Makefile
+++ b/drivers/net/Makefile
@@ -52,6 +52,7 @@ ifdef CONFIG_NET_DSA
 obj-y += dsa/
 endif
 obj-$(CONFIG_ETHERNET) += ethernet/
+obj-$(CONFIG_BPF_NIC) += bpf_nic/
 obj-$(CONFIG_FDDI) += fddi/
 obj-$(CONFIG_QCOM_IPA) += ipa/
 obj-$(CONFIG_PLIP) += plip/
diff --git a/drivers/net/bpf_nic/Kconfig b/drivers/net/bpf_nic/Kconfig
new file mode 100644
index 000000000000..1d82f619a4ac
--- /dev/null
+++ b/drivers/net/bpf_nic/Kconfig
@@ -0,0 +1,15 @@
+# SPDX-License-Identifier: GPL-2.0
+config BPF_NIC
+	bool "NIC drivers written in BPF"
+	depends on BPF_SYSCALL && BPF_JIT && DEBUG_INFO_BTF
+	depends on INET && PCI_MSI && IOMMU_DMA && !PREEMPT_RT
+	# To unwind a cancelled program, and to survive a kfunc that faults in
+	# the arena
+	depends on (X86_64 && UNWINDER_ORC) || ARM64_CONTPTE
+	help
+	  Lets a BPF program drive a PCI network card. This makes the kernel
+	  more secure: most bugs in such a driver do not crash it, and a fixed
+	  driver is loaded without a reboot. The card has to be behind an IOMMU
+	  that remaps interrupts.
+
+	  See Documentation/networking/bpf_nic.rst. If unsure, say N.
diff --git a/drivers/net/bpf_nic/Makefile b/drivers/net/bpf_nic/Makefile
new file mode 100644
index 000000000000..d43afc267459
--- /dev/null
+++ b/drivers/net/bpf_nic/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+obj-$(CONFIG_BPF_NIC) += bpf_nic.o
+bpf_nic-y := dma.o
diff --git a/drivers/net/bpf_nic/dma.c b/drivers/net/bpf_nic/dma.c
new file mode 100644
index 000000000000..3458b317f469
--- /dev/null
+++ b/drivers/net/bpf_nic/dma.c
@@ -0,0 +1,170 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The memory that the device can reach. The driver writes DMA addresses into
+ * descriptors, and a bug can make them wrong. A wrong address must not corrupt
+ * the kernel, so the IOMMU maps only pages of the arena:
+ *
+ *   driver:  start of the arena + offset ---+
+ *                                           +--> page of the arena
+ *   device:  dma_base + offset -------------+
+ *
+ *   device:  any other address ----------------> fault in the IOMMU
+ */
+#include <linux/iommu.h>
+#include <linux/memcontrol.h>
+#include <linux/vmalloc.h>
+
+#include "nic.h"
+
+static int bpf_nic_is_other_dev(struct device *dev, void *self)
+{
+	return dev != self;
+}
+
+int bpf_nic_check_isolation(struct pci_dev *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct iommu_group *group;
+	const char *why = NULL;
+
+	group = iommu_group_get(dev);
+	if (!group || !iommu_is_dma_domain(iommu_get_domain_for_dev(dev)))
+		why = "no IOMMU translates its DMA";
+	else if (iommu_group_for_each_dev(group, dev, bpf_nic_is_other_dev))
+		why = "it shares its IOMMU group";
+	else if (dev->iommu->require_direct)
+		why = "the platform has mapped memory for it";
+	else if (!iommu_group_has_isolated_msi(group))
+		why = "its interrupts are not remapped";
+	else if (!device_iommu_capable(dev, IOMMU_CAP_CACHE_COHERENCY))
+		why = "its DMA is not coherent";
+	else if (pdev->ats_enabled)
+		why = "ATS is on, the IOMMU would wait for a hung device";
+	else if (pci_num_vf(pdev))
+		why = "it has VFs";
+	iommu_group_put(group);
+
+	return why ? dev_err_probe(dev, -EPERM, "refused: %s\n", why) : 0;
+}
+
+/*
+ * Returns the offset of @mem in the arena. The verifier makes sure that @mem is
+ * in the 4G of the arena. Check that @mem + @len is too.
+ */
+long bpf_nic_arena_offset(struct bpf_prog_aux *aux, void *mem, u32 len)
+{
+	u64 start = bpf_arena_get_kern_vm_start(aux->arena);
+	u64 offset = (unsigned long)mem - start;
+
+	return offset + len <= SZ_4G ? offset : -EFAULT;
+}
+
+/*
+ * Returns the page that the device can reach at @mem, or NULL. NAPI can use the
+ * page without a reference, since it stays mapped until NAPI is stopped.
+ */
+struct page *bpf_nic_dma_page(struct bpf_nic *nic, void *mem)
+{
+	return xa_load(&nic->dma_pages, PFN_DOWN(mem - READ_ONCE(nic->arena)));
+}
+
+/*
+ * Map one page, and hold a reference to it until it is unmapped. Even if the
+ * driver frees the page, nobody else gets it while the device can write to it.
+ */
+static int bpf_nic_map_page(struct bpf_nic *nic, void *mem, long offset)
+{
+	struct page *page = vmalloc_to_page(mem);
+	int err = -EFAULT;
+
+	if (!page || !get_page_unless_zero(page))
+		return err;
+	/* Another CPU could have freed it before we took the reference */
+	if (vmalloc_to_page(mem) != page)
+		goto err_put;
+
+	err = xa_insert(&nic->dma_pages, PFN_DOWN(offset), NULL, GFP_KERNEL);
+	if (err)
+		goto err_put;
+
+	err = dma_iova_link(&nic->pdev->dev, &nic->iova, page_to_phys(page),
+			    offset, PAGE_SIZE, DMA_BIDIRECTIONAL, 0);
+	if (err)
+		goto err_erase;
+	/* Store the page last: NAPI must not see one that an error path puts */
+	xa_store(&nic->dma_pages, PFN_DOWN(offset), page, GFP_KERNEL);
+	return 0;
+
+err_erase:
+	xa_erase(&nic->dma_pages, PFN_DOWN(offset));
+err_put:
+	put_page(page);
+	return err;
+}
+
+void bpf_nic_dma_unmap_all(struct bpf_nic *nic)
+{
+	static DEFINE_MUTEX(uncharge_lock);	/* devices can share pages */
+	unsigned long index, run = 0;
+	struct page *page;
+
+	/* One IOTLB flush for each run of pages. It is never deferred. */
+	xa_for_each(&nic->dma_pages, index, page) {
+		run++;
+		if (xa_load(&nic->dma_pages, index + 1))
+			continue;
+		dma_iova_unlink(&nic->pdev->dev, &nic->iova,
+				PFN_PHYS(index + 1 - run), PFN_PHYS(run),
+				DMA_BIDIRECTIONAL, 0);
+		run = 0;
+	}
+
+	mutex_lock(&uncharge_lock);
+	xa_for_each(&nic->dma_pages, index, page) {
+		/*
+		 * A socket can still hold this page. Uncharge it, so that the
+		 * cgroup does not pay for it and for the next driver too.
+		 */
+		if (page_ref_count(page) > 2)
+			memcg_kmem_uncharge_page(page, 0);
+		put_page(page);
+	}
+	mutex_unlock(&uncharge_lock);
+	xa_destroy(&nic->dma_pages);
+}
+
+__bpf_kfunc_start_defs();
+
+/**
+ * bpf_nic_dma_map - let the device read and write pages of the arena
+ * @nic: the device
+ * @mem__arena: memory from bpf_arena_alloc_pages()
+ * @size: a multiple of the page size
+ * @aux: implicit argument
+ *
+ * The DMA address is &bpf_nic_hw.dma_base plus the offset in the arena. The
+ * mapping lasts until the next reset.
+ *
+ * Return: 0 or a negative errno.
+ */
+__bpf_kfunc int bpf_nic_dma_map(struct bpf_nic *nic, void *mem__arena, u32 size,
+				struct bpf_prog_aux *aux)
+{
+	long offset = bpf_nic_arena_offset(aux, mem__arena, size);
+	u32 done;
+	int err;
+
+	if (offset < 0 || !size || !PAGE_ALIGNED(offset | size))
+		return -EINVAL;
+
+	WRITE_ONCE(nic->arena, mem__arena - offset);
+	for (done = 0; done < size; done += PAGE_SIZE) {
+		err = bpf_nic_map_page(nic, mem__arena + done, offset + done);
+		if (err)
+			return err;
+		cond_resched();
+	}
+	return dma_iova_sync(&nic->pdev->dev, &nic->iova, offset, size);
+}
+
+__bpf_kfunc_end_defs();
diff --git a/drivers/net/bpf_nic/nic.h b/drivers/net/bpf_nic/nic.h
new file mode 100644
index 000000000000..ff1362f41aca
--- /dev/null
+++ b/drivers/net/bpf_nic/nic.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Internal to the kernel side of bpf_nic. Drivers in BPF include ops.h. */
+#ifndef _BPF_NIC_H
+#define _BPF_NIC_H
+
+#include <linux/bpf.h>
+#include <linux/btf.h>
+#include <linux/dma-mapping.h>
+#include <linux/pci.h>
+#include <linux/xarray.h>
+
+#include "ops.h"
+
+/*
+ * A PCI function with a driver attached, netdev_priv(). Lock order: the device
+ * lock, RTNL, the instance lock of the netdev.
+ */
+struct bpf_nic {
+	struct pci_dev *pdev;
+
+	/* For the ops that can sleep. One of them runs at a time */
+	struct dma_iova_state iova;
+	void *arena;			/* NAPI reads this and @dma_pages */
+	struct xarray dma_pages;
+};
+
+/* dma.c */
+int bpf_nic_check_isolation(struct pci_dev *pdev);
+long bpf_nic_arena_offset(struct bpf_prog_aux *aux, void *mem, u32 len);
+struct page *bpf_nic_dma_page(struct bpf_nic *nic, void *mem);
+void bpf_nic_dma_unmap_all(struct bpf_nic *nic);
+
+#endif /* _BPF_NIC_H */
