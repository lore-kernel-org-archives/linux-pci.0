Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006293;
	b=Y5gn17VnWYyBtn1veUcAIilSIxOPn6TSojx+ynzpBT3lvEX0Kf1IqoCyjLtCDhFO6X03
	 fDuWmLZtKqBxcULgCCSfQqnZKCP8YWX54MIGRdl2RRw5lrjpGjonaFWhwvLJwYrvO39fy
	 CV5gPZbnwrI00BC8sdbTIqnY4aQAwj2ZByT99gjkj/GU4JWQw8R6ROPAB8kL71Maopx9X
	 XVg6VOSpVEbKvaxxUgINPofL4DUAZvhhUBZg26X/lmdPXheYVUd17o9egVArg+6uPzYu/
	 Q6CoQdwWpqmvgDVEvplcIm6R1+XY3iifqtwj+Y084TKdtsRWHJ2p2abjrekB1e+hZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006293;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nNv+HvsIyLqbj1Sve53u7KFqdMkVWwxTP2o09AcaLOU=;
	b=bsE5BeRNMtGwJIpK0Qbm/i/noPFBWPYxf50TGJI0Gy2yx1AwToj36yrA1bg/zGaxSADD
	 lGdULWSj7h5jw2yxHeibRyRkABIA8ZX38BrFHUHo63fm45LgETQJB3lmZsVI6bMHogFT6
	 j6bDW8bIpRJJGh62HlU+j8BBNJJxBIJTImlBi+dDVRZ8BzcCqfnBZkdYhrqfMJ9gb3yWE
	 rxBHGIqFoVHX9vzHcZm46pfTssOb+VjNH2IKYcrv7Ztp3fsU4N1HmxbbBdJoMauCCYxre
	 qHcC4yyxB2jW9JlYGV0Nrnl2lzk8ea71ACtInHKdD1WBMCabP8/aq2xZbdoJZJrdssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29755606A31A;
	Wed, 23 Dec 2026 06:11:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026D41F000D9;
	Wed, 23 Dec 2026 06:11:28 +0000 (UTC)
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Nirmal Patel <nirmal.patel@linux.intel.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Jonathan Derrick <jonathan.derrick@linux.dev>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH] PCI: vmd: Do not remove IRQ domains during shutdown
Date: Wed, 23 Dec 2026 11:41:00 +0530
Message-ID: <20261223061100.13255-1-manivannan.sadhasivam@oss.qualcomm.com>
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

Commit b61cf04c49c3 ("PCI: vmd: Reset VMD config register between soft
reboots") intended to just enable MSI remapping during shutdown to
workaround remapping issues with some BIOS versions. But it accidentally
removed the IRQ domains, leading to orphaning the MSI descriptors used by
the PCI client drivers.

So during shutdown, just enable MSI remapping and not remove IRQ domains.

Cc: stable@vger.kernel.org
Cc: Jonathan Derrick <jonathan.derrick@linux.dev>
Cc: Nirmal Patel <nirmal.patel@linux.intel.com>
Fixes: b61cf04c49c3 ("PCI: vmd: Reset VMD config register between soft reboots")
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/pci/controller/vmd.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/vmd.c b/drivers/pci/controller/vmd.c
index 9d97a832785e..8ed90c81e502 100644
--- a/drivers/pci/controller/vmd.c
+++ b/drivers/pci/controller/vmd.c
@@ -1244,7 +1244,12 @@ static void vmd_shutdown(struct pci_dev *dev)
 {
 	struct vmd_dev *vmd = pci_get_drvdata(dev);
 
-	vmd_remove_irq_domain(vmd);
+	/*
+	 * Some production BIOS won't enable remapping between soft reboots.
+	 * Ensure remapping is restored during shutdown/reboot.
+	 */
+	if (!vmd->msix_count)
+		vmd_set_msi_remapping(vmd, true);
 }
 
 #ifdef CONFIG_PM_SLEEP
-- 
2.53.0

