Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006569;
	b=fg7uR9iOFKzjWYKFjGIcGhlDdF3Sv7TF+j4gZkEzQDBLI0HSu04ls74GzWEWie88euVo
	 RCjyOuCr6/hJCuF6ERhAsFPxdV9ZRMX+CrSUNvhHdjSG1T4F3/cvsyvC+XcPAP8miRz90
	 lor0TyDRhoqcH2hqSzWWSKCilHpdcDmD4dEIKNNW0xCJbe6914pH7V8hr/6sNuDJXMjec
	 d07LSeJVa4Y9wTXpsBAdT0cy8K2dGbMAXL5uxEDZCbDq5RG7YUFy5HDLnhzlkg0lHd4Sy
	 BNlBnxHoClRxvEqjLjOzXBnk5WZGlSpOkSPbIB2khRFCyB5QEhRe0+L7i6M1XkHS+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2twZYRxERvd9us2c7LFjF1ZvBdB281Ei/c7xhg+kpBg=;
	b=zseyDnkJ9AH9e8JYenz0yx2LXBNnFgpmfM26xx9ZHGMFb2F/WYXvse0wkGuiKOj0KD5B
	 xSc0DyioJk/kpH92cQaU0tSE4+PLd2KKdCv5M+YIeK9D9+KFgI7NuoNwH6R11enFU1QmQ
	 kopDyVfLip1X0mPlw6aOwJP25+HatF0YO/11e25wxtDIf/V1qmKMrxDU256UOWuCvmR1y
	 OWTaXokbUVQ9Z5BtJCq1oAccz58rwtcJqv7tT3o9m1UA9+EvnAtLSwHTZHl+7wJcDmzRV
	 iOURj7SHQRgI071NmEiqbLrsSpvyAmKvrGTjfC33bj16kbHTaG5Z3tytSpPvmHAcucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHPtT0XA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41EC606A32F;
	Fri, 11 Dec 2026 16:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHPtT0XA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB2E1F0156B;
	Fri, 11 Dec 2026 16:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006569;
	bh=2twZYRxERvd9us2c7LFjF1ZvBdB281Ei/c7xhg+kpBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BHPtT0XA3GXAe0sPIsdU79GTQaB95jASVBgwo+rsXDEw0SspqpdGXRH7mVLg2KZf0
	 g4HnCDQkXxDR/VhqEcjbK/E3MmGyXfFRmkyZipaCP1lrtmOCz47VKK8K/Cg/dBFboP
	 KX9Zeelcna06SOOHLAMhUBlat7AqFvB7B4bKj+T2hYa4w6ZhbFZGVl/1eYeEl96i3r
	 GvmltDcVsKVKz4vYPhS3qZNonOdRY7FVwzG2wZ0RGMMybkSG6dClemRA1fSLi0CEuX
	 VjomMeFXhboq1a/KjePHw2dUZu7u4ZCicjMs1ZJOGKlpCRSVBwF2cmN4uwK9bm6vqJ
	 y/Fo1qcboZMzg==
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
	Jon Derrick <jonathan.derrick@intel.com>,
	Keith Busch <kbusch@kernel.org>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 12/12] PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()
Date: Fri, 11 Dec 2026 16:26:21 +0000
Message-ID: <20261211162734.32596-13-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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

