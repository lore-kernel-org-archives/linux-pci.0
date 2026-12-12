Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082880;
	b=n20ASrfO9U29t5K9FXkdJRTPwU6x1oG+N8qBKKD1Uw39kFKqYo1MUwGKktevLOrcONaI
	 c72NpSAjmi8RKAtMgrAdxif7ehGTKW9TbfxLfshbDDvYjoq308R2M8WzVSN+Uf9YBA0jC
	 ctsAtRcIqyRXZQS9Ug4Sq5/btOI4N/nQAjMxSkABpbDeRc7tI4RlLDrpnWjdpYoDG6ZH+
	 fPeh6P6LYCoxKmQ0qsZUroNeacQLf0ID1BVOoaDUCm5gCfCQlPa/9kybIEKxW/YdL/9Uk
	 gj3Gz6rF4Svf1bBEXQ4T2a+DRSx/5l7uGuUlU2nXFXXPcLC+tKFesQ7rKfCYEuaJ5WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082880;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hCL+y71tDMCXg92Y1Nuif4JkST8zh2BWehTs/xK/f/4=;
	b=KiwBUu8xK4FFm3tagDXkz05K1lqYkIWiELECRTRnh2hg/NTynwxVRzz9kKjT2k/nIqeE
	 bkojEiA6mhqZcIHOHJE9lM82I3CxlJtPPr6cogyRCTfjYbiMRBFORstuLuIkvKCR6xrNo
	 V0tLFzjtrqbrx4WylR2Hh+84dG55rusRRqrr7zhctRm5Ff9qxnRYOWkbW8abAqmSiedmd
	 A2jQQBSaJd32pK31pKKjreZ+C2JmWpSnOavy7rozuSejF+Dp2nK6cUVVW9sbTaKNalXea
	 2MiBepENkk5sX8jH+X2N+PAfBni61el/2IxfVDu7x4V+sMDkH8aPXuOGltAF1RAxbFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn3cIRw4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6E1606A32C;
	Sat, 12 Dec 2026 13:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn3cIRw4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082880;
	b=aYFmy45252aTyGrG3HkT4calc477afUQzFopPwpFK1cIxklIv3kBv6Gb92VBUesoOwuq
	 bU2L5zUfgDP1zapfOg2bukWiVays8lMdVL5tlEjrPNKr+sEt7B3PpRyH26Ea0iqg90lXD
	 cbO1S4kdldw3NIRaxUoEHKJ8eEBKpHiVVF/lBvAn7ku+WZMi/LiriOg455G3k5/G8MlRv
	 H5sAgLnDGhAwjGUBKloh0r2YZ8F5vTU+NJKUfVicrc3KbmZ6+9rHmr9cpqIpVks+R3OND
	 bDSId0gnhNhk/NBBuwZ4K0IImOTeWwkoIFfBL8/l1pnE8z5o5VE5jNU3GNfKKwnB9WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082880;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hCL+y71tDMCXg92Y1Nuif4JkST8zh2BWehTs/xK/f/4=;
	b=x9TaVXc/qvm4l86s1Nvqt5q8rWXZWhHPOFkyG9fbrnwPVBogMi8B/welDOlSRJH7QFSW
	 HJ66DewAIdrrbAtTBNWkML9SGJOSjhMhMtrW1HXwA1zWo+/CH+q9PJy84fTOFeyz4mfhH
	 XuXw5bBylwAvR+O2gOsfc/l9q2Khywrb80x7MPWJb/8qGQ88io69ohajTKT22f+e1/zzf
	 7QK1yCEebPtYLU7eJevb33D1DPuLqc8DjHfrNXWGgQ1wcguy6dKEGFTgVmwXyt+UIB9pG
	 glZExZJ0mYzXExm4qObY3MuZ361ilF22nskJEYmIgCRYQ7bb11ojsTekubEPlwXXM3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24AB61F01565;
	Sat, 12 Dec 2026 13:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082880;
	bh=hCL+y71tDMCXg92Y1Nuif4JkST8zh2BWehTs/xK/f/4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nn3cIRw4kQIDjZqhA0Gy4tXyx1IVTptlLWzk8hlOs5U3o3Gke2/SP6MeApZdN2QiE
	 GG2jkyiU0D3J6WyDI1AOhWgYSjSS9J3ccmVM8pIDpMK0MigU3yXyS1K1vRcD+W7Xqv
	 2qID/xxPoUeRJd/d1bLRffD1cZfN9op+EJ/Em8xzsqx6mau9057eV4HRHq0KkXYnE2
	 ncUVPA+bcD/pXpuZQEPaU3vIX9MbjDQdumW7n8KdzYG8YqQ3ndWH4no5ta3K7RfunO
	 6iG/vAdEVbxcXlS7cxhMmXFJfIed/oTrTbTeVb40c/5x0ncjpqiMsTkbvrxWSByrDz
	 ACq7btxh/RcZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5DF452EA0;
	Sat, 12 Dec 2026 13:41:18 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Sat, 12 Dec 2026 21:40:47 +0800
Subject: [PATCH v2 2/2] PCI: Disable native PCIe port services on and below
 Sophgo SG2042 root ports
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-sg2042-port-services-v2-2-1743d0a56c9a@iscas.ac.cn>
References: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
In-Reply-To: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Kees Cook <kees@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Chen Wang <unicorn_wang@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
 Yao Zi <me@ziyao.cc>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, linux-pci@vger.kernel.org, 
 Jonathan Cameron <jic23@kernel.org>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082877; l=2887;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=v3D3RgEL/jUr0iQV6+W/zk1oOKjWgAqxD7nw+J47GSc=;
 b=i5f/Y1EBaKa3/w64ww6cUfJ6K6/Qpxgl/sr9xb9+7wc4HJZe3TU/YC8VdSrkuoHM8CU73X4VS
 4T0qo2npmxFBEgpINh0uZTJdFJ29p/hPiMpEiftQ4WVyZrDPQpaiihz
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The SG2042 MSI controller has 16 vectors. Each vector is one bit of a
single doorbell register, so the controller does not support multiple
MSI. The SG2042 PCIe host binding and driver provide no INTx.

portdrv allocates one vector for each port that it binds with at least
one service. On a PCIe switch, portdrv binds bwctrl to each downstream
port, so each downstream port allocates one vector.

On Milk-V Pioneer, the on-board ASMedia switch has eight downstream
ports below one root port. An RX 6400 card adds one more downstream
port in its internal switch. These nine ports, the NVMe drive, two USB
controllers, two Ethernet controllers, the SATA controller and the GPU
audio function allocate all 16 vectors. amdgpu then fails to probe:

  amdgpu 0001:03:00.0: Failed to alloc msi vectors
  amdgpu 0001:03:00.0: sw_init of IP block <navi10_ih> failed -28

With pcie_ports=compat, 7 of the 16 vectors are in use before amdgpu
probes, and amdgpu gets past its interrupt setup.

Set PCI_DEV_FLAGS_NO_PORT_SERVICES on each SG2042 root port and on
every PCI-to-PCI bridge below it. No root port or switch port in that
hierarchy then allocates a vector. The quirk does not change the
hierarchies below other host bridges.

Fixes: 1c72774df028 ("PCI: sg2042: Add Sophgo SG2042 PCIe driver")
Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/pci/quirks.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 4a02fc80755da8888bfecbc7aded0c0804be95e9..c0feac1bb402edf60ff2281318141027cba8a667 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6596,3 +6596,27 @@ static void pci_mask_replay_timer_timeout(struct pci_dev *pdev)
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_GLI, 0x9750, pci_mask_replay_timer_timeout);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_GLI, 0x9755, pci_mask_replay_timer_timeout);
 #endif
+
+#if defined(CONFIG_PCIE_SG2042_HOST) || defined(CONFIG_PCIE_SG2042_HOST_MODULE)
+#define PCI_VENDOR_ID_SOPHGO		0x1f1c
+#define PCI_DEVICE_ID_SOPHGO_SG2042	0x2042
+
+/*
+ * The SG2042 MSI controller provides only 16 vectors. The SG2042 PCIe host
+ * has no INTx. Each port that portdrv binds allocates one vector, so keep
+ * portdrv off the SG2042 root ports and all bridges below them.
+ */
+static void quirk_sg2042_no_port_services(struct pci_dev *dev)
+{
+	struct pci_dev *root = pcie_find_root_port(dev);
+
+	if (!root || root->vendor != PCI_VENDOR_ID_SOPHGO ||
+	    root->device != PCI_DEVICE_ID_SOPHGO_SG2042)
+		return;
+
+	pci_info(dev, "SG2042: disabling native PCIe port services\n");
+	dev->dev_flags |= PCI_DEV_FLAGS_NO_PORT_SERVICES;
+}
+DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_ANY_ID, PCI_ANY_ID, PCI_CLASS_BRIDGE_PCI, 8,
+			      quirk_sg2042_no_port_services);
+#endif

-- 
2.47.3


