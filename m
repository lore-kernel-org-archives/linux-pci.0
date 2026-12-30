Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655845;
	b=h9AGRwpA3LCZNAGwmTan4tUXNiESteRuOvPftYe3bVEUiD6QpbcN8HLl1fx4w9ZFHy1o
	 5GakhNnh/m9axA0Z5t53BEyP5jFQNxezCjX0pl0aTuaTcZoAYc23EZURZbNl0umC6Q9L+
	 mAZvUssfEM9FQYJg/tK33AlLjYg1vF9iaBD1Jdpl7OS9EsnN6lVqlgBGsEC05k5DmFwki
	 IPSBLKlRbvli5t16ql3Xy271E9w2NHoWhNhOcASJSAna+Y0Eh1NR5Zi3XqInQVAlZhqvN
	 5s+rlxPCfQXKnw2+hEcWcKGIICwyIOj2v5+UYDLKJUyXQnGJcLLiM6RjsNZ4KO8LcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
	b=FSiwZSJilmqF9T9ykmZBaqKvYuenGS4mbXla+5SV+ZQ2vyb1DKbHn4IrAy1vdLUCMB2v
	 IZ2almSNdALQERZjcmkeNKSybqMIVPFGcdr43s5sEDjpiFkEinF/2MnTH8ZY8n3FBfuan
	 5akOPBt500EXHMG4qSheR0XbKNkDf1Ppwm7S8PdcGufb8begTyU8d0+E5/Kcptz2DG+p2
	 vMZ50WvYWXmLCdBqRcgwQdi15dwkkTjuhgOiGUP6EZc11mINXBd3tRdOFhk2IUuZZZP0I
	 32ABPccUhm/onPocxX1cXo7U+grgTP/dftRD+SAn1JeHSjgH5GqMQKt/Gc+kEd53BKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvzz65c5;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A080606A6A6
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A080606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvzz65c5
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so53777475e9.0
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 10:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655843; x=1799260643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
        b=tvzz65c5B7szPOzCjsrPc/XYfqHDMj1QYfnBezGuaexO+qOYmuHQIgJD3JCqSm1z/S
         HkepuAY823KiUwJOqfNGrpONLxuAETu3nn3T0Sl6ivzCjRRxM1Vi2zdAGYV9OV2b7zH4
         GFLPBAoH5q9tWavqDwJCTOrLrsAuSwJ39SI4fnmLf1PCIZbBt3oy7T0m9DspAOkXlhdl
         l+DZXQK9ITAsOww28IV2OZfiBUPvBKAr4tkoTQFhe1Wh4j1X4NI7E5kD7E2LXplCUnuI
         6kVaGvkrncR/N6G5xH0bpKpmB1iyfjSfTkWEhnCP7Y2o0k4+TaIQb0ucX4LSOy8drs7O
         4zdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655843; x=1799260643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mJNR+EBacuZAGlk9MngOsdhgPpv4EyaAmbvVrUtl5lM=;
        b=ka6Q9ibxxCCn+GrsNKu7DbDSzS2jkmcgEMkMT/zn8tySW5YFNBG5EHd79VnlPRZmRP
         9/cXGT/P3h72PYsARL10p/0ji0/NZcuB9gIa6Bmo1oE3VqMAlApV1oB35mrr4q9OTwff
         Sdp+ySVol/1md5OjesLkCr2k6DEOgbiCOjq9b6oVYaGjhDGqfpaUIm5wLu/iGj6PhNTH
         AnhRP22c58CNSpGuJRHWCMsofwsK+OYhYFJheROvu9wUb1vEg8VX6RW4sQV382+PNYiJ
         laHqv3TA6ZRQlkmePHoq9LLr33Axu9N4QWWz48JxuoOLTrJForzmqg4jTDlcJ4sWBGAV
         z+Aw==
X-Gm-Message-State: AB4q+uEvo/sw9ZLTOo08cTRI740Rflh7Y2tBvhbcWcQeLKqnmXSxqDkm
	9iSsZcFySBXak9OYxCcbsDEOH+nX60j3y54TXSJ7rHvY9yOtkHU+2Pt7
X-Gm-Gg: AZFdTZfoirkkBPOU+qrpw6WHeawdnLuOTr+DsenL1aUg4JRvU9PL+T9WegNg/IrOhh7
	pPus9ksJpP6F03cWG+tNbrXJ+D0aFbXGVyr/UgeuGjhhC6ymWVdTTcL8SZsmS2MVz0Wyv9sqAhV
	HV6xycH+i9grpLCWpuzwGYWCj0kw8zRamlGfjX0oy/Rbli+oTxFYMcLYvxreo6DnRF0fktKN0hY
	V5ieDvfXjVVDwH6sQu8/5GxxlN4ZE4a+aHEO3QXXVdBuNMCZxPAvBiKJ2H3PLNv5QL664y5hOqI
	GFaEQSRUZwh1/3G8ZORVQOir5ZMEOwEaeSgkqziyrrQNk7Zn6HYmX+2jume6H1hbimT8UyG3CTr
	0/QN75hztA/VxuYd0gNBqSoajt0pF9sQ2IIyNbprT3ZbQA+YTl8X9DnyL/vkxWMJRqWwktWVvZa
	C7usQu7AIno+bsc1Gh0n5xOsEaG9dTUhHT1TFVDgV2KfW+0udjSBuQhaUo7Aja006kijLr6cN5o
	LoxEFNy118X/N/T5vAJznoEHM7q3dFng4QmY4nUe8fYYmUAbqi9mrBotQsWCJJmL+2ZDkkK9a2Q
	SisljX8hqFcz67nGLa0YGYenHGteR6Q/1sizdxeCKj9VZofhZAprMEG4YursJLgANzc3yb9D4nx
	KtznHmvgK7bcb7a3FwY7wRO2EQBIFRmG+MI9ZuB15wzbY6TAZkqZ0JyepN/OTd/8c6JgzAUQCDB
	nocZuS4VFd8iHIZJNJ0zyPvvP13RvDvtuVKSE=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr75822635e9.11.1798655842997;
        Wed, 30 Dec 2026 10:37:22 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:22 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH 3/4] PCI: acpiphp: Only assign bridge resources when needed
Date: Wed, 30 Dec 2026 19:37:03 +0100
Message-ID: <20261230183704.20702-4-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

acpiphp_native_scan_bridge() called
pci_assign_unassigned_bridge_resources(dev) for every non-hotplug
bridge on every ACPI Notify rescan.  Unlike pciehp and shpchp, which
only assign resources when an empty slot gains a new device, this
also ran for bridges that were already active and unchanged.

__pci_bridge_assign_resources() unconditionally calls
pci_setup_bridge(), which briefly closes live prefetchable MMIO and
I/O windows in hardware while rewriting them, and overwrites
PCI_BRIDGE_CONTROL with the scan-time bus->bridge_ctl.  Worse, if a
round 1 allocation below an active bridge fails,
pci_prepare_next_assign_round() releases the bridge window with
whole_subtree, detaching live resources below it before round 2
reassigns them possibly at different addresses or not at all.

Only call pci_assign_unassigned_bridge_resources() when assignment
is actually needed: when the bridge's own windows are not assigned
yet (e.g. the bridge was empty during an earlier scan, as with the
Thunderbolt NHI appearing after the root port was hot-added), when a
device below the bridge was just discovered by the rescan and has
not been added yet, or when a device below the bridge still has a
required resource that is not assigned.  Already-active, unchanged
bridges are left alone.

Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 73 ++++++++++++++++++++++++++----
 1 file changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 3d9af2dc6a8..92da652add1 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -441,6 +441,68 @@ static int acpiphp_rescan_slot(struct acpiphp_slot *slot)
 	return pci_scan_slot(slot->bus, PCI_DEVFN(slot->device, 0));
 }
 
+static bool acpiphp_bridge_window_unassigned(struct pci_dev *dev)
+{
+	int i;
+
+	for (i = PCI_BRIDGE_IO_WINDOW; i <= PCI_BRIDGE_PREF_MEM_WINDOW; i++) {
+		struct resource *res = &dev->resource[i];
+
+		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
+		    resource_size(res) && !resource_assigned(res))
+			return true;
+	}
+
+	return false;
+}
+
+static int acpiphp_check_child_needs_assignment(struct pci_dev *dev,
+						  void *data)
+{
+	struct resource *res;
+	bool *need_assignment = data;
+	int i;
+
+	/* Newly discovered (not yet added) or still-unassigned required BARs. */
+	if (!pci_dev_is_added(dev)) {
+		*need_assignment = true;
+		return 1;
+	}
+
+	pci_dev_for_each_resource(dev, res, i) {
+		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
+		    resource_size(res) && !resource_assigned(res) &&
+		    !pci_resource_is_optional(dev, i)) {
+			*need_assignment = true;
+			return 1;
+		}
+	}
+
+	return 0;
+}
+
+/*
+ * Assignment rewrites live bridge windows in hardware and may release
+ * and reassign the hierarchy below the bridge on a failed round, so
+ * only run it when the bridge window is unassigned or devices below
+ * the bridge still need resources.
+ */
+static bool acpiphp_bridge_needs_assignment(struct pci_dev *dev)
+{
+	bool need_assignment = false;
+
+	if (!dev->subordinate)
+		return false;
+
+	if (acpiphp_bridge_window_unassigned(dev))
+		return true;
+
+	pci_walk_bus(dev->subordinate, acpiphp_check_child_needs_assignment,
+		     &need_assignment);
+
+	return need_assignment;
+}
+
 static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 {
 	struct pci_bus *bus = bridge->subordinate;
@@ -465,14 +527,9 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			/*
-			 * The bridge may have been empty during an earlier
-			 * scan, leaving its windows unassigned (e.g. the
-			 * Thunderbolt NHI appearing after the root port was
-			 * hot-added).  Assign the bridge itself as well,
-			 * not just the devices below it.
-			 */
-			pci_assign_unassigned_bridge_resources(dev);
+			/* Assign the bridge itself, not just devices below it. */
+			if (acpiphp_bridge_needs_assignment(dev))
+				pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }
-- 
2.56.1

