Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454551;
	b=PebK2aOFaOYcbz6GdifKWlMqTrii/arRijnstq7YhY6Ix5a8RjQwyJRmj1WBwRMCslc8
	 5S6J6Oz3D8kFqEhzMuwkOHEQp9eDI6GoplCJGXUJAhaCclDymW2h/YRPxqY9wkQz/io/c
	 V6ThcWa+SFJheV1CEPWl/Xau36Gsy7F0VFTljwkoB733po8uHIWTOlHC4Dg0LxQAxNcUG
	 NsdLfCW1tanwyoLiaDiikSIbe9PaOAqac/0hS7Gnd2UjJU1dR/wcfsAEurbIjwiWYh6yN
	 mVPgT0SW5iSEyrguZ4X9g1bV04RwHAafPiDDRvVKvmXreWNw690El7YHU+EwF/IEQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=st8R5lN0Vx8um3xBIutYfANR34lLEPt9k1b/VaMqDGk=;
	b=DWRglJSyTLQzJglcVxHyUluRRwcFPpEpxUUF92L3GysdRC8lUsc9/3/rEQw0evTGBQYJ
	 o6aLKaDe7OfEigieoRpFkfBvwZtfh8djELfdnqUV2hCvkhMNt1SJfETddL00NDgb2nDVb
	 5gk2UJ65y06lauhBFRl9Yv7l4mTOSo/OL+kgnC1yVsph5oXHQJqdsV1GxwbVSa/KLqBbG
	 HHYdr6XwQXWfowiSxix+e3CZa4bDLF8g3YOIdX7VqBSSiX082qs10Rru50X8kN4nGjOqy
	 U8kb1gJ/EXVsz2FiNphqzXHaoNsYMEcxN6xzqjwOuRRUY3WDWUaIw9UafEnJp+eBNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=t1A+x4k5;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C43606A33E
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C43606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=t1A+x4k5
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-865d82bfaecso1591504a34.1
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797454549; x=1798059349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=st8R5lN0Vx8um3xBIutYfANR34lLEPt9k1b/VaMqDGk=;
        b=t1A+x4k5lrpCwtQxrnbqEM6qFpH9ouyAlsgKC5EACEXX0KCviK1e0CZWyu9VO5CGqu
         fgzuKV2rhE+53mfhPWx8AvxoK1/sBWPAbWwrOaBDvDJVdvAt308Ihk4HF6lMaVEFO87v
         ksVN+jX82oNSlH9UoCXxu82KQd4Zpfpze1MSA27bAwwJZKYfTHkbqPVYhd6adp3261FO
         qnj4tr/UjFb5a4dwTBn2hM1+AVUm2ZcF947sUzVErnVBYMV8XL6Z5P10I08nBAoq0z8c
         hF5Y5q5eGoeSZmXoo6qbPU0PYq6zoduUrOchOEJKCu25sON3BpRaf+ceBiIjZoH6JYle
         YYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454549; x=1798059349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=st8R5lN0Vx8um3xBIutYfANR34lLEPt9k1b/VaMqDGk=;
        b=1gc4A3ZQ5K3P+HlfJth0eyb4d8A1Tbc7MIIshLNEoALjOWQWsEqo9SPEHy5FjHiquU
         rLdDBzSHEZ/D4WMsmHmJ8hoVi8SIxXBNaqlbpjibKIFSek5iZLY7iGxlpyR4rMamq0R3
         etNKCoqLr6L1RPHrheMAa9eCZ+35ueCMb/PwPTr9ByrWMr8xPNxQX+USGkmg+oaaY5k0
         Z3Co9KyO54ryqPQyAQnS83F2hp29QHKr59rmiFvz+ZgYHJHSVCd8PYG9GTOwSZAyUklh
         NOfeYBi/GfmafXdjnVx8rcWZVoQOJIU3SVknaKbQPbMw6x8qqt7HeqCA4UC7dL1/Fc8o
         LfyQ==
X-Forwarded-Encrypted: i=1; AL+hErEUJz5/v2rZjZMI/+w7dVNERz4tXl93DC5HKFB5N+p5ks/amEemVIvKzLfL8BX420KCKPZ+AhK+sTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeO2deDfjqrwhRYjw0hEu0tbG5BZ5Od33dLx+Mfl204a8/w2Sh
	auhzwLjhfceqow8EMSnmg1r1CxO2RbdC4MUJjeanyqCaYqrKfesyeE9esnt7+jIAdw27+qtjDif
	clHuuxj0=
X-Gm-Gg: AZFdTZcXrJiBWtr/FNSxlpnbKXDcK4i/Ll/+b3+IFMFXZguJtvcLBiovhGrtAhk6Hhd
	soDDtqbxd7cyVLLDFlngcE8CythFEUWGeNpdwISulTnFgehf/0/N4kwo2OHW6RmbEo4iSOkiOjX
	5Ny2CTdZTH0lZgd/JBOAVyPW50CISmNfde6mdcUzfOIskze7DH4Cb+nHTcDKwcwRDjD8jYQ91iu
	DfD8UkqfpF3ih98UweXn4+4yTfJBpMLNPDllNPcfWl0KKgOEcPeLVKib0kNpQHAiX3RE4HMyEu8
	AvW5klgnpmCKoHP4l03FaDF3lY5w2/fbBO4e7lYAxXHD+Kka6jqgyrYMVhbr6jG6T0tLlVhKcDC
	Q0DGUigRyt4CCYUn34mTKJT9JqRTfJRigoIVcLkkTxY/YsopYIxCYkH2Htqv3AkRrfPwoQbNBbL
	biHf9TWU3+snfXt0m7KIpXfvztvEYQlnMZ3Mx9ckOQ8KIGP1LGDfHLhf9LBsv/EaAuTQetAHP/h
	2bIDqL9Ay4xUrpnD2x0AEPB7/pH6cMQNDBpsHUrAjOT2OcpcA9ut4LpuQ6Ubi/L1KJl9SUba2LO
	NQsd9se9xVNOq2ejIM9fiBtUvNHCXt76eqXguo2grVtE44QTTDyXDmC3EVRAfPuTVOskKQgMrvo
	VdtI=
X-Received: by 2002:a05:6830:2b13:b0:863:f069:4b91 with SMTP id 46e09a7af769-8661ce0b9e0mr2855328a34.11.1797454549234;
        Wed, 16 Dec 2026 12:55:49 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm6724332a34.2.2026.12.16.12.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:55:48 -0800 (PST)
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
Subject: [PATCH v6 1/2] PCI: of: create a helper for building a ranges property
Date: Wed, 16 Dec 2026 14:55:42 -0600
Message-ID: <20261216205544.2437831-2-elder@riscstar.com>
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

Move the bulk of what happens inside of_pci_prop_ranges() into
a helper function that builds up the value to be passed to
of_changeset_add_prop_u32_array().

This helper, of_pci_build_prop_ranges(), will be used in the next
commit to build the ranges property for a statically-defined PCI
endpoint devicetree node when it has a "pci-ep-bus" sub-node.

Tested-by: Andrea della Porta <andrea.porta@suse.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - of_pci_build_prop_ranges() no longer counts resources, it uses
      an array of the maximum number supported.
    - A comment that referred to the wrong data type was corrected
    - A loop points a local variable at an array entry, rather than
      advancing a pre-initialized pointer (with ++)
    - The value allocated in of_pci_prop_ranges() is now freed after
      it has been passed to of_changeset_add_prop_u32_array()

 drivers/pci/of_property.c | 119 +++++++++++++++++++++++++-------------
 1 file changed, 78 insertions(+), 41 deletions(-)

diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index bc0827e73871f..e79965ca77948 100644
--- a/drivers/pci/of_property.c
+++ b/drivers/pci/of_property.c
@@ -8,6 +8,10 @@
 #include <linux/of_irq.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/ioport.h>
+#include <linux/slab.h>
+#include <linux/wordpart.h>
+
 #include "pci.h"
 
 #define OF_PCI_ADDRESS_CELLS		3
@@ -104,58 +108,91 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
 					       ARRAY_SIZE(bus_range));
 }
 
-static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
-			      struct device_node *np)
+/*
+ * Build a "ranges" property value that defines the mapping between
+ * child and parent PCI address space for each of the given PCI
+ * device's resources.
+ *
+ * Returns a dynamically allocated array of u32 devicetree cells, or
+ * a null pointer if allocation fails. The cell array is built as an
+ * of_pci_range_entry structure consisting of 8 32-bit cells in host
+ * byte order. It is suitable for use as the value of a PCI device
+ * node "ranges" property passed to of_changeset_add_prop_u32_array().
+ * The total number of cells in the array is returned in *count.
+ *
+ * Caller is responsible for ensuring the returned pointer gets freed.
+ */
+static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
 {
-	struct of_pci_range_entry *rp;
-	struct resource *res;
-	int i, j, ret;
+	bool bridge_device = pci_is_bridge(pdev);
+	struct of_pci_range_entry *entries;
+	struct of_pci_range_entry *ep;
 	u32 flags, num;
-	u64 val64;
+	u32 first;
+	u32 i;
 
-	if (pci_is_bridge(pdev)) {
+	if (bridge_device) {
+		first = PCI_BRIDGE_RESOURCES;
 		num = PCI_BRIDGE_RESOURCE_NUM;
-		res = &pdev->resource[PCI_BRIDGE_RESOURCES];
 	} else {
+		first = PCI_STD_RESOURCES;
 		num = PCI_STD_NUM_BARS;
-		res = &pdev->resource[PCI_STD_RESOURCES];
 	}
 
-	rp = kzalloc_objs(*rp, num);
-	if (!rp)
+	entries = kzalloc_objs(*entries, num);
+	if (!entries)
+		return NULL;
+
+	ep = entries;
+	for (i = 0; i < num; i++) {
+		struct resource *res = pci_resource_n(pdev, first + i);
+		u64 size = resource_size(res);
+
+		if (!size || of_pci_get_addr_flags(res, &flags))
+			continue;
+
+		/* Record the size in the range entry */
+		ep->size[0] = upper_32_bits(size);
+		ep->size[1] = lower_32_bits(size);
+
+		/* Record the parent bus address from the resource */
+		of_pci_set_address(pdev, ep->parent_addr,
+				   pci_bus_address(pdev, first + i),
+				   flags, false);
+
+		/*
+		 * For a bridge device, the child address matches the
+		 * parent address (including its flags cell). For an
+		 * endpoint device, the (flags) cell contains the BAR
+		 * number, and the two address cells are zero.
+		 */
+		if (bridge_device)
+			memcpy(ep->child_addr, ep->parent_addr,
+			       sizeof(ep->child_addr));
+		else
+			ep->child_addr[0] = i;
+
+		ep++;
+	}
+	*count = (ep - entries) * sizeof(*ep) / sizeof(u32);
+
+	return (u32 *)entries;
+}
+
+static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
+			      struct device_node *np)
+{
+	u32 *value;
+	u32 count;
+	int ret;
+
+	value = of_pci_build_prop_ranges(pdev, &count);
+	if (!value)
 		return -ENOMEM;
 
-	for (i = 0, j = 0; j < num; j++) {
-		if (!resource_size(&res[j]))
-			continue;
+	ret = of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
 
-		if (of_pci_get_addr_flags(&res[j], &flags))
-			continue;
-
-		val64 = pci_bus_address(pdev, &res[j] - pdev->resource);
-		of_pci_set_address(pdev, rp[i].parent_addr, val64, flags,
-				   false);
-		if (pci_is_bridge(pdev)) {
-			memcpy(rp[i].child_addr, rp[i].parent_addr,
-			       sizeof(rp[i].child_addr));
-		} else {
-			/*
-			 * For endpoint device, the lower 64-bits of child
-			 * address is always zero.
-			 */
-			rp[i].child_addr[0] = j;
-		}
-
-		val64 = resource_size(&res[j]);
-		rp[i].size[0] = upper_32_bits(val64);
-		rp[i].size[1] = lower_32_bits(val64);
-
-		i++;
-	}
-
-	ret = of_changeset_add_prop_u32_array(ocs, np, "ranges", (u32 *)rp,
-					      i * sizeof(*rp) / sizeof(u32));
-	kfree(rp);
+	kfree(value);
 
 	return ret;
 }
-- 
2.53.0

