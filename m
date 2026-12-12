Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082880;
	b=whCt2NZkZ9sh2N1pAO1OfDbHrm2Wrn/RodNpwa8McO0a/fjyyAZaRfPDJz7a1KtFjs6U
	 IZ60dgwdbD/U0JX/BsOMrbQyiesEjMr06m7Q189g8NJs1UWe0OrFnYwDT8WOnKjCNeWUt
	 25NroihYUp0/j+xAndDDvTEjSWS66BrqzbSDdnEjjK8KIffYMXxqVDpROiqbqnJ3Lbve8
	 JGxdLIRz69vt+XhiMITDUOsBpZAlWtBzagjfFuGFWAiJXrOgNveAZdELjJCbolMmdze7f
	 dWUUhMvDFkhEHKUGR2BfTSVVaU06X/ZU2dxAAavmj4crSHnQj8jIObW049z726QLJ2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082880;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YsMgqlI3+zA9fQLxAu4Ui1DTnBK72UQZK4wgssc7V2c=;
	b=Vducvg/l9UKQv3mQTKdVXH04EoNUqmxXC9fixEZFQeIycxSdmVMbhxgUY/a1RjyT3YUY
	 jV25llX/Gi18uDfzGxn5++W5L/AxaasT+dzmyY1BCmwwmTQ4la+a1U/XyMdRZd/4ETpiy
	 2qQq449IxS0p9G9IEIKmgNiq1qisr+iNLLAzSHtepOlERmZ+2FFlAtWPc9/RK+J2EbGZ0
	 gSr0wo2X7ZtthdEK/gzDgQ6zlNWy9J/w6e3HnMsdUqi9XEk/j/gJPElZX56o0m71+V67E
	 2tUXjqGz5kAf5YJTQXKdiLXG1/IeKeIzZtqBFwwMopaECXbQVmjHp38DbkOIUV/L/tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd+cd11h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346F0606A32F;
	Sat, 12 Dec 2026 13:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd+cd11h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082879;
	b=VJmYoC6ABAOZ75AhHrMq70l4VfA0lDHuLdWkeFsru4rlpkej+wrZm5BiBVruhoNQnB4b
	 TAVpzPeIFJyie+Oxf43TAkEoGhhevcyFMDuqWNjwblVIpHyD1SRiOz1mToUnmnjsZxM0k
	 BbDuhf2hm2D9qkAl4gW4Rv6fUFtvp809uIDBxZwOdck/Pc4wpt2uJPEvBeT7+YN86aTml
	 nEPtqX/8sMvsDCjIYSdIQIIRE8Q6lzpMNXs4tc4ZUpcsQF/w1/9joqKjL2oVyTicxsuFa
	 jTLoVbgYrv16reWDejPw82kLBAwijbl8KCgbCWk4PMrW0mSE4+q17ts1NWijrA5u3RA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082879;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YsMgqlI3+zA9fQLxAu4Ui1DTnBK72UQZK4wgssc7V2c=;
	b=1rWFylplv8/tN5zPUOmNUShqbw+vMPs+W8fVd0b0XvbFFuz9DK+AbJAl3C1ioprECEw/
	 UtrprHRaOzaeMNR7j5qwHAP8KEIuU/PD08tB/s2jXnFbwRBuALKCuoqUyU55N0OD4rNwY
	 Te4iaSf3xJlIqzimbkLkEly9qN/qCEX5Ugu4aSMb3xWracj/f0uMRQppRkV+q0BVoFHRp
	 GKMV62Ok9qRMSur7WvWgNfAWXArS6NsEwoAH1L9Wl1wWh2CVDgQSWnNA1jgQFvYgtZd+2
	 /PZHKovfXg0dX5sNCpkTEnOQVp72vCOdzTXOf1pe4G+B1DAzKHo1SdxgT17yvqy7EzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7E461F00936;
	Sat, 12 Dec 2026 13:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082879;
	bh=YsMgqlI3+zA9fQLxAu4Ui1DTnBK72UQZK4wgssc7V2c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jd+cd11hWXYM2Uk+6WI5KUS0Rf0q2yLGKSmbKKo9zZ2RRUE0EPY4EbDdthWbIeokW
	 yOuYWB5+3xu/qakY5ID2Q6ymFNnFhj8zjclnM9ySTicP8svDA8zdu71iFM5y8MrpOB
	 uNLxUCI2HcymT39E3hkayEIvz/ywqaxp8KhYYoaxAsq+J8ns3PC9ZfW5t0+zowR5oD
	 wN0YuF25JwFkB2HSy2myT2YvayqbiCtt0e1LxgX91IVILbp66WnDG5jYkayX+v4yVI
	 9Gu/ReYpyR7uPgwb/v9YBt6WY1J5J0UuxAUTQnTKSiPTaZGTNtwBbWQUcvNBp8PIHM
	 zAKpv8315lOhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4960D52E9C;
	Sat, 12 Dec 2026 13:41:18 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH v2 0/2] PCI: Disable native PCIe port services on and below
 Sophgo SG2042 root ports
Date: Sat, 12 Dec 2026 21:40:45 +0800
Message-Id: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN1OHWsC/x3MwQpAUBBG4VfRrE1dQ5RXkQXjx2zQHUnJu7tZn
 sV3HnJEg1ObPRRxmdu+pZA8I12HbQHblJokSF1IITxW7IuESvjY48mJX6ZwDjrWTQnVAaCkj4j
 Z7v/c9e/7ATd3nZlpAAAA
X-Change-ID: 20261212-b4-sg2042-port-services-0cb673eccaee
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082877; l=3206;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=uVQmZMGqqyrzq0iwMWGwiDO1Ha43FyarAeW9Ex8BKu0=;
 b=vGi5ulRmGHSrnskdUiMRrAcKTWZxzZO6HPDPTw1OpD4moospTqJxG2NZYp9PgOYHn3U/27Z4a
 9CImPPitPzUB5mw1KAKl4nuXd+zp2PrfF6tfexPZgAQG7cRpi6Ul2xq
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

This series stops portdrv from binding to Sophgo SG2042 root ports and
to all PCI-to-PCI bridges below them. Patch 1 adds
PCI_DEV_FLAGS_NO_PORT_SERVICES. Patch 2 sets it from a quirk. Without
this series, amdgpu fails with -ENOSPC on Milk-V Pioneer with an RX
6400, because the switch ports and the endpoints allocate all 16 SG2042
MSI vectors. Patch 2 describes the vector shortage in detail.

Tested on Milk-V Pioneer v1.1 (one SG2042, four root ports, on-board
ASMedia ASM2824 switch, AMD RX 6400), booted from an initramfs that
counts allocated vectors:

  v1 quirk (root ports only):  16 of 16 vectors in use, 9 bwctrl ports,
                               amdgpu fails with -ENOSPC
  pcie_ports=compat:           7 of 16 vectors in use before amdgpu,
                               amdgpu gets past its interrupt setup
  v2, default command line:    15 bridges flagged, 0 bwctrl ports,
                               7 of 16 vectors in use before amdgpu,
                               amdgpu gets past its interrupt setup

Regarding the v1 review:

- no_msi on the root ports (Lukas): the SG2042 root ports have no INTx,
  so their services would have no interrupt. The switch downstream ports
  below them would still allocate MSI vectors, so the shortage would
  remain.
- Board scope (Lukas): you asked to limit the quirk to products that
  need it. A user can plug a card with a PCIe switch or bridge into any
  SG2042 board, and a board-specific match cannot cover that case. So
  v2 matches every SG2042 root port and all bridges below it.
- Devicetree (Lukas, Mani): PCI bridge nodes have no binding for an
  interrupt override. The vector limit is a property of the MSI
  controller, not of a bridge. v2 does not use DT.
- Command line parameter (Mani): a parameter does not fix the default
  boot. On SG2042 the MSI controller design sets the limit: each vector
  is one doorbell bit, there are 16 vectors, and there is no multiple
  MSI. So v2 treats the limit as a SoC property.

Changes in v2:
- Apply the quirk to the SG2042 root ports and all bridges below them.
  v1 flagged only the root ports, and the switch ports below them still
  allocated vectors.
- Describe the vector shortage as the cause. v1 described an MSI
  delivery failure. Icenowy identified the vector shortage in the v1
  thread.
- Use named Sophgo vendor and SG2042 device IDs, defined locally in
  quirks.c, instead of literal values.
- Build the quirk only when CONFIG_PCIE_SG2042_HOST is enabled.
- Check the flag after the declarations in pcie_portdrv_probe().

v1: https://lore.kernel.org/r/20260331175658.1015829-1-gaohan@iscas.ac.cn

---
Han Gao (2):
      PCI/portdrv: Add per-device flag to disable native PCIe port services
      PCI: Disable native PCIe port services on and below Sophgo SG2042 root ports

 drivers/pci/pcie/portdrv.c |  3 +++
 drivers/pci/quirks.c       | 24 ++++++++++++++++++++++++
 include/linux/pci.h        |  2 ++
 3 files changed, 29 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b4-sg2042-port-services-0cb673eccaee

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


