Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843718;
	b=PixkiW5On2Je1KA6Vuo01z7esIOsbDgVJPWA6iqj8wM04naPeXYk66U9MSJh2M79N8Jk
	 tf0hWGb1mzd4X/+Cjpgy95iZ4qlfADa7wwKGJd9hQdI4P6qpP9eLWT5YKXA6zpR2xVc1q
	 NH3yoI81A6ezRP4FltP/INa2INQDoSuOhYfLuPDIOi1KGt0RIqpaBrFHhc3BNAHcnWPV1
	 besxEmgIW/QbVIcljYeaWtn64PEudguAemIWOwkDgc4LyTaRdktf4rdolK1o21uSKRaoi
	 jhYDL/A5qRCnLZQa7lpolrK3riBMEzTUfj8WXAHX7ea1b0531NUqV2nIY8+7ZbzB5gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/UMUa9D8Ag8SabncFccb4JJeH2sjxAW9s1h3W8lB3cM=;
	b=18Jzoi+2vkWGec+fvAT8e6lX3/rOe5yquFjrwBRpojoMviyPqxEs67kXcsg1UFPTrDaT
	 MWKTexX4FS752+WH9iIPF2Ha7Hn0FYoqRpOgPGpVpED61lvgsgeEhbimRQHf2o7PJPCLi
	 yM10/RewlPgh5Hit+rVrNQoUAeRr4I1KT0KuuWyL3PvJYiT1LwL+ZHhK+SwNDjP7TnR4I
	 XcXuCrosQBoGBxDy4NBcDBS+IgD1vBQO6pWxBIoBhD5KbJrDVkJcTqa8khzjbpMgiyOyf
	 x6wdvS1blAik71lmpZB8sMUUojdbcVa7yvwi95GkKTcushw7Ij2OxqtjpxJeIYj+LpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TPHFyBIL;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C6F606A685
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 19:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C6F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=TPHFyBIL
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so1186497eaf.2
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 11:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796843717; x=1797448517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UMUa9D8Ag8SabncFccb4JJeH2sjxAW9s1h3W8lB3cM=;
        b=TPHFyBILfKuB8F355poFNiGWPhrmnxfHL513tl//M7g1gm9IIu3iyzO64kRzNaWv8b
         a3UuhbPIeOUE2nwqcCXqxCfs8ySFqg5UW+Ia/sGYfrg1Ha9kmNJhVvooJJ4GvPldzccZ
         XumPoERbS8G03JOk1K9jEPTveQFQU0Ajt2q2+e/xzFJgvYAf1CNpXa6DXOKDviGS32oe
         ICu+rVq2NgtkWEYNA19wPudtV19lGJnUggduupX7gFVW87+nEQ6boQg7+LYfPmPujGxm
         VAVSq6S20QPtZJmkURFwLCkMyjKnm+EEawa2BBWntVlsR5RCFFdW/vuqnJa0u+au0cKd
         uWHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843717; x=1797448517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UMUa9D8Ag8SabncFccb4JJeH2sjxAW9s1h3W8lB3cM=;
        b=a6sPvgXoXHZdO/PDs1Y5Kx8kryVe+g/79GEOziWJBgROxwsDlIOSXt/rGyxUw3iO4v
         NJ9GMNkLCeYXiELYXy2ehy6/0jzc2G1cysEKuGR/BODYK5eafqa6xsTDs9+WAuspI0+J
         TCHK/lnurtA0/273g9te/9+CXv8O8qllbxWtkEXKDaBoqu25RFSrHDdFmsAo9qKt8SiS
         Ps56ZQvKIWHxxWnjd4GsHTkOVHIj0WCoBtuw824wwL6uZdyDyOOU53HYluNCR5lURCxc
         Jrf9QsTDVISCvpGSQojT/2slSEOmMvEmJKVQWtoP52SXvd+joxvnmQf0UpwRGHG+W4DR
         qWsg==
X-Forwarded-Encrypted: i=1; AL+hErHpjL9vyw1654M3aMMNB3VwJI3fAe3U4BuN/DL2t7PSvnb8D3zwVUlGlMS39fQFXoFAlVZVqKzGl8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z85bNxbSBngF/+mzjgoYDefhbtIeZUqFnV4ztSLsYXJt+uKGj96
	n2SP4wOboVGiwUA663cTeDz64Qy2HWHxvj3mNiT8UhcRJ8ScZX4oVYe9AGc+cjryx8U=
X-Gm-Gg: AZFdTZfq6QI6afbdPr+4SL6TH+Rk9rh9DRNJzzxBI9NQ/QiS8BrQcsIM8fIqUwKrI45
	zm8+gk2+jIGsSAvL9kFIG5E1kLZ5qwgeY2GgbuYlDG3kavGjDs6wDg5hVZ7KHUNEfu+7gEY8L9K
	n8oXwe2PjqBlME5ovaUPb++VVP2oznN+jyDxH0m8SRwIkLT2rHCgDMM8LpCHdfjHRYDDAXBN5LR
	5tPkEPpTHqewh0h6QoOI41viND7gdE3yTckfeF368ECy5T2e/TCqkJpQSmQ528YilsS583eMo3l
	q7P+AZXfK2syD12VJISom4KQfXFusBsIYX/q6vDJp2VHKklB/Xkh5q0ao/DAbBZMLaz1l2zAH/t
	4Hk73QxaKIFeB+yntdvXG3zcBmCrQjQCl/gyuvFYieH6GQZzXT5XPbS700l9cPGzYj4patk/siX
	KgzzwDGuLSZqyI0LdTZAubr84/KcIdl9GEK2Cdw5HlOs78aTP3sFjVrhfosByO604Imen+hw+gJ
	6t66abinTJ3dWPCKbPURjMYSFfhGpJ6y0ZoEzeaZcdGA/swaMQ0SeYuaSUIVVvY3VfdzznBQcYS
	qwAtaGphKd2J9+YrRQ9pcwWR7n++Kv78hnl0
X-Received: by 2002:a05:6820:a78d:20b0:71a:cdb1:2f9 with SMTP id 006d021491bc7-71c29b8b57fmr2306293eaf.67.1796843716729;
        Wed, 09 Dec 2026 11:15:16 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm2838692a34.24.2026.12.09.11.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:15:16 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrea della Porta <andrea.porta@suse.com>,
	Alexander Stein <alexander.stein@ew.tq-group.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v5 2/2] PCI: of: update PCI function ranges dynamically
Date: Wed,  9 Dec 2026 13:15:05 -0600
Message-ID: <20261209191511.2042230-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209191511.2042230-1-elder@riscstar.com>
References: <20261209191511.2042230-1-elder@riscstar.com>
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

If a PCI function with a devicetree node has a pci-ep-bus subnode,
it must define a ranges property to specify how the endpoint's
BAR addresses map to addresses on the endpoint bus. This mapping
cannot be done statically, because BAR addresses are assigned at
enumeration time.

The PCI_DYNAMIC_OF_NODES Kconfig option enables a devicetree node
for a PCI *bridge* to be created by of_pci_make_dev_node(). It is
also possible to create a devicetree node for a PCI *function*
using a final fixup PCI quirk.

Currently, if of_pci_make_dev_node() finds the device already has
a devicetree node, it leaves it alone. Certain platforms (like
the Toshiba TC9564) have a devicetree node defined for its PCI
functions in advance, and as a result even if the PCI quirk
described above is used, of_pci_make_dev_node() will leave the
devicetree node untouched.

For platforms like this, we want of_pci_make_dev_node() to
generate and apply a devicetree ranges property that incorporates
the dynamically assigned BAR addresses.

This patch modifies of_pci_make_dev_node() so that a PCI device
with a pre-existing devicetree node is not simply ignored. Instead,
if the device is a PCI function (not a bridge), *and* it has a
"pci-ep-bus" child, a new ranges property is generated using the
function's assigned addresses, and the devicetree is updated.

The exception is that if a PCI function's ranges property already
specifies a value (i.e., it's not just "ranges;"), that value
is preserved rather than being updated.

As a result, addresses within a pci-ep-bus are mapped correctly
even when the endpoint's devicetree node is created statically.
This has been verified by Andrea della Porta (with both static
and dynamic ranges properties) on the Raspberry Pi 5 RP1. It has
also been verified by Alexander Stein on an FPGA attached to an
NXP i.MX 8M Plus.

Tested-by: Andrea della Porta <andrea.porta@suse.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 drivers/pci/of.c          | 97 +++++++++++++++++++++++++++++++++++----
 drivers/pci/of_property.c |  2 +-
 drivers/pci/pci.h         |  1 +
 3 files changed, 91 insertions(+), 9 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77b..a21a41877f3b3 100644
--- a/drivers/pci/of.c
+++ b/drivers/pci/of.c
@@ -17,6 +17,9 @@
 #include <linux/of_pci.h>
 #include <linux/platform_device.h>
 #include <linux/pm_wakeirq.h>
+
+#include <asm/byteorder.h>
+
 #include "pci.h"
 
 #ifdef CONFIG_PCI
@@ -742,20 +745,98 @@ void of_pci_remove_node(struct pci_dev *pdev)
 	of_node_put(np);
 }
 
+/* Returns true if the ranges property was added or updated successfully */
+static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
+{
+	struct device_node *np = pci_device_to_OF_node(pdev);
+	struct property *prop;
+	u32 *value;
+	u32 size;
+
+	prop = kzalloc_obj(*prop);
+	if (!prop)
+		return false;
+
+	value = of_pci_build_prop_ranges(pdev, &size);
+	if (!value) {
+		kfree(prop);
+		return false;
+	}
+
+	prop->name = "ranges";
+	prop->length = size * sizeof(u32);
+	prop->value = value;
+
+	/* The property value needs to be in big-endian byte order */
+	while (size--)
+		cpu_to_be32s(value++);
+
+	/* of_update_property() consumes the allocated property */
+	of_update_property(np, prop);
+
+	return true;
+}
+
+/*
+ * Create a devicetree node for a PCI device. If the device is a bridge
+ * and it already has a devicetree node, there's nothing further to do.
+ * If it is a bridge without an existing devicetree node, one is created
+ * dynamically.
+ *
+ * This function can also be called (via PCI quirk) for a PCI endpoint
+ * (function) that implements a PCI endpoint bus. As with a PCI bridge,
+ * if the endpoint has no existing devicetree node, one is created
+ * dynamically. The node will include a ranges property that maps
+ * BAR-relative addresses in the child to the PCI address ranges
+ * assigned to the PCI endpoint BARs.
+ *
+ * If an endpoint already has a devicetree node, and it includes a
+ * "pci-ep-bus" sub-node, its ranges property must still be dynamically
+ * populated so that it can take into account the BAR ranges assigned
+ * during PCI enumeration.
+ */
 void of_pci_make_dev_node(struct pci_dev *pdev)
 {
-	struct device_node *ppnode, *np = NULL;
+	struct device_node *np = pci_device_to_OF_node(pdev);
+	struct device *dev = &pdev->dev;
+	struct device_node *ppnode;
+	struct of_changeset *cset;
 	const char *pci_type;
-	struct of_changeset *cset;
 	const char *name;
 	int ret;
 
-	/*
-	 * If there is already a device tree node linked to this device,
-	 * return immediately.
-	 */
-	if (pci_device_to_OF_node(pdev))
+	/* See if the PCI device already has a devicetree node */
+	if (np) {
+		struct device_node *child;
+		unsigned int rlen = 0;
+
+		/* Nothing further needed for a bridge */
+		if (pci_is_bridge(pdev))
+			return;
+
+		/*
+		 * A ranges property is only needed if the endpoint's
+		 * devicetree node includes a "pci-ep-bus" sub-node.
+		 */
+		child = of_get_child_by_name(np, "pci-ep-bus");
+		if (!child)
+			return;
+		of_node_put(child);
+
+		/* If the ranges property is non-empty, just keep it.*/
+		if (of_get_property(np, "ranges", &rlen) && rlen)
+			return;
+
+		/*
+		 * Otherwise create a ranges property, defining an entry for
+		 * each BAR, and map BAR offsets to the PCI bus address based
+		 * on the BAR's assigned range.
+		 */
+		if (!of_pci_update_endpoint_node_ranges(pdev))
+			dev_err(dev, "failed to update ranges property\n");
+
 		return;
+	}
 
 	/* Check if there is device tree node for parent device */
 	if (!pdev->bus->self)
@@ -794,7 +875,7 @@ void of_pci_make_dev_node(struct pci_dev *pdev)
 
 	np->data = cset;
 
-	ret = device_add_of_node(&pdev->dev, np);
+	ret = device_add_of_node(dev, np);
 	if (ret)
 		goto out_revert_cset;
 
diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index b6495e41d6684..56ed4daf97bb0 100644
--- a/drivers/pci/of_property.c
+++ b/drivers/pci/of_property.c
@@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
  *
  * Caller is responsible for ensuring the returned pointer gets freed.
  */
-static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
+u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
 {
 	bool bridge_device = pci_is_bridge(pdev);
 	struct of_pci_range_entry *entries;
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 75e88e8be9b6e..8865ba80685cb 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1416,6 +1416,7 @@ struct of_changeset;
 #ifdef CONFIG_PCI_DYNAMIC_OF_NODES
 void of_pci_make_dev_node(struct pci_dev *pdev);
 void of_pci_remove_node(struct pci_dev *pdev);
+u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count);
 int of_pci_add_properties(struct pci_dev *pdev, struct of_changeset *ocs,
 			  struct device_node *np);
 void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge);
-- 
2.53.0

