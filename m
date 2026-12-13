Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179298;
	b=vkN8A8r7+JpeoUuEjoIOFZXkCZvll76wt83pbnbktm8jV4DBWC6PxlJZj7/8g+qhEDCe
	 1u+x/ApPUR6Q1kuKJ9gmFGHvT+rEjCmY9eC33jNPkhBzOKhclqZiq8awsc35g6N9harr4
	 cUfI67HQaHW0V+ezeGcsJSWVpF8UrjcFSZIxP801TKTQuZCkiX/bXOT+MD/zwIkS2tAKJ
	 iRYyn63XKsJO77wXF4LeyabsaHMeO7gUrky1cczVimDzQNilk8fuMvtJDKyPJPkrQGTHT
	 2nXZq+U9Eu1iU1zjhLtD6+c64BcIKXsWCzHCGqAEiMRFdQ6aYbFAwn7u+n4D2UaUhow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x5PFbR407n5QcLBLfZHCuK2CAa/I8TV6r5goz3pwTCQ=;
	b=sLcOGmFPJT1ns2L6rXdH8JpV6kVyeX5qoWtI8gEIVcpCbUS4oaSGO51DDoZry8r/eflF
	 TLszMHOIb8IFi+q221ZTniSEmckIfvxVDuSVtStXsKiLM5iUhN0ubDKvAU++nzwQ37QYG
	 5Lx9bdtsNnMP1z45ndr8qkk9FZLRVjZYde6I9eYWDc9feqeoPN8KRCD3ZOm1MPR999SEI
	 HOzYnAF+I11hf8v28blZBbHXW72l6RdUcA2LhOf+EnikPPwh2mvrfWNwamjZs0lgOlOQ0
	 ZJ+z0CD9bamL2JLWOuM3hJYrOiCWV3KOT2vBCG+t/+VewdwOlN04Z5iqyHGphPa1QkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0F1+VRs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338B8606A32F;
	Sun, 13 Dec 2026 16:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0F1+VRs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9635C1F00936;
	Sun, 13 Dec 2026 16:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179297;
	bh=x5PFbR407n5QcLBLfZHCuK2CAa/I8TV6r5goz3pwTCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X0F1+VRsT7kkss5MhzlrYho4Ggawbcydju0Erv1CJ9oKgrT2Wd4eMeP/9porvuUs+
	 bQU9jHB5eppvUjV+KMeDuWuwOjeqPUgfb1GJntjDf9KRJxoo2XIf8JAPhpiDS7xu8J
	 Z2iKC2bcnAWBT3Pg2tc0WH8aorhlaBFEqu3j0dTMB92nInapbcQAj1+JWUfHv7H4HN
	 yCMqR07sh5vQgw7wfBfTdWG5NMaCdqjcUbi2c5cTobV3TtDC2bX3YAKY15yEbtSjsO
	 pZU+hk2yTZTpgEt5j7/4aU8z6Yq2r7WKbbrnuYmXGAJavODm3oukD3OCJ79TR5YvPT
	 7hlOYGUz8bgaA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Szymon Durawa <szymon.durawa@linux.intel.com>,
	Keith Busch <kbusch@kernel.org>,
	Jon Derrick <jonathan.derrick@intel.com>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 11/11] PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()
Date: Sun, 13 Dec 2026 16:25:07 +0000
Message-ID: <20261213162627.3282537-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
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

vmd_remove() calls vmd_cleanup_srcu() before devres frees the MSI-X
interrupt handlers registered with devm_request_irq().  An interrupt
arriving in this window executes vmd_irq() and calls srcu_read_lock()
on a destroyed SRCU struct.

Track active MSI-X IRQ registrations with irq_enabled and introduce a
vmd_free_irqs() helper shared by vmd_remove() and vmd_suspend() so
MSI-X IRQs are freed before vmd_cleanup_srcu() without double-freeing
after suspend or a partial resume.

Fixes: 3906b91844d6 ("PCI: vmd: Use SRCU as a local RCU to prevent delaying global RCU")
Closes: https://sashiko.dev/#/bug/linux-fc67af2e-429b-4075-8d1a-95b31b1b851c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/vmd.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/vmd.c b/drivers/pci/controller/vmd.c
index d322697a88c3..77274f426a49 100644
--- a/drivers/pci/controller/vmd.c
+++ b/drivers/pci/controller/vmd.c
@@ -207,6 +207,7 @@ static void __iomem *vmd_cfg_addr(struct vmd_dev *vmd, struct pci_bus *bus,
  * @virq:	The underlying VMD Linux interrupt number
  * @vmd:	back pointer to the owning VMD device; serializes the MTL016
  *		flush read against other config space access.
+ * @irq_enabled:	true while the MSI-X vector has an active IRQ handler.
  */
 struct vmd_irq_list {
 	struct list_head	irq_list;
@@ -214,6 +215,7 @@ struct vmd_irq_list {
 	unsigned int		count;
 	unsigned int		virq;
 	struct vmd_dev		*vmd;
+	bool			irq_enabled;
 };
 
 struct vmd_dev {
@@ -1007,6 +1009,7 @@ static int vmd_alloc_irqs(struct vmd_dev *vmd)
 				       vmd->name, &vmd->irqs[i]);
 		if (err)
 			return err;
+		vmd->irqs[i].irq_enabled = true;
 	}
 
 	return 0;
@@ -1674,6 +1677,17 @@ static void vmd_cleanup_srcu(struct vmd_dev *vmd)
 		cleanup_srcu_struct(&vmd->irqs[i].srcu);
 }
 
+static void vmd_free_irqs(struct vmd_dev *vmd)
+{
+	for (int i = 0; i < vmd->msix_count; i++) {
+		if (vmd->irqs[i].irq_enabled) {
+			devm_free_irq(&vmd->dev->dev, vmd->irqs[i].virq,
+				      &vmd->irqs[i]);
+			vmd->irqs[i].irq_enabled = false;
+		}
+	}
+}
+
 static void vmd_remove(struct pci_dev *dev)
 {
 	struct vmd_dev *vmd = pci_get_drvdata(dev);
@@ -1689,6 +1703,7 @@ static void vmd_remove(struct pci_dev *dev)
 		pci_bus_release_emul_domain_nr(vmd->sysdata[VMD_BUS_1].domain);
 	}
 
+	vmd_free_irqs(vmd);
 	vmd_cleanup_srcu(vmd);
 	vmd_detach_resources(vmd);
 	vmd_remove_irq_domain(vmd);
@@ -1708,10 +1723,8 @@ static int vmd_suspend(struct device *dev)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
 	struct vmd_dev *vmd = pci_get_drvdata(pdev);
-	int i;
 
-	for (i = 0; i < vmd->msix_count; i++)
-		devm_free_irq(dev, vmd->irqs[i].virq, &vmd->irqs[i]);
+	vmd_free_irqs(vmd);
 
 	return 0;
 }
@@ -1730,6 +1743,7 @@ static int vmd_resume(struct device *dev)
 				       vmd->name, &vmd->irqs[i]);
 		if (err)
 			return err;
+		vmd->irqs[i].irq_enabled = true;
 	}
 
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

