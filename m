Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485029;
	b=TxKlcOWi+c45qkwHTy+AFA0kS2slOJhK+pWsOi6X1Zryoki+ua2jCxTKRrKB9UFVm6Tf
	 1naYaG8NVLDhlDONQRgCPZlOQIZahGxLeU/4Xh64y2e/25zPpt6PsK/x4PLqYD9a6NfUi
	 2d0we2/fuAQ6vzjhqn4V4oO8T4kARVio+FFoolqP4ecTacgue4MScd+PHUNoWHyugy1Cs
	 DQezLA9ZBnaONfgp/yWVctaj6IqdVOvesilNoR1wCKrtjHjK6dZJxkPVqdjEkMKv0WWLo
	 6YV6YsJGRjYa4yQjkozT5HTeSJbLsgadtGSS3qRCU7PaVhwiZ/tWszewbW5aE0sRvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
	b=14HawjsYALrnhXioczKIsR0SUPbxylLcz9k8H9mTmNBjkVrHo9HblpxXWWcYtN7fybEk
	 XrR2wWHxzRGbBQw8fGmhrxQdBab6kYXx1aOovp0Bq1wgvdsAdkPq5CsQCv1RrCARk3zgP
	 GqxxgQKwVlkf4a0d+xnuE/QnCTy+ieQ5qO+gQl2vmcb5D0UqX1KqCAwcHfNnzbhFwQ7QN
	 13PH0aO7KjIpT40TfdAKJr6ZhFuUgqf3QQ9tZbpFD4RF5IPNtJvLzrtQfnX6Eyu9yL5VC
	 mLdExO6gCoy/MAzjRbjXHd9TexTqKSxqXgCq2F4k8LIQ/A/KXciiaYMX5ULuyd0VUjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdsuQaMs;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F24C606A320
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 05:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F24C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdsuQaMs
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso371254a91.3
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 21:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797485028; x=1798089828; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
        b=JdsuQaMssE/Ll/zhU584BVrgqOanpxhjoT35MxFd71gFkZeg8tWHOmEnEuoSmqZCgF
         AC43irjfUiAHnVCqRiqnTHRXTyesipkwKl9Ul1OeWZzUaNJWLGMCB0QRRwXB2lIj+jwR
         VrPat4SyeJvuR4RfHSBdng5H2ekVmIJcickY9hkC4t9KMkE6HhlB5cx79euFYirUTquW
         Ay6+NgdAoMNtko/N/z7zWn9AwIb6uKm4cPNEwbT3+IqgE5upXxfliB1xBh6zDJGEPbsU
         Iep5LJ1ehsEsRLevE4Wgw/Fokpk9NSVocrO6fnCwWjezrOB5Z/q5Dj8l/TfPdEZ9VjnJ
         z/Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485028; x=1798089828;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
        b=UfGvET4qYuGZ7CDVOfXHppvKU6Ouv7lUtMgvVEW/MtLg6h14e4ffQfQ53clAX3WB4y
         K+OoR3eoiBUGnlG3f7ApvPVu7E/DHvHQQr9flsnF51DHaXDHCtOkcaJ4p5j0nVjBrZNG
         mXLvRR7vAYdM7PxXBbyizdJNAIz2glwTuUL1QPFYpweKXr4YauQX4QdW8CJTQNxi/Le9
         HLhrXH41d080WJ9NwgA8+7I9bbmriXdkGYm76POPIEZTHuoT9uzAl5AYRZhF6aqxsH0B
         cCLJINfWBGGX2kKmIvKyYctyO8dM21wvV4Ctgyh98AnTbrDv0UsYHmJyxRi9DMB94QvK
         RUYw==
X-Forwarded-Encrypted: i=1; AL+hErFsJ5Fhu4xM9jUoJZMvlOLRMtYtgZRQ2b1pdGPzxvkd1Xx61HB1ms1mQ6DgBpHHHGH+7Z7YyviRz3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtIu0nLGef6FCQKUKNhx1vcyCkwC2fap5sK2kvNd4TuEFq7I/y
	nSH3m12/Z2LflUwadQvhc6iHUiiFbEZICaU4ftCgGQRqITR/YmPGG0jerJMANOK8L6x2bQqMMSJ
	j5XT3RsshVJADx8uw1z8vGaX036BZlwRlYw==
X-Received: from pgcjt8-n2.prod.google.com ([2002:a05:6a02:8b08:20b0:ce3:ef5d:af29])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:1596:b0:3b9:76ef:21e4 with SMTP id 98e67ed59e1d1-3b976ef22eamr39941a91.11.1797485028225;
 Wed, 16 Dec 2026 21:23:48 -0800 (PST)
Date: Thu, 17 Dec 2026 05:23:48 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217052347.3310313-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Leave port in DPC if link does not go down
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Keith Busch <kbusch@kernel.org>, Lukas Wunner <lukas@wunner.de>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

PCIe r7.0 sec 6.2.11 requires software to leave a Downstream Port in
DPC until the Data Link Layer Link Active bit reads 0b; otherwise, the
result is undefined.

dpc_reset_link() only logs a message if the link is still active after
1000 msec and then clears DPC Trigger Status anyway, releasing the port
from DPC in violation of the spec.

- Fail recovery with PCI_ERS_RESULT_DISCONNECT and leave DPC Trigger
  Status set if the link does not go down, as is already done if the
  Root Port stays busy and in dpc_handle_surprise_removal().
- Log the timeout at KERN_ERR since recovery fails.

Ports that don't support Data Link Layer Link Active reporting are
unaffected, since pcie_wait_for_link() always succeeds for them.

As with any failed reset in pcie_do_recovery(), recovery aborts via
report_perm_failure_detected(), notifying drivers with
pci_channel_io_perm_failure and emitting PCI_ERS_RESULT_DISCONNECT
uevents without calling slot_reset() or resume().  The kernel does not
clear DPC Trigger Status later on, so the Port remains in DPC until
reboot or until DPC Trigger Status is cleared manually, e.g. by writing
1b to it with setpci once Data Link Layer Link Active reads 0b.

Fixes: 26e515713342 ("PCI: Add Downstream Port Containment driver")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I haven't seen the DLLLA timeout itself on real hardware, so this is a
spec-compliance fix.  On an arm64 system with a Switch Downstream Port,
normal DPC recovery is unchanged.  With the Port made inaccessible just
as dpc_handler() ran, on a kernel without the all-ones fix below, this
turns the false "device recovery successful" into a DISCONNECT after the
1s wait.

It applies independently of "PCI/DPC: Don't act on all-ones register
reads when handling DPC events":
https://lore.kernel.org/linux-pci/20261217052303.3309095-2-rathodpriyank@google.com/

 drivers/pci/pcie/dpc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..e98693817d77 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -152,8 +152,12 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 	 * Wait until the Link is inactive, then clear DPC Trigger Status
 	 * to allow the Port to leave DPC.
 	 */
-	if (!pcie_wait_for_link(pdev, false))
-		pci_info(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+	if (!pcie_wait_for_link(pdev, false)) {
+		pci_err(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
+		ret = PCI_ERS_RESULT_DISCONNECT;
+		goto out;
+	}
 
 	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev)) {
 		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
