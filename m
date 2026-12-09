Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843269;
	b=ZNtQdQ6ZCNs7L/5ButgQKTmVstcqg83kB9fEVVLDBA7ezMdkPOPEs2SR+SRMjBcN6LEp
	 eJJD+nyvI+o8rP/kGORY6DOrb5dzpLHM4Zfy8SzfLID5mlengzvZFDPmINBWF5+e/oN5e
	 62PWCgJfRMHOSP2yGiaZapIaWpm2u6KOKC1uxQ43otbFjiS9TbzdYgXRpAO9sqYaFVjaG
	 ctHBrAE/q3W9gc283vcbpAaSKCxcqRawaFKmAJ7IQ07IRUg89ii9PimJs+61OkN7kq7r8
	 UMtmbgkreR3gDVh0NdKdqkE50yvKLkJD2nDWA0WZw240oPi5JtLJZrQEXtW3Oiamxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h2qgJaCDSmlUdhNyAL9OPtsKpJupikzM8Ft2IjQIC9U=;
	b=NkBTe7RTEBNroPHIURu3E+RIjAxz00j6Px0NksLFzMkX4G0Iv1FYuePs08+TQzjKX+7+
	 sXDZyPYk20+THiz6a3lNR55jazJHHp/O1++buwh8GANfgXiJ+wj8apy5SnxxNYJ+oc9Nu
	 d/j7Bg1oVYnrYj6OP4Md2CsOeLJVz1xfWzy/YWAW2IUcu6jVYIO1AM6gZwlAcmYLCFsrr
	 xppF+5e8GdLRMGaHdjJtqANa0WvppgONDn8ldfKTCn1OE6yzBe+ianSHF4BLydjnPla6A
	 a5eJYzdH9OlAFoxva9kzEJhOPzbK2FNfFE2bquzK4svZn3kxKCejF7goRmvK1FJQQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf2Eh7kr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057A4606A325
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 19:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf2Eh7kr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 579481F0092B;
	Wed,  9 Dec 2026 19:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843268;
	bh=h2qgJaCDSmlUdhNyAL9OPtsKpJupikzM8Ft2IjQIC9U=;
	h=From:To:Cc:Subject:Date;
	b=Bf2Eh7krMmmI9RdBQHuQ/DsZbmXw43hhbenYvag/6GXYH8icq3sIuHVGYS3Ajdzgd
	 tr3WQrKM4NUoqJZpx6FHT+shT21BOECj9Ce42JaOXsTmxHaZvS0YrILlYcRh3R3EaJ
	 F1Q+5PIsnRf59VG0beR21PEBURESGFBofFWYhv0KKkklNIZMXJ2tj6LMBGxaD8+YUq
	 P4kj8FxctNP1scEtInIto9XhfxBQt2WcZX3LqllhTPPEZOEg3MXL4J+9bgNhJZQmFx
	 8P2yx/ezb64f9hZk/4nOI85wZ52aoRz48guqYDvoG5ydYY78r+7YYKSDFgKYQPufQT
	 ThjuxPGdHJrXw==
From: =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <mjg59@srcf.ucam.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI/sysfs: Move lockdown check to pci_write_legacy_io()
Date: Wed,  9 Dec 2026 19:07:45 +0000
Message-ID: <20261209190745.3877408-1-kwilczynski@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, pci_write_legacy_io() lacks the security_locked_down() check,
so writes to legacy I/O ports would succeed even while the kernel is
locked down.

Commit dc76258d0132 ("PCI/sysfs: Fix out-of-bounds read in
pci_write_legacy_io()") changed the context lines around the first hunk
of the patch for commit 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to
legacy I/O and memory handlers").  Each hunk then applied with fuzz to
the next function:

  - the hunk for pci_write_legacy_io() applied to pci_mmap_legacy_mem(),
  - the hunk for pci_mmap_legacy_mem() applied to pci_mmap_legacy_io(),
  - the hunk for pci_mmap_legacy_io() applied to __pci_legacy_is_visible().

While the kernel is locked down, __pci_legacy_is_visible() returns
-EPERM as umode_t (0xffff) before pci_legacy_has_sparse() runs.  The
sysfs clears SYSFS_GROUP_INVISIBLE (020000) to produce 0157777, warns
for each legacy attribute:

  Attribute legacy_io: Invalid permissions 0157777

and masks the mode to 0664 instead of 0600 for all four legacy
attributes, so all users can read legacy I/O ports through the
legacy_io and legacy_io_sparse.

This, move the security_locked_down() check from __pci_legacy_is_visible()
to pci_write_legacy_io() so writes to legacy I/O ports fail while the
kernel is locked down and sysfs creates only the applicable legacy
attributes with mode 0600.

Fixes: 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to legacy I/O and memory handlers")
Reported-by: Jiri Slaby <jirislaby@kernel.org>
Closes: https://lore.kernel.org/all/8a8fc5b8-cccf-4849-a0f4-b7878f1de511@kernel.org/
Signed-off-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/pci/pci-sysfs.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
index 6669e9ad5bd3..d337b9649f87 100644
--- a/drivers/pci/pci-sysfs.c
+++ b/drivers/pci/pci-sysfs.c
@@ -954,6 +954,11 @@ static ssize_t pci_write_legacy_io(struct file *filp, struct kobject *kobj,
 {
 	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
 	u32 val;
+	int ret;
+
+	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
+	if (ret)
+		return ret;
 
 	/* Only support 1, 2 or 4 byte accesses. */
 	switch (count) {
@@ -1035,11 +1040,6 @@ static inline umode_t __pci_legacy_is_visible(struct kobject *kobj,
 					      bool sparse)
 {
 	struct pci_bus *bus = to_pci_bus(kobj_to_dev(kobj));
-	int ret;
-
-	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
-	if (ret)
-		return ret;
 
 	if (pci_legacy_has_sparse(bus, type) != sparse)
 		return 0;
-- 
2.56.1

