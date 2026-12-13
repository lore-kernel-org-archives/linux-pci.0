Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179282;
	b=XL+OaEXflcepxvK7OTGoY5Hi8ogziYBNqbeVWQeNJOqj/SI4ATW2tRkjBEAIKzVWU3Bi
	 TZFJdN3FAzh3BBVFK+cxCoamRZYPhZggrde1/9laza0Zi3dSEM/hbzk0UPZQ8aCYI62S3
	 RFAyjeuhXJW9yh+lECn6iTjq8eBOtqBEyGubBVHAuXq/1YpuB+RXNLkp53a+1gXr+Wqxf
	 cHR9MLjtFz63pQw0+IWUpFfHHhPFh1kvvbaxCvArEoi1KBKOpkkMFbkD2cIKS20yX/GDE
	 RcoVL9BolFRdPElGmq/s+E4pLw9jF1B1gEoy0NRWbj+f1d1GHx0b+nqW6FAI26UjlfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aPRIIQpDWNUiCFHVzegTNqY03t35C/AmI37THL8LD/0=;
	b=QUuMRoI+uqi6lqjH+zJnmerGO0rcvMDO/gUSBUMu0OaLoZbze3yr9XvvWg1BwSP3PsWj
	 f6gLNk1CkarmXclb4HDEGXyyGG8OCg+2aah04JIBJexn4Ofgc6AH5btHhZr2ahqLJ28pq
	 3m4pi5IZfU1/ya5zhi48xM8vIgeiWwvW4l1hO+ze7j97a97PZYi/iv5LgkXjexlYdGFsL
	 lJiMGCZ2bEgT8yGF8kAWEwbVpJ6ICKA0zNq84Sf523+Q4iyGPkmnjFWEJonfYz7kOP8gl
	 30oLBC24DKdhufuGIDQyZ0nKEaGrEAPXr7zGAoxub/No+qMldSMbSnAc8urkMWkT59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpPUU+IS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D94E606A329;
	Sun, 13 Dec 2026 16:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpPUU+IS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3EC1F0156B;
	Sun, 13 Dec 2026 16:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179281;
	bh=aPRIIQpDWNUiCFHVzegTNqY03t35C/AmI37THL8LD/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fpPUU+ISVLTbWQMYY7bZTtLHz3HCGtwzP4gbBRbwz3AWCsw6vF8wwu3RbQ9QOM9Jw
	 vTsAFRSTywPMekeQWOaI3uTQhodk2NqtC0WiY/yRoslZS35FjJEqORe8tYLSag6e+E
	 W+YFb+O51jWMEivZBsZ9dRDgCbUZabgYMdglmNmJbtSe6A1orz9Ikx63kiE+Pp49fr
	 QPy+mQsyhDuyKuU1r2+mt/MEQNOoT5OjzdxdPS/fS3JMWxvro8enbgorHXHfAk0vf9
	 j1aNwgL1n5lSxDNdsxwuPIOu1eOQMYHa3cMU776HMI2fFoQfqI9Axgao1LHj58O+cx
	 Gwq+n1B4DdKIQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Alyssa Rosenzweig <alyssa@rosenzweig.io>,
	Mark Kettenis <kettenis@openbsd.org>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 09/11] PCI: apple: Remove MSI parent IRQ domain on probe failure
Date: Sun, 13 Dec 2026 16:25:05 +0000
Message-ID: <20261213162627.3282537-10-lee@kernel.org>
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

apple_msi_init() creates a parent MSI IRQ domain with pcie as its
host_data but discards the returned struct irq_domain pointer.  If
pci_host_common_init() fails or defers, devres frees pcie while the
global IRQ domain remains registered with a dangling host_data pointer.

Store the returned MSI parent IRQ domain in struct apple_pcie and remove
it explicitly if pci_host_common_init() fails.

Fixes: 476c41ed4597 ("PCI: apple: Implement MSI support")
Closes: https://sashiko.dev/#/bug/linux-93248aea-1b69-486f-9e9f-a90f7de2b348
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Store msi_domain in struct apple_pcie and call irq_domain_remove()
   only on pci_host_common_init() failure instead of registering a devm
   action, avoiding rmmod UAF on Stable trees predating
   builtin_platform_driver()

 drivers/pci/controller/pcie-apple.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-apple.c b/drivers/pci/controller/pcie-apple.c
index 40c17dbfee99..a99ff0fdef60 100644
--- a/drivers/pci/controller/pcie-apple.c
+++ b/drivers/pci/controller/pcie-apple.c
@@ -185,6 +185,7 @@ struct apple_pcie {
 	struct device		*dev;
 	void __iomem            *base;
 	const struct hw_info	*hw;
+	struct irq_domain	*msi_domain;
 	unsigned long		*bitmap;
 	struct list_head	ports;
 	struct completion	event;
@@ -713,7 +714,9 @@ static int apple_msi_init(struct apple_pcie *pcie)
 		return -ENXIO;
 	}
 
-	if (!msi_create_parent_irq_domain(&info, &apple_msi_parent_ops)) {
+	pcie->msi_domain = msi_create_parent_irq_domain(&info,
+							&apple_msi_parent_ops);
+	if (!pcie->msi_domain) {
 		dev_err(pcie->dev, "failed to create IRQ domain\n");
 		return -ENOMEM;
 	}
@@ -874,7 +877,11 @@ static int apple_pcie_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	return pci_host_common_init(pdev, bridge, &apple_pcie_cfg_ecam_ops);
+	ret = pci_host_common_init(pdev, bridge, &apple_pcie_cfg_ecam_ops);
+	if (ret)
+		irq_domain_remove(pcie->msi_domain);
+
+	return ret;
 }
 
 static const struct of_device_id apple_pcie_of_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

