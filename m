Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628269;
	b=wBVlNZLbIa99+txMXkb1qS2I5YZfnPMEle/xxZU+30zV0ckWZ3QcthPa9GxVRlcWKBfv
	 8cRg77e2qdnPkS655E6oEcyAj2J8XM90RoyYFCbkSXbtjPfPpxd1o+Y7cq7f29dZSN/8h
	 mvIQXiLIfdwQRklyNRUuUepYq6ioySPvIOBBG72qQmcnM30DSCnX5mvkbUXxZmQhSdANQ
	 ViSu3ShU64RdLYoUrc9RHWf5tzBU2StLFxr6eNcpsrOZNoLDDdwpV/25Ct+dZOX1z7G5m
	 V+XWGVlg7ROqj60HKIp1MmcOcjidXUnI35MuuoRgoLp8+A6aCZekT8akY9ktNjW5mdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628269;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=HOoO8+AHVn3RERPHC+V6e1eItiUnEs99DK6ukAHl81A=;
	b=X1rAOJ/iGLv3aM7OBGFrqOFwEQCKht/0vWLkpCif+xOjaY0NQojn4BSuvyre+FquzoNr
	 We/4tedLEi2YDTfBP7WY3Rfvve1hNrjAEkwjR9AjiC9JdPLQs8N7XTcp8WX1lybfzMSBk
	 22Pic3Ych1Gbj8elzw1MV5qRIFgL5aij0/YTJE/YHi2l4s4DE/ruFH+v5Mtw+rprv0YVi
	 4YacAbVtqgBHCWaFx3/1Ib/mGW2v+UuwopBjt4XcEWkiCnBkAUY5+5sjo0olkvTVeZUQK
	 jYegMKQay2lZsPMQY4oIglvLH9UK8PNVvEGsAY2XEAOa1Lj3yCZic6Z/DBwIRxdExxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phytium.com.cn;
	spf=pass smtp.mailfrom=phytium.com.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1D7B606A683;
	Wed, 30 Dec 2026 10:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D7B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phytium.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytium.com.cn
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwAHfrip4zRr1L4BAA--.2628S2;
	Wed, 30 Dec 2026 18:57:45 +0800 (CST)
Received: from localhost.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwS3Km4zRrDwYQAQ--.50S5;
	Wed, 30 Dec 2026 18:57:44 +0800 (CST)
From: Cui Chao <cuichao1753@phytium.com.cn>
To: Will Deacon <will@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wang Yinfeng <wangyinfeng@phytium.com.cn>
Subject: [PATCH 3/3] PCI: ecam: Allow reusing PCI domains for Phytium host bridges
Date: Wed, 30 Dec 2026 18:57:42 +0800
Message-Id: <6baf20d11c3d2bd92bc41ad5504290997f814949.1798627369.git.cuichao1753@phytium.com.cn>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <cover.1798627369.git.cuichao1753@phytium.com.cn>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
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
X-CM-TRANSID:AQAAf8DwS3Km4zRrDwYQAQ--.50S5
X-CM-SenderInfo: pfxlux1drrlkut6sx5pwlxzhxfrphubq/1tbiAQAFAGs0CkoFAAADsd
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=cuichao175
	3@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoWxKr4xAw15XFW3CFW5Gr13XFb_yoW7Gw4UpF
	WkCry3Cr48JF1UXw45C3WDXF15WFZYkFWUt345G3s2vF1avFyDKrWjgrWIkrnrArWDXFy3
	tFn0va45Kr48JaDanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
	DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
	UUUUU

In some GPU P2P functionality, whether the GPUs
participating in P2P belong to the same PCIe domain is
one of the arbitration criteria. In the existing DT-path
solution, a uniqueness constraint is imposed on the pci
domain of multiple PCIe nodes. This prevents devices
belonging to different PCIe RCs from reusing the same
software domain number. Note that equality at the
software-level pci domain does not equate to the final
P2P arbitration.

Allow PCI domain reuse only for host bridges matched by a
vendor-specific compatible whose DT resources are guaranteed
to be disjoint.

Reasonable resource partitioning does not affect the
global uniqueness of devices. When domains are the same,
as long as the physical resources of two PCIe nodes (RCs)
such as ECAM, bus ranges, mem32, mem64, and IO do not
overlap, (domain, bus) remains globally unique, and the
BDF of all devices is also globally unique.

In addition, the ACPI path directly returns _SEG without
performing a similar uniqueness check. In the ACPI
specification, _SEG is a purely software concept.

Device tree example:

 pcie0: pcie@80000000 {
        compatible = "phytium,ps-pcie-ecam", "pci-host-ecam-generic";
        device_type = "pci";
        #address-cells = <0x3>;
        #size-cells = <0x2>;
        #interrupt-cells = <0x1>;
        reg = <0x0 0x80000000 0x0 0x8000000>;
        linux,pci-domain = <0>;
        bus-range = <0x0 0x7f>;
        ranges = <0x1000000 0x0 0x100000 0x0 0x10000000 0x0 0x100000
                  0x2000000 0x0 0x20000000 0x0 0x20000000 0x0 0x10000000
                  0x43000000 0x200 0x0 0x200 0x0 0x100 0x0>;
 };

 pcie1: pcie@88000000 {
        compatible = "phytium,ps-pcie-ecam", "pci-host-ecam-generic";
        device_type = "pci";
        #address-cells = <0x3>;
        #size-cells = <0x2>;
        #interrupt-cells = <0x1>;
        reg = <0x0 0x88000000 0x0 0x8000000>;
        linux,pci-domain = <0>;
        bus-range = <0x80 0xff>;
        ranges = <0x1000000 0x0 0x200000 0x0 0x10100000 0x0 0x100000
                  0x2000000 0x0 0x30000000 0x0 0x30000000 0x0 0x10000000
                  0x43000000 0x300 0x0 0x300 0x0 0x100 0x0>;
 };

Co-developed-by: Wang Yinfeng <wangyinfeng@phytium.com.cn>
Signed-off-by: Wang Yinfeng <wangyinfeng@phytium.com.cn>
Signed-off-by: Cui Chao <cuichao1753@phytium.com.cn>
---
 drivers/pci/controller/pci-host-generic.c |  3 +++
 drivers/pci/ecam.c                        | 32 +++++++++++++++++++++++
 include/linux/pci-ecam.h                  |  3 +++
 3 files changed, 38 insertions(+)

diff --git a/drivers/pci/controller/pci-host-generic.c b/drivers/pci/controller/pci-host-generic.c
index 9e85c6e9b425..3e063e8b85c5 100644
--- a/drivers/pci/controller/pci-host-generic.c
+++ b/drivers/pci/controller/pci-host-generic.c
@@ -65,6 +65,9 @@ static const struct of_device_id gen_pci_of_match[] = {
 	{ .compatible = "snps,dw-pcie-ecam",
 	  .data = &pci_dw_ecam_bus_ops },
 
+	{ .compatible = "phytium,ps-pcie-ecam",
+	  .data = &pci_domain_reuse_ecam_bus_ops },
+
 	{ },
 };
 MODULE_DEVICE_TABLE(of, gen_pci_of_match);
diff --git a/drivers/pci/ecam.c b/drivers/pci/ecam.c
index a9b3bce2492f..bca3ded8e8a4 100644
--- a/drivers/pci/ecam.c
+++ b/drivers/pci/ecam.c
@@ -11,6 +11,8 @@
 #include <linux/pci-ecam.h>
 #include <linux/slab.h>
 
+#include "pci.h"
+
 /*
  * On 64-bit systems, we do a single ioremap for the whole config space
  * since we have enough virtual address range available.  On 32-bit, we
@@ -221,6 +223,36 @@ const struct pci_ecam_ops pci_generic_cam_ops = {
 };
 EXPORT_SYMBOL_GPL(pci_generic_cam_ops);
 
+static int pci_domain_reuse_ecam_init(struct pci_config_window *cfg)
+{
+	struct pci_host_bridge *bridge;
+	int domain;
+
+	bridge = platform_get_drvdata(to_platform_device(cfg->parent));
+	if (!bridge)
+		return -ENODEV;
+
+	domain = of_get_pci_domain_nr(cfg->parent->of_node);
+	if (domain < 0)
+		return domain;
+
+	bridge->domain_nr = domain;
+
+	return 0;
+}
+
+const struct pci_ecam_ops pci_domain_reuse_ecam_bus_ops = {
+	.init = pci_domain_reuse_ecam_init,
+	.pci_ops = {
+		.add_bus	= pci_ecam_add_bus,
+		.remove_bus	= pci_ecam_remove_bus,
+		.map_bus	= pci_ecam_map_bus,
+		.read		= pci_generic_config_read,
+		.write		= pci_generic_config_write,
+	},
+};
+EXPORT_SYMBOL_GPL(pci_domain_reuse_ecam_bus_ops);
+
 #if defined(CONFIG_ACPI) && defined(CONFIG_PCI_QUIRKS)
 /* ECAM ops for 32-bit access only (non-compliant) */
 const struct pci_ecam_ops pci_32b_ops = {
diff --git a/include/linux/pci-ecam.h b/include/linux/pci-ecam.h
index 044f67ced6ff..9bb3b021e177 100644
--- a/include/linux/pci-ecam.h
+++ b/include/linux/pci-ecam.h
@@ -84,6 +84,9 @@ extern const struct pci_ecam_ops pci_generic_ecam_ops;
 /* default CAM ops */
 extern const struct pci_ecam_ops pci_generic_cam_ops;
 
+/* ECAM ops that allow reusing a fixed DT PCI domain */
+extern const struct pci_ecam_ops pci_domain_reuse_ecam_bus_ops;
+
 #if defined(CONFIG_ACPI) && defined(CONFIG_PCI_QUIRKS)
 extern const struct pci_ecam_ops pci_32b_ops;	/* 32-bit accesses only */
 extern const struct pci_ecam_ops pci_32b_read_ops; /* 32-bit read only */
-- 
2.33.0

