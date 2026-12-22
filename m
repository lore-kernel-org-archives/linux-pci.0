Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938329;
	b=B4OMK6Z4nR0c8gXVVDLRnnMf5nikj7ib8dbKSb3stywt+wG5dq/pKgcE6bo5qmGKSvab
	 bVNljuiYTJQcsce3jQL5Rkkc8cE8nyDR9ssx6izo0/beHekAsoh8ho6sdTtztYAQS/m2L
	 DFeinjKAtWDboRdfMUjH+s3tI4WWfBX4RhVrb6KQmY07Qj++EDvyQHu+JJXnejndcrTnL
	 /1fBYVQ+gxmlg04Y3Z4t8Phf4tuxJmEou8IZGyVZ/PXo37RG4zOXlFkGVNzHtEvEh8b23
	 dweKPmHnAoCpH77W/uy3cq2Z3gZMSxLlzySGSUaou56BVrrQz2hR6ibjylPq+A7nshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
	b=xTXSAIWnXEhI/gF4+Gmq5e+b6mZn+SABUnDodie0yJQNIVqmA/636i4YUi4pC8ZMIZV0
	 oXYZGAimiMm9R3gYYdwHBtmvJjT65JeLag2EyeylCshMiiaePdxaZ6pua/60cvkLvFLps
	 VtKPunRGCm96C99pQ+EfBIfST4DZW1Rg3eUpf9yT2hv9a3bkzz/k1Sm9TEKzmzgMX0Omx
	 mbcWy1ntea4ZszGnvSTztNba/OiNcv0LB/NZl8DmGtXGuQjVFVIceute+8HB2R0Z07dH+
	 63YjUeLXix61aIHvljcfsuQn7CrklClzsFRUt8T7b1GD4XSroCDCZ0c2msCkKCRa1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914A1606A334
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 11:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914A1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff4679153so456702f8f.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938327; x=1798543127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=qzNPRNXf2BM7YgeP1tSaYhRhCUoVpU7d0RkFFU5EbLEgKM+EiJsZpBvah8aBr+pBlQ
         5O5+SvkgTGjlB0JLADhAnJ0oVSVamem/mWGzXS+Mho/DPIq8Ktkpryab8zpe6x7dBG49
         SHjedfawh9VEkmtr+DEAUUqb1WzQl2ikIsJ7emPxHusJSOdtwwXjBMVKObIeCej4MGgI
         1kEpaQ5Dpx4e8NsJChoWS7vp232lcHeuF1rCncgoA+zXkqDOslTs7lrzgcratD07YTU5
         ou5fIWOwpdk8nUzls+2lmslNyBLrEmRb9OkKH8BnHDQGMcjUB9bhbU58IFOJTrLsOQHo
         IF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938327; x=1798543127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=NO1rieII5sNRd4039VbWEtH6rUFrI63kBVL4VJ6j/CxNEQS6mhY3wYliu371uUSaWN
         FaQGSj8DEUt6fxIkOS6V5pNnb7jYwo//TYiIEpIYlKSWGSYQzyhmDfCP0TSYBhixb9dj
         Hj9KiHAWaxQ+wgscGc+axRL3gMRrC/2OV4BIf+gTNABeh799m1oxk3mlN2LSBi0KVkDO
         mjsGqmN0YS4DCW/k4dF3pKMQlz0PUeapi8OIThOiHjU1+LJmQxd7LInq+yOvFWK6T+DU
         Pb6Aj4JcnupNXPjNILwuiQmY9OsvuzLwSYeuUAt5yUPI4m+7aXRAqEssDaE0yu2R56oA
         cntQ==
X-Gm-Message-State: AB4q+uHZ7WxG2ePtxRvziiCNzD6ttGn3mGFbxa0ihWvHn7jQwjcmfiMH
	5eHxjmQ3mup3pc9BANZ7J+5uE0KKpg/jB8/TcJW0vYxXcU8eweaurgbm
X-Gm-Gg: AZFdTZeAkjMr3i9J5sLHnmzGGPLbUfA7GuXefQRzqPZl+1Z62/I70sRUq9GaSK9VU20
	nirXgCPIuBOEgxZt0dlWCXre5Bdb8VsyYBow82Z1Bmfnp5O8X2IyOSB973+4z7T0A/0yzJ9seg6
	XVGEDcHEti1fqX4hjunQ8OwpMbrgthJIGtK7tir3gGzy0qWVzcugeifginyhlscWAQhwbDwMIlr
	laXJjI8bKerE7V6A0xMdIDtJ9/Xob0onHVVzcbfdQ1uYlZSRlvLXtsdDtIqtOhXTYgrWPHP5UWt
	P2+k97vNoNk6Ao0TysxQ90JlMcIOVnBPUxhm7cOarN1zLgBwuzBoXQiskREXNx0GH2VcJ5kvcvQ
	y/w7ylayh4L1dwWjYFK4Sxxdi1pMaFKHD40tcpOACYzXNU5mptRgzn+SkUgHsioxZPcY6CgATt6
	+AFgRQ1zsh+PW2b4/Cfum3ubdiRTqa407SiS2KxBcXyqltIcLugsFkUu3C21fkBBqlL8/RESmau
	VU5mpIIVeIXB6iV1V6+om+PZvnP5N9tIehhSp+Lzn6aIEYofflY7ulEr7EaV1eCUosr70zAs/GF
	G8GIgn6I4+MzIGiGJKXT3yzBeO2Ioo4Gt4tjA2SfHiXLnTf1ozcTCynA/B4I7of+BPG6iQ8ZD4k
	iLXSpPe4/qzRtMZJcNuyg336ZvK042WV1Gz7y63guIbX4vuLGUPPzC4ya34SOpKxdrm2CeFpyyT
	ib0y88YmySm7Gg24ZQdY6x6tFvmH23M42qeXc=
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id 5b1f17b1804b1-4bdd1100130mr19473005e9.32.1797938326654;
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12744f50086a5c995564dea67.dip0.t-ipconnect.de. [2003:e1:2744:f500:86a5:c995:564d:ea67])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm263743545e9.15.2026.12.22.03.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Loy <loy.christoph@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges
Date: Tue, 22 Dec 2026 12:18:03 +0100
Message-ID: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
The fix and this changelog were drafted with an LLM assistant and then
reviewed, built, and tested on the affected hardware.

I do have to admit that my knowledge of PCI is rather limited, so I might struggle with
answering questions.

 drivers/pci/hotplug/acpiphp_glue.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 78e3effbb..1f55690fa 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -465,8 +465,17 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			pci_bus_size_bridges(dev->subordinate);
-			pci_bus_assign_resources(dev->subordinate);
+
+			/*
+			 * The non-hotplug bridge may have been empty during an
+			 * earlier scan, in which case its bridge windows are
+			 * not assigned yet (e.g. the Thunderbolt NHI appearing
+			 * after the root port was already hot-added).  Assign
+			 * resources for the bridge itself and everything below
+			 * it so the bridge windows are allocated and programmed
+			 * as well, not just the devices behind them.
+			 */
+			pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.56.1

