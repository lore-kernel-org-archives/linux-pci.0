Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035553;
	b=qXyUUQsBFLJnBw63oTbG9XS6rnCV03VSw1gSDefFn6kxpqKiYpUNRTmOVl0WftiQBRTf
	 nQnvm/F18f/OYfYv1/spa9EDiQFHQab5+1HW2X9ltvy6X1iDLzii7EO5TyF/4K8xnq59s
	 xybthvINGhflAofhWcnp8g8broK/dLU/hl757kK6UOwGwIJugI0O66jZAL8U35M80nD5B
	 fnbECoRfVPDZuwMe5QSUFwPJq9+5nxmQZB3t7g7zOXsRFQSQgmn5EqRb+fVsf3LYOM4pR
	 /okl3aIwyxWcELx5vRaJzN7IqSMiqMbMX8sU7lYxksNO78w/Jd7Xb4371qpp7BaTrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jIoSEDTv+heulBtB8+6NrXUWe2BRysxifeG4x53aGEs=;
	b=BhG4PheeZbXQqedM/WXzjW4KPIQ/++jDwFRRaa6rz29h8/NdHQ0Fwsq8jYZfQlXwWFXi
	 8xKE+UD9edzx8cTS//2YyX6W78ltEFHZNhJKhyep2GZ2HoNLIB10lbsOwHp6jK0B4mjp8
	 TyHtdZnSrDLEVhryBhOFUKnt4MH3GICHILRARakmI6ROMugdtzfEya+QfKviac3YmFAYP
	 GybfNYFGnyu8YFu7O30Stng9Eu8LpDaTOWT+DLhvbDmkCxNxZZeCIFFFttUIh+0qoSRza
	 ldgMrmWLRz6Dchk9Cc3l31TOzTRIzVj4kvIuH+Dhz2PTJhA6cxvUMJSdt35DhiqSoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggWFh23U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244A8606A31A;
	Sat, 12 Dec 2026 00:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggWFh23U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78B6A1F00936;
	Sat, 12 Dec 2026 00:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035552;
	bh=jIoSEDTv+heulBtB8+6NrXUWe2BRysxifeG4x53aGEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ggWFh23Urtyru3YYW4zkDGtQWT8uVEBq9Cch7pFfo75BRW8zBTGCtLMefgR2Vhu3/
	 DXx1a8q/YMx1Zl8pT/vPeaggVkhuIco4WnVEN6lOy/tc4FXFibjT57+mhjoVP/V42s
	 M/UOql0wceRPgGVcUelHYfktjAPep2tGDVcXQnWlTDTYiBCMMN7YVmzLYjPPewZYDd
	 U6bG6ayWQ3p1IalKambdtkMKypbdkhRjiYHu2XJTR9t4ZT7H5T9Tsdac48NM8iFsjp
	 WPmLLMNZ6ojzzxgStcBTpTz6KR5RFoCYFud5N01+YX+PLeDVj/L389yPD2AXaopQgH
	 yzVcQEYn7A9hg==
From: Bjorn Helgaas <helgaas@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Imre Kaloz <kaloz@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH v1] ARM: orion5x: convert to pci_assign_unassigned_bus_resources()
Date: Fri, 11 Dec 2026 18:32:27 -0600
Message-ID: <20261212003227.2324216-1-bhelgaas@google.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <14fb7101-30f7-4791-ad26-4d365e66541f@sirena.org.uk>
References: <14fb7101-30f7-4791-ad26-4d365e66541f@sirena.org.uk>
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

The orion5x PCI driver scans the bus and assigns resources using
pci_bus_assign_resources(). That function makes bridge window sizing
disjoint from the assignment phase and is going to be removed.

Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Cc: Arnd Bergmann <arnd@arndb.de>
---
N.B. This fixes a silent conflict between the PCI tree, which removes
pci_bus_assign_resources(), and the soc/arm tree, which adds a new call to
it.  This would need to be mentioned to Linus for the merge window in case
soc/arm is merged before the PCI tree.
---
 arch/arm/mach-orion5x/pci.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-orion5x/pci.c b/arch/arm/mach-orion5x/pci.c
index 2da278b94661..ab5bdba58f7b 100644
--- a/arch/arm/mach-orion5x/pci.c
+++ b/arch/arm/mach-orion5x/pci.c
@@ -1005,7 +1005,7 @@ void pci_common_init(struct hw_pci *hw)
 		/*
 		 * We insert PCI resources into the iomem_resource and
 		 * ioport_resource trees in either pci_bus_claim_resources()
-		 * or pci_bus_assign_resources().
+		 * or pci_assign_unassigned_bus_resources().
 		 */
 		if (pci_has_flag(PCI_PROBE_ONLY)) {
 			pci_bus_claim_resources(bus);
@@ -1013,7 +1013,7 @@ void pci_common_init(struct hw_pci *hw)
 			struct pci_bus *child;
 
 			pci_bus_size_bridges(bus);
-			pci_bus_assign_resources(bus);
+			pci_assign_unassigned_bus_resources(bus);
 
 			list_for_each_entry(child, &bus->children, node)
 				pcie_bus_configure_settings(child);

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

