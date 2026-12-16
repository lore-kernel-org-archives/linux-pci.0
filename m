Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454551;
	b=qD4QQeFmaY5ZyMuFooFsTfQ4oaE63L5XlfKaXpV+BMmPRFU3y2y90plblX82Vh4/Ghis
	 TP0Zle0DGaVLBJ5DCaOHwe0Gc0v14Hyop/7XCaRUlQS5XSp75JDWRkKNeu2GGxTOZnoyw
	 DLvIs3oBZT8dETYQPJk3pljSHbco9VoLialcT3JQB9pv6nX0Q4IUFBEoLvBUYznrbSKFc
	 WSVuAdywlS0njct3EGrUan1BS98jePYYxu5mhzpDeK1MgAD16wc75SzQB6qGsAPluZMlG
	 KFF0UAtHnGnB/ZGALWIyyYkaGpUobwZgZjf8/HwcHb65LXvx9eLv/SVBl6+Dv0fLToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ibk8qELkhqsiKNwqJyeeuIZsKVeEJhL5wnrKmL178oQ=;
	b=T35Bq+8FclnaLm25fA3TzAAoyX1wkGtT+ZGN5eUowNTR3PzfH+UKh3a4SBdczk3gFzD8
	 mxIsi4m4Df8571o2oT5vMK4o/mBkbSQdHmIxFh9COspO40nt2bbvrbI7HvrckzgFZ4xDG
	 TJZjzWUVlBxXq7ztiA/4/rEJojmFUVg5NYTBHkfgZK89WzNCYBk8joarD4mRXikl2pxL1
	 hXx/4U/UBv3p3fV0+Q8NlkBQEL6ja1W55HHe8ryz8wn6nHPyowVYE5U/6Pzxe9JjKpxUL
	 ZdoIWJAlqgkRZHU93ypyCooYsEJOYs70c5g316UMbta0e/PYuBSQd5uJMw9/wq6QW8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="uLQ/YiSD";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53451606A691
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53451606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uLQ/YiSD
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-864d8135184so1403883a34.2
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797454550; x=1798059350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ibk8qELkhqsiKNwqJyeeuIZsKVeEJhL5wnrKmL178oQ=;
        b=uLQ/YiSDi6itRkYxCcf28kF4RHgYKCeroJNUqOtvD55JtRVdZNV3lD9K+Gfizd7owY
         QIwohHpA1CzVzpGyGkFl+bVfRl00sRkAcRtLH/jjlByD41y0fehlF06DGEDhMWKYI7D5
         P1bfK8Nf0FxX62zqhVRp4Lw1kqHvwaqg6TMgeltkEBHxGtC9HoqTr2bmPe2NjQTv9qFJ
         CVrfsFHBWjPYaS0XP/fDoUyIqiOgB6gpacJi4B58G30CRHeAatJD1h78vECy3S6uzM2n
         rCdVQPYYQLsI6ZvtboIOlGGjGc2f+MWqCilvZ+SEb2zXL7poYIbt0EFADtvlvRtUmwQT
         2Q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454550; x=1798059350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ibk8qELkhqsiKNwqJyeeuIZsKVeEJhL5wnrKmL178oQ=;
        b=IJnWBNujObZeDSZJ+uiXDB2n6FgmveUl4ReW8gehyp/ekLVnwgokokK1YS9HqrpiPO
         Wx0VCllfWDugb5fWkJrrSBp5RNJ3/dLiqSJF7ow7LUNuHR9byzA730z/75mtGMq6b5Cx
         YWkUumUspdi3WZjbyzO+rnFrmKGNmrX71raXvyva8FAijd+UsmrqUBVA/GBY8BL94JzM
         /EcYK8LW6Sn/htZOSE8d+1ifr5brHy2KEqSbeq6uEQJ+SfUUnhEjHa1s1FrFVWRlh1uA
         zvovkdEJCUQpAThP2CJPApXimcRBIHl7spytvHFXVa8ZT4oyn0fcMEd7cnxw6pOvzGAK
         t4hg==
X-Forwarded-Encrypted: i=1; AL+hErHVL2BtE934sFv5L/5H3SPRl7Na8G3GqZqjaYt/EtdeY8WLAjAYh9NSunGTmQ2bWZyyMTKGl6fqHyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjdwXzpHnFHSAHFK3xETvUTSS7JD/7e43/QlKjHX0/X+CmZcjC
	orT7l+r3mOFfsIRNfswxOT+31UI5bNA3TlMZLEPHH7gGDuKOss1h/NzlWgDx49Uc/0w=
X-Gm-Gg: AZFdTZftIpqGIMBYbCzOVrcJi7Qh/r5jktaN4rriGu9Y7KSaVSGkvlrFtQ8H8CLfuTH
	e5580P2XWCVBiH1Dpdzke2wEmVXs3LbfSh1my4Qx+MhVDwIlZy4P4nkQYUGuWHJYkS+vDD0/I0K
	AtLotSqWq9hShbMSh1xYDJ3SyPRS0WD+dpUam9q1oi5ITRaY/QHXmU/5U9hg3Cq66CYxIL8IGYy
	zg59d084irrgwCPocvgCWLq0rXlLSCp+1NVBvVWHmWrAxzLsbJqtxL+3OLoqcq0xII8DgyK3gd0
	/w7LAI5zp6BiI4ERVocCW7G1jx6eU0mZFaq4IiCxsvJKIgk8mLWuc7wtAt3LUH4M053BjL1JS6e
	yJEaERq1QqEi5JASdh6bzQOJebb2Ux9hud8x44pWUVxe0U2L1QfneCjhu4/qoI/5PJWvr4FdoVK
	/HK91T67OxtdM71cRT2x87aWQiwS+AY4XU9QrWzUq8gQlE2Dka0VcGx9SvonQNU18wxujlN3jF0
	INkqJer+r3irOIj0YxlnYCDpspIO/T7b9e+iumQrijv5BV8QrpHnMhkU6/9T32hX/JTJxqf4PWj
	04KIH/ypJ0dd2FPPVhSNldLGa8Y9BLCJ1UACMqPRa2XaqlqAQO4olefrpQ==
X-Received: by 2002:a05:6830:82ee:b0:862:a0ce:f554 with SMTP id 46e09a7af769-866196bcf88mr3366506a34.9.1797454550246;
        Wed, 16 Dec 2026 12:55:50 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm6724332a34.2.2026.12.16.12.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:55:50 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	andrea.porta@suse.com,
	alexander.stein@ew.tq-group.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v6 2/2] PCI: of: update PCI function ranges dynamically
Date: Wed, 16 Dec 2026 14:55:43 -0600
Message-ID: <20261216205544.2437831-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216205544.2437831-1-elder@riscstar.com>
References: <20261216205544.2437831-1-elder@riscstar.com>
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
v6: - of_pci_make_dev_node() now unconditionally updates the ranges property
      for a pre-existing PCI function node with a "pci-ep-bus" sub-node
    - of_pci_update_endpoint_node_ranges() now properly frees the value
      and property structure on error.

 drivers/pci/of.c          | 99 +++++++++++++++++++++++++++++++++++----
 drivers/pci/of_property.c |  2 +-
 drivers/pci/pci.h         |  1 +
 3 files changed, 93 insertions(+), 9 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77b..48d2d249af8c9 100644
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
@@ -742,20 +745,100 @@ void of_pci_remove_node(struct pci_dev *pdev)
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
+	if (!value)
+		goto err_free_prop;
+
+	prop->name = kstrdup("ranges", GFP_KERNEL);
+	if (!prop->name)
+		goto err_free_value;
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
+
+err_free_value:
+	kfree(value);
+err_free_prop:
+	kfree(prop);
+
+	return false;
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
@@ -794,7 +877,7 @@ void of_pci_make_dev_node(struct pci_dev *pdev)
 
 	np->data = cset;
 
-	ret = device_add_of_node(&pdev->dev, np);
+	ret = device_add_of_node(dev, np);
 	if (ret)
 		goto out_revert_cset;
 
diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index e79965ca77948..f37b91130c587 100644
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
index 339ecad8c1914..ff568037beff9 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1418,6 +1418,7 @@ struct of_changeset;
 #ifdef CONFIG_PCI_DYNAMIC_OF_NODES
 void of_pci_make_dev_node(struct pci_dev *pdev);
 void of_pci_remove_node(struct pci_dev *pdev);
+u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count);
 int of_pci_add_properties(struct pci_dev *pdev, struct of_changeset *ocs,
 			  struct device_node *np);
 void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge);
-- 
2.53.0

