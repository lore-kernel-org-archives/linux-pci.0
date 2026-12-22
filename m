Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944282;
	b=kzkaRISioCX4Y36S9iZ1HOW+1RYBG+8lM8mAhQo4+UOKYYSy66dpmXz1pOSrwztAfebc
	 vcM7t4N4/YQwWhOnVZy3iZhjKOyLCZxFNs2prXUYVUAvKLek0n4eId2W+mAaDJkx71NtK
	 XCWTCQ3Sn4NE47+0Zo8M7tvfTnatRJPHtZwxd04rqyueEeh10wnnpnwgTF0eu8R66NmBf
	 VKAhiL+zi6b/442q3vORe4OmkcjOWZinqQ+K6jyCOqNXx+4+HE4e87m7YI2Y9nKo+0ooD
	 097UnPSOrXafwEJQWbkGnAcgv00hKA4FvEyjxPUE95VvRTTK851qLDtL1lwlVqNorsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TDFS+vaFaLy0B/ugbl6f8SSZvc9nLmT3+2DBhzZvdNM=;
	b=rSFXZUpsUlriaa2EFZSTTTnc7PE4+jLDzw+eMmpWna/Xvlo+HPif9FmTu16s2xMsCMxZ
	 /UtYupkoz8CAjrEHS02qmwMszu9h29rkVdLoa8QO4QHgK2OUdHFEcL+Q1tDXNDbcV2oxE
	 eo5EHWYlc9UJWzRgg2hWF/ckbGW81OYIglfrXYiR0aBPYVA3CrBYIgYhsfetzNIKCGmrb
	 N4z3wySXK0nzOWY+WV0XZX7tCSL8wQa7QCA1W0KaRuo4ixUUi/HQSaSKeoYD0rdy8KZGM
	 jZTTNl6LAQ7M/BTehOTglwdVrqHjv+phdD64ocVX+vwUioJJYSlJaSLdlpVyYY914Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVRJAe3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A032F606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVRJAe3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690C71F000DE;
	Tue, 22 Dec 2026 12:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944282;
	bh=TDFS+vaFaLy0B/ugbl6f8SSZvc9nLmT3+2DBhzZvdNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JVRJAe3xY6BEaB50+QX8pg8DWqRmtoDzABbp59aodV4pBs8AVW3TiowWU3UL1tQZ6
	 o0l+epffa5e23enzUhl1Ospj7LwkVWyQ80/vFnounSXTpuk0zIV0h37I+SWZcevOBc
	 FbyOL8pPdR9d+TkyCMC1oEK7BUHchEnrEh7aO/XwUgpOq+YiMvg3wq9fp6+VP57Ruv
	 pV+OA0qGXpLcEA56xDIyZbfmgH1Gmxqi5AoiHsy0nK8nJMS9msOFBoITW3gvELoSn/
	 +4uHVT92jy6x/mHnay85+mkyZDwyB0r/+VWgeXqrM8/SyUObjS9rlbXSjF0+3FgqZs
	 Vya4/kRFFyR7A==
From: Philipp Stanner <phasta@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH v3 3/3] PCI: Deprecate pcim_pin_device()
Date: Tue, 22 Dec 2026 13:57:39 +0100
Message-ID: <20261222125739.777603-4-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222125739.777603-1-phasta@kernel.org>
References: <20261222125739.777603-1-phasta@kernel.org>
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

pcim_pin_device() reverts the action set up by pcim_enable_device(),
namely that the device gets disabled on driver unload.

This makes the PCI devres API inconsistent and confusing. Who does not
want automatic disablement of the device, should not use a function that
sets up automatic disablement. In other words, whoever needs
pcim_pin_device() just should use pci_enable_device() over
pcim_enable_device().

Mark pcim_pin_device() as deprecated.

Signed-off-by: Philipp Stanner <phasta@kernel.org>
---
 drivers/pci/devres.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/devres.c b/drivers/pci/devres.c
index fe69c8c96a4f..47da2a4d60d6 100644
--- a/drivers/pci/devres.c
+++ b/drivers/pci/devres.c
@@ -398,11 +398,15 @@ int pcim_enable_device(struct pci_dev *pdev)
 EXPORT_SYMBOL(pcim_enable_device);
 
 /**
- * pcim_pin_device - Pin managed PCI device
+ * pcim_pin_device - Pin managed PCI device (DEPRECATED)
  * @pdev: PCI device to pin
  *
  * Pin managed PCI device @pdev. Pinned device won't be disabled on driver
  * detach. @pdev must have been enabled with pcim_enable_device().
+ *
+ * This function is deprecated and should be removed. If you're ever in a
+ * position where it seems useful, you should manage your device enablement
+ * fully manually, with pci_enable_device() and pci_disable_device().
  */
 void pcim_pin_device(struct pci_dev *pdev)
 {
-- 
2.56.0

