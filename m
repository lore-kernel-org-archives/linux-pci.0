Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424099;
	b=MICAx/SCM7DB6TguIm5JVBSEGRhtWN+CctFhMGdev6E9B7YNphyE49RU2kvLjov8G0wW
	 4aLC7bjqTOmFcS3LI8tLRbD5kLNJUvxqh5zxgJxhFACDpDGbPtX725d+uvvkJq6dFe/Kt
	 JNdcak670amylx1KaMqGdemsDImOvxmre4yG60sGx0O9AFmowAgyATo1Xdm1/9LEQnBmn
	 nEnWnXM3HpySPsFymVqF/CXC7npaNfCNy4dlOnUD7pQj531Ub+zTc4e18jBZ0zj3Vz8nC
	 SKmdH974zkrZBZYsBfxlW/YIiFyqMAl4xEfAkKx4kY1mBN7UQiWVhgb6Fz5FQj8NMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Sc8jKUP/hRvKmJ1AV3q9L4ppSI5ISaz8mvBadReDtWU=;
	b=lQL/V/ZUz4uKedWNugeBN36j9X6mLAzCpP6BP8imKyNBzGY15RvpRbxsAJTY6guNowwo
	 5EVFh+xWowQPVlyCkdK/2NZNtm76uatMJPd8FN1nitYIWElnppthoIYp/xKX0DXriZSk0
	 ASfpGcjyEvPw8ijmp+JnIX9f4msM4Rx8YIpOuGtBKtYb+3Kyu5PsT2pxdj+YQr3QGYz5j
	 xNzZQcrtwOUGTu6Dr1pgDmji5hzwpGNvpLbEMCUI9hnT/eF9hr+qdNKtKi6uvmIUcu4gk
	 Gr5mpIzRbdWfjgcyp8nN8JewayFoQqgMdWPLkSwiC48aYU9IlE9vC230EDTO29wpXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fouCnuxR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDE5606A31D;
	Wed, 16 Dec 2026 12:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fouCnuxR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7D51F00936;
	Wed, 16 Dec 2026 12:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424099;
	bh=Sc8jKUP/hRvKmJ1AV3q9L4ppSI5ISaz8mvBadReDtWU=;
	h=From:To:Cc:Subject:Date;
	b=fouCnuxRYKo9f72sATVa2k2QwLiZP5Ed+lTH1LyPM+jZpR5n44guRG10qqFuC++8L
	 iufRSMSwatxb8JJd6azVX3/7Ln0oRbHDbsmwDkthMKq38H3NAzHroIRdfwZHCHtXFt
	 1oQMhCwTSJ8GO/0NPgSv8aaAoORfVf+4Dk/QwbthuEJPedJsKrLwGKU0vpQb+MF6s2
	 50HfqsgM2WfnER6brKwcp+TAA1TFhvmqdHHVeL1cZbhZVVhoHAUTCr7Jz1rc9J5WmZ
	 tF4n/8yBro0+CD/n8WB881/qShqCQF6XFVP7M548wguzdVC6Kp3aBZo6rIRg0VjsGQ
	 fYYxrhG4cKt4A==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, Linux PCI <linux-pci@vger.kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Mika Westerberg <westeri@kernel.org>
Subject:
 [PATCH v2] PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()
Date: Wed, 16 Dec 2026 13:28:16 +0100
Message-ID: <6061971.DvuYhMxLoT@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

Even though acpi_bus_scan() is required to be called under
acpi_scan_lock, acpiphp_enable_slot() calls it without that
lock by mistake.

Add the requisite locking to acpiphp_enable_slot().

Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory leaks")
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---

This supersedes

https://lore.kernel.org/linux-acpi/9719582.CDJkKcVGEf@rafael.j.wysocki/

v1 -> v2:
   * Drop lockdep assertions part (will be done separately later)
   * Add ACK from Bjorn

---
 drivers/pci/hotplug/acpiphp_glue.c |   15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -982,19 +982,28 @@ void acpiphp_remove_slots(struct pci_bus
  */
 int acpiphp_enable_slot(struct acpiphp_slot *slot)
 {
+	int ret = 0;
+
+	/*
+	 * Ensure proper synchronization with ACPI device enumeration and
+	 * system suspend-resume.
+	 */
+	acpi_scan_lock_acquire();
 	pci_lock_rescan_remove();
 
 	if (slot->flags & SLOT_IS_GOING_AWAY) {
-		pci_unlock_rescan_remove();
-		return -ENODEV;
+		ret = -ENODEV;
+		goto unlock;
 	}
 
 	/* configure all functions */
 	if (!(slot->flags & SLOT_ENABLED))
 		enable_slot(slot, false);
 
+unlock:
 	pci_unlock_rescan_remove();
-	return 0;
+	acpi_scan_lock_release();
+	return ret;
 }
 
 /**



