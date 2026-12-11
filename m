Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006553;
	b=NgSW4aVLRCJBEWhjjAd4mDVxXVEjrAa/OihNWit3Svf4W3z1V5z/+GWQiOnhypIrtFBN
	 YaPbre0MwiEclrP+wMUhoqciRZrm6cuFODY5F3wg6Ld1OZtV+vEVMxK49jv9tOb9XH/j/
	 Svt2qaTwboX2asYxhQqUCW3F9ftk0S5GYWj8iSp/wb6UotTGL6FIKqs3+dmtWf3Rdx3Lp
	 cz15VXpHECcLoTREr9MbX6pbLvcd+YTYv1mivWgWy2VgBY0tYpaqBX/kJ6vMo/0wm6GCI
	 eyNhHTLzek0ylVbxi6GNJGRvVzt2zZgSbWRdfzxWH9NOVSmpm12mJmRrUYXurFC0ccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fUssgrLUu3zBNkL1d5W8H8jP5HEKBfB1J+EGy2+x3Rk=;
	b=MS5HfmldMdhJZ3rVl/+VHGmaC0CHh2Ll1yN5N+6nfKyAkviM0LuRDCfp7ln9wOv5VAMu
	 G2GOZyoGYuFHpj2XqqfzU7vfuMsAEhtrTBJaOHbd+8dU21MMYjuhv/PjFJmxOpbYuMN4J
	 2W8ZwC6uMBcX4Pg3JTa/h4njrQhCMC/cCri+0GM4gTSIjdr+TtlU0cpa/6UkWC+7s7WGa
	 p/6lvj+beST8eBl06AU0EFv7GqKTkAvOxEYceqPRky+YNMLDBjHRRUrHcfJYVw+7O2ieC
	 QP9xdpNhfICBFyvtQd0GrjcnRt2TJhXEv6qYbAthG/mfY2dRunaU9gfPwZQpYgV/Inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+4LpSUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF4A606A6AC;
	Fri, 11 Dec 2026 16:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+4LpSUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5411F01566;
	Fri, 11 Dec 2026 16:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006553;
	bh=fUssgrLUu3zBNkL1d5W8H8jP5HEKBfB1J+EGy2+x3Rk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a+4LpSUEcJ+WtJ5vom76qT92xgdzgT0S045KFDHH/IlERVc26TYI5vmyh1rnHnlO6
	 qSwmCIjHid9rtG6sPtGkdrG+SZW+5ALZ9ewviayq7FCT82fmYZKk3PErcx5cJxadC/
	 hLN4ExowqvsB5eT5XewHVioqGDT8Vj9r2qBM2cnlOJisBI+jLp8NqkLxJZDYNH4s4d
	 jmSrHj8ny0OSE5Qy+ZSOb/mSd6nQ5K8DpDsSHsGNHyeINxVHVzaP86v2EefS8H1YNf
	 QxCjxFx1K5BIz71PbYcAEI1zb92Fy1FjzID28UGFGii6y/jJIm3fM3lZAeb3234EDM
	 Xarr0fcjHxx/w==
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
Subject: [PATCH 10/12] PCI: apple: Remove MSI parent IRQ domain on probe failure or removal
Date: Fri, 11 Dec 2026 16:26:19 +0000
Message-ID: <20261211162734.32596-11-lee@kernel.org>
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

apple_msi_init() creates a parent MSI IRQ domain with pcie as its
host_data but discards the returned struct irq_domain pointer.  If
pci_host_common_init() fails or defers, devres frees pcie while the
global IRQ domain remains registered with a dangling host_data pointer.

Register a devm_add_action_or_reset() callback to remove the MSI parent
IRQ domain on probe unwind or driver removal.

Fixes: 476c41ed4597 ("PCI: apple: Implement MSI support")
Closes: https://sashiko.dev/#/bug/linux-93248aea-1b69-486f-9e9f-a90f7de2b348
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pci/controller/pcie-apple.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-apple.c b/drivers/pci/controller/pcie-apple.c
index bb6f1e58d68f..043e5b03cbef 100644
--- a/drivers/pci/controller/pcie-apple.c
+++ b/drivers/pci/controller/pcie-apple.c
@@ -678,8 +678,14 @@ static const struct msi_parent_ops apple_msi_parent_ops = {
 	.init_dev_msi_info	= msi_lib_init_dev_msi_info,
 };
 
+static void apple_msi_domain_remove(void *data)
+{
+	irq_domain_remove(data);
+}
+
 static int apple_msi_init(struct apple_pcie *pcie)
 {
+	struct irq_domain *domain;
 	struct fwnode_handle *fwnode = dev_fwnode(pcie->dev);
 	struct irq_domain_info info = {
 		.fwnode		= fwnode,
@@ -713,11 +719,14 @@ static int apple_msi_init(struct apple_pcie *pcie)
 		return -ENXIO;
 	}
 
-	if (!msi_create_parent_irq_domain(&info, &apple_msi_parent_ops)) {
+	domain = msi_create_parent_irq_domain(&info, &apple_msi_parent_ops);
+	if (!domain) {
 		dev_err(pcie->dev, "failed to create IRQ domain\n");
 		return -ENOMEM;
 	}
-	return 0;
+
+	return devm_add_action_or_reset(pcie->dev, apple_msi_domain_remove,
+					domain);
 }
 
 static struct apple_pcie *apple_pcie_lookup(struct device *dev)
-- 
2.56.1.987.g2ec0ab4260-goog

