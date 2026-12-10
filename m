Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944994;
	b=Fv+3LU5iXPlRKR01UfTTZtnd3TsXUkOhePhnZITbAVaB+RAjBq1PQvdpzG041/fhMFEI
	 33DmkpRQxRwpzm7ub/6i5awq5Fnp3N5RfJfBI/7zfwrWIZSFp8jzAqZC02MCVc+Hj22pr
	 7EwBAkpGpuMWObfDBEcfLHEawgFAEdoTuj3roiX4tJGRzyWx9qdbHhJ7jEXZFS53cW0oz
	 6TBe3bLuTHD7O6Ml4Ok0+lufxFMfr78rjfJ6+vnjHZjs+eWk14735xcKAswxFNwuAfC7z
	 vKI0lXL/gPcqgPr6LtAGgwPEPuLGDD/ahjBDNegPD1nR5+gsjAqHkygnW3T+MJ0ocww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v1jhfOHsuJd6fs9UqHpZncdXc96DujAgyPU2DOlCWVQ=;
	b=n04bTrcSsUICHl+veHCsUlUBXL52hWZ+gSmnngJIfWH5ySTOPY9hLI7tKWF0KD/vW11n
	 mfO2kip/scl0NynRdCkA3Ou3N/HKbsCCY76YoXJvvqgvTp63z+/kWqsvbw8dSyapDobMG
	 HnYcPrtEV1k33Q7186esPkm0//E5lCfWrt+Nc03gSt4IRgI2YGRvm7JHTT56JbKKuBH00
	 WH1X/HSnxs7TgcmuX5pclT9TrURURKSZZrXnGExU/IyqTRx+aAbM3abBxqAdbRVQz22SN
	 rTWGx1TJDOW2s9bsyH9iXCDu3ZzH/fXHGASl7upAuZeK8ku2NPrAol0Z7CIwveMZR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXlJNwb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600AD606A697;
	Thu, 10 Dec 2026 23:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXlJNwb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8601F00936;
	Thu, 10 Dec 2026 23:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944994;
	bh=v1jhfOHsuJd6fs9UqHpZncdXc96DujAgyPU2DOlCWVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UXlJNwb1xr2/vnUFDinK6RRntmPJ3yIGmzwgeFjZUg9IZ2UkiNFT+9TEE5UGIinH2
	 u0N/+Qlu8oHfrYuF4t2bYWUdA0lMaUMPvPvh+HuzjwMBkswYv2q3PbWRs8dBk3IBOe
	 Wx+w9wImOKM+OMnNl6WhGZup0pSv+bu1bHuDirWcn7PDGIMqGImT671ZCCmOJ0VLp0
	 eDYqVQDpLlLaNc54KU641TQJPJs8zblRgfummbxPKHxp8tGh9Yr7E6Q0ipBPgcyu30
	 oGoYF3vt/zkmezK0PePWeYO8U6LcZTGPOiK1bt6U+ICm64B1lepE7S9s6kCOCqSGV/
	 Z40PA4FNFHnRA==
From: Bjorn Helgaas <helgaas@kernel.org>
To: linux-pci@vger.kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Leon Romanovsky <leonro@nvidia.com>,
	Hans Zhang <18255117159@163.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH v1 3/3] PCI/ASPM: Rename pcie_aspm_sanity_check() to pcie_allow_aspm()
Date: Thu, 10 Dec 2026 17:22:56 -0600
Message-ID: <20261210232256.2020426-4-bhelgaas@google.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210232256.2020426-1-bhelgaas@google.com>
References: <20261210232256.2020426-1-bhelgaas@google.com>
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

Rename pcie_aspm_sanity_check() to pcie_allow_aspm() for clarity (boolean
and sense is reversed), and replace "blacklist" with "allow_aspm".
No functional change intended.

Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/aspm.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..e7988ab30932 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -375,7 +375,7 @@ static void pcie_set_clkpm(struct pcie_link_state *link, int enable)
 	pcie_set_clkpm_nocheck(link, enable);
 }
 
-static void pcie_clkpm_cap_init(struct pcie_link_state *link, int blacklist)
+static void pcie_clkpm_cap_init(struct pcie_link_state *link, bool allow_aspm)
 {
 	int capable = 1, enabled = 1;
 	u32 reg32;
@@ -398,7 +398,7 @@ static void pcie_clkpm_cap_init(struct pcie_link_state *link, int blacklist)
 	link->clkpm_enabled = enabled;
 	link->clkpm_default = enabled;
 	link->clkpm_capable = capable;
-	link->clkpm_disable = blacklist ? 1 : 0;
+	link->clkpm_disable = allow_aspm ? 0 : 1;
 }
 
 /*
@@ -931,14 +931,14 @@ static void pcie_aspm_override_default_link_state(struct pcie_link_state *link)
 	}
 }
 
-static void pcie_aspm_cap_init(struct pcie_link_state *link, int blacklist)
+static void pcie_aspm_cap_init(struct pcie_link_state *link, bool allow_aspm)
 {
 	struct pci_dev *child = link->downstream, *parent = link->pdev;
 	struct pci_dev *fn;
 	u16 parent_lnkctl, child_lnkctl;
 	struct pci_bus *linkbus = parent->subordinate;
 
-	if (blacklist) {
+	if (!allow_aspm) {
 		/* Set enabled/disable so that we will disable ASPM later */
 		link->aspm_enabled = PCIE_LINK_STATE_ASPM_ALL;
 		link->aspm_disable = PCIE_LINK_STATE_ASPM_ALL;
@@ -1126,7 +1126,7 @@ static void free_link_state(struct pcie_link_state *link)
 	kfree(link);
 }
 
-static int pcie_aspm_sanity_check(struct pci_dev *pdev)
+static bool pcie_allow_aspm(struct pci_dev *pdev)
 {
 	struct pci_dev *child;
 	u32 reg32;
@@ -1137,7 +1137,7 @@ static int pcie_aspm_sanity_check(struct pci_dev *pdev)
 	 */
 	list_for_each_entry(child, &pdev->subordinate->devices, bus_list) {
 		if (!pci_is_pcie(child))
-			return -EINVAL;
+			return false;
 
 		/*
 		 * If ASPM is disabled then we're not going to change
@@ -1155,10 +1155,10 @@ static int pcie_aspm_sanity_check(struct pci_dev *pdev)
 		pcie_capability_read_dword(child, PCI_EXP_DEVCAP, &reg32);
 		if (!(reg32 & PCI_EXP_DEVCAP_RBER) && !aspm_force) {
 			pci_info(child, "disabling ASPM on pre-1.1 PCIe device.  You can enable it with 'pcie_aspm=force'\n");
-			return -EINVAL;
+			return false;
 		}
 	}
-	return 0;
+	return true;
 }
 
 static struct pcie_link_state *alloc_pcie_link_state(struct pci_dev *pdev)
@@ -1218,7 +1218,7 @@ static void pcie_aspm_update_sysfs_visibility(struct pci_dev *pdev)
 void pcie_aspm_init_link_state(struct pci_dev *pdev)
 {
 	struct pcie_link_state *link;
-	int blacklist = !!pcie_aspm_sanity_check(pdev);
+	bool allow_aspm = pcie_allow_aspm(pdev);
 
 	if (!aspm_support_enabled)
 		return;
@@ -1252,10 +1252,10 @@ void pcie_aspm_init_link_state(struct pci_dev *pdev)
 	 * upstream links also because capable state of them can be
 	 * update through pcie_aspm_cap_init().
 	 */
-	pcie_aspm_cap_init(link, blacklist);
+	pcie_aspm_cap_init(link, allow_aspm);
 
 	/* Setup initial Clock PM state */
-	pcie_clkpm_cap_init(link, blacklist);
+	pcie_clkpm_cap_init(link, allow_aspm);
 
 	/*
 	 * At this stage drivers haven't had an opportunity to change the
-- 
2.53.0

