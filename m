Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655844;
	b=M13eeeCyDSZYPVnDhrVG+y2htk3KlvJ1utO9+HOiVLne3gqu3I1NmIzn89j9ShipdM78
	 9tEW2F9Itltr6SH2HIB/K05wfkddIOZhHhJKNtTPlUZU1bB9x6KCCGSNrkiHPnVVzkPgj
	 clxHXCK8+P7eNG+IBa1v1vspeNq0A4Gysm7Hq42ETTG9jD8a4g0XKonqlQB1dBb2KVySL
	 bguTY8+bvFOUYLM4Zpj+iqVNrLnI0DSuB0wIHzl8OLU7nGxEzi/I3vubnqAHh8kPPzFyZ
	 ydNRqzFcUM5y7XpDpgdvg7xyNJ7uKUgHP5/CIVgSlChm6axM/ffYPYRkNURSav41gMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
	b=tr/Pd/PzRI5sojWNOQrhm7tjcwplrDFt/fH/QlTu5bBhRX4x+rjGjsGOvTjN3ZMY3ei8
	 EqltqGVgCdHMD0kA+HHoRm1nfaZ4BKuTCJ9as2fY74iTw3vZxqpkmMV0zxfPBogYjNjRx
	 +hNuZR+IMTUvPnj2vxVN0tQEDUr98Mvo+3lhfv8xfE3YaF2Hjfe9cwuTiRtYjdKb3bA1H
	 gjLL4l+YehO+ZSdBPQgaR47pDyYqnjuks0/okQVapXRWXG6gpxKgvC5kuoii08wkPgkXv
	 9QXTU2bynLHzL5cE58VFFYPzCp+kebcFm2zoW11ffZhXzVJEfh8Mog3xvKyZlXwmdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hn4mIl+/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9289A606A690
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9289A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4mIl+/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so67612105e9.0
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 10:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655842; x=1799260642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
        b=Hn4mIl+/pjjl4aVbLchSAuWzOV3i9CR3/9cAjxZcAfO0XyCL1cgt+ZEvfq2mM/wqHf
         DID7J7jX98/g+U9fdzIJhpbLZJAzyqCq1ZqbR0tctHobtcDtMRDBjWw4hk17aZIX+vos
         rrv1RKRrFs14wKrUMcbBdiSOKwPaGiGHYKdZqi01O+C7OypihDN48vute5THvlH8NAoI
         TAkyE4TKlZndNj+2zGsYKE45A+v8LwGJtWPKDHlugF1dLNY6WiP6lPAQZ+5o0xYsrr8E
         ftz4uh/3hOJwK9lJCqqlntc6vCDuerCC2Lu6Oun2Ql7x1LvtIUKEyootEjYtn8m/jNhP
         5Mbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655842; x=1799260642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
        b=MY9ZKUNoFarh5p7F3Si0mg5zANBqZD50jwGtyEkpQLP15G+perha3mAzBRMQD9Coon
         eqtc6Xrn4KK7QuKSwoBUVRv5QO7VmVKqLgdHBDjgOtlKByzj5hyOUsFZ5roSloMSjwo7
         P6qt2R5boBdqQu7o4ih9DeKK1r6sf92L1BXO7DfV2pUNJB9RnB7Osigo+XDmH8EBhSvd
         X05fCVAaPHQ4bOhY9ewi5Z4XXpiGdYiJ+ObGyxy3St/sVLXeY/TIPjk6BkBINDfPs4pL
         c6i2dbgpYC2T/npFXquU+Cw4fvVBOypmEgy6Qg9x6p+c3EU1jCQONEHZn6WG1v3ENLAi
         ytQg==
X-Gm-Message-State: AB4q+uHL/lbrFHDOZjiCvhyLYlyMzqPiq4prvHAKS+R4CICcFm4sjiPG
	GsbnPDqhKEvEq2VHiWgve6KBJhb9+LaxMDhBf2DWL+0Lv/kCr+TdQ6eWOOW/ACDX
X-Gm-Gg: AZFdTZeXlc/ibwvqYYzPINCNSaxQ+q7st9Cp4kcfZHmdcvKKbIdBSNBEc4TaR8UyRzG
	sup8WNwCfOF/kjrk/iQEpM7NEdK1J4cnyokpToXaa0v2nc0i8G27yK0yEvLSsesRgGSEqDJlgVS
	KrZS93x5CcVEtBNP3ecnXFF89y9voj3QCBxUaFxbKpSDhgUi6jelliwJwQvuGWEIlnK8m5IjjZp
	uKI+oGOKd8Xs0QHaxRHiVGfdOpSr2p/+9xX7T2uNL4hqZ9wXtqXTuu1mDctt0urd+6pvXDu+rao
	bA2cAEA3J/pW583vjwmy38BqJq2WllAfmudLIJZsFj0K7lJb1/h1rM2fE9yiz0kuWRIsNdtXtFZ
	zuLAPbzJ8NEm7qIidzSrsdBiBtdD3BESuwqqhhhc/PtX4QK8cvuifNR/mVzJdWVy3AZo6RO34RO
	RDHgcbNM3d3/Drl83BN0zLQUJV99trbIZwYRguF6PLSNgH+skN34g9aTtXIb2EAYyHmiUa4Pos7
	qlB6IBPJrQzltzFBEQA93jcKcZi2m0ZVuc8tCvGf0ykYWw7H2FyamEx2hwxEaT4CM9kiTdttT8+
	xpiZQwRRnJ6D811tGekgzAGDG+EwP+mYPShk7gDjT8xSTGta+EfLaLmggnQV7vwie83lDCufY5t
	my+3OZwh0qnOFcTp5ODcb2VZhv+K4N5nuly7R1cs5Wq8B4nmFCKBnXHt2TGK3DJiq+9eI7C4kpO
	qXFy0hH7zUBm+L/dCoWToJG0kme/DRIERBaeE=
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr433998105e9.28.1798655841969;
        Wed, 30 Dec 2026 10:37:21 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:21 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges
Date: Wed, 30 Dec 2026 19:37:02 +0100
Message-ID: <20261230183704.20702-3-loy.christoph@gmail.com>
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

On a Dell XPS 15 9570 with an Alpine Ridge Thunderbolt 3 controller,
hot-plugging a Thunderbolt dock after boot left the Thunderbolt host
controller (NHI, 8086:15d9) unusable: boltctl list did not show the dock
and the thunderbolt driver failed to probe the NHI.  Booting with the
dock already attached worked.

The root port is managed by pciehp.  The NHI sits behind 03:00.0, a
non-hotplug bridge that pciehp does not enumerate.  The Thunderbolt
firmware powers the NHI up a few seconds later and sends an ACPI Notify
event, which makes acpiphp_native_scan_bridge() rescan that bridge.
Because the bridge was empty during the initial scan, its memory window
had been disabled as unused:

  pci 0000:03:00.0: disabling bridge window ... (unused)

acpiphp_native_scan_bridge() then only sized and assigned resources for
the subordinate bus:

  pcibios_resource_survey_bus(dev->subordinate);
  pci_bus_size_bridges(dev->subordinate);
  pci_bus_assign_resources(dev->subordinate);

pci_bus_size_bridges() turns the bridge window into a request with a
size and alignment but no parent, and pci_bus_assign_resources()
allocates the NHI BAR inside that unallocated window.  The allocator
treats the sizing value as a real address and places the BAR at
0x00100000, inside system RAM, while the bridge hardware does not
forward that range at all:

  pci 0000:04:00.0: BAR 0 [mem 0x00100000-0x0013ffff]
  thunderbolt 0000:04:00.0: BAR 0: can't reserve [mem 0x00100000-...]
  thunderbolt 0000:04:00.0: error -EBUSY: cannot obtain PCI resources

Assign resources for the bridge itself as well, using the helper that
pciehp and shpchp already use.  pci_assign_unassigned_bridge_resources()
sizes the bus below the bridge, allocates the bridge window on its
parent bus, assigns the devices below the bridge inside that window,
and programs the bridge's base/limit registers.  The NHI then lands in
the free hole of the parent window:

  03:00.0 window -> [mem 0xca000000-0xca0fffff]
  04:00.0 BAR 0  -> [mem 0xca000000-0xca03ffff]

Calling the helper on the enclosing hotplug bridge is not an option:
commit 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly
under the non-hotplug bridge") moved away from that because resizing
all hotplug bridges could reserve extra I/O space over ACPI GPE
registers.  Assign resources only for the non-hotplug bridge that
gained a new child.

acpiphp_sanitize_bus() only walked &bus->devices.  Since enable_slot()
now also assigns resources below bridges on that bus via
acpiphp_native_scan_bridge(), a child below such a bridge whose
assignment failed would never be checked, and the recursive
pci_bus_add_devices(bus) would add it anyway despite its required
resources not having been assigned.  Recurse into dev->subordinate in
acpiphp_sanitize_bus() so such devices are removed before they are
added, matching the existing cleanup for devices directly on the bus.

Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index fc95d5814ec..3d9af2dc6a8 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -465,7 +465,14 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			pci_bus_size_and_assign_resources(dev->subordinate);
+			/*
+			 * The bridge may have been empty during an earlier
+			 * scan, leaving its windows unassigned (e.g. the
+			 * Thunderbolt NHI appearing after the root port was
+			 * hot-added).  Assign the bridge itself as well,
+			 * not just the devices below it.
+			 */
+			pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }
@@ -736,6 +743,15 @@ static void acpiphp_sanitize_bus(struct pci_bus *bus)
 	unsigned long type_mask = IORESOURCE_IO | IORESOURCE_MEM;
 
 	list_for_each_entry_safe_reverse(dev, tmp, &bus->devices, bus_list) {
+		/*
+		 * Assignment in enable_slot() also covers devices below
+		 * bridges on this bus, so sanitize those hierarchies too;
+		 * otherwise pci_bus_add_devices() would add a device
+		 * whose required resources were never assigned.
+		 */
+		if (dev->subordinate)
+			acpiphp_sanitize_bus(dev->subordinate);
+
 		for (i = 0; i < PCI_BRIDGE_RESOURCES; i++) {
 			struct resource *res = &dev->resource[i];
 			if ((res->flags & type_mask) && !res->start &&
-- 
2.56.1

