Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422371;
	b=YsvFW80KziOtfdfVAM4l5KgQitwBAeckmkYpLB+6c2Gj5zN2aUvKMHJ2q/nRfp1u3Z9x
	 uS8GsiGEN0KJSQDZ0eANA5Cd6/oOOvCiODUsPsrOAvKn4WtY4YBqoRaouxknJdbRoVUCc
	 +YjeUuYmKqsElorFoEPYe4Uhw9kwQLlI7i4EyqcRhNlwjDq3vU1xE4yvSBHbpByABnnz9
	 pVAf0k8RvErPlL9DEnvwFYK0YAsRxkkzzTOoTa4gjIAqmNOtYNm+doQ94c7SX8U/l7Nxe
	 7XIN+O3vml8FcMhEu1B/CoKRtH+WeZtkd1JBTYInXKKnUDTlwOcrHSUnH7S+nXEQfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422371;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=xgzIqcgjJDkwMK7o1kmLuupHA+MlliEMIiyw8EPlJCw=;
	b=h8MdyzEL7LLV2U/KzMReXgahjUsqKClhPYghxK88Yx7sJCWcoufKwRZvb3KCxJ/wfJzB
	 X4fFAXpmAskUHdxfS5na6HFpmrI/Ulao9Skd185EdXWAlBfLq2anJjMdvldWKxenrkblT
	 wT7e6mmoEiSh8jCN1fEhhmwby+Xqvrm0YviJhrTFRaV6Osp7UXDkQr6G2+ouwkavv6L7m
	 boWPkI7zhjAS1f0S6hXFIfOQv0PCmQCIPc8hpe4WGiaUyG/dbw0G9nqyy4O6i27Ow7J3d
	 G2BhB3dx++8xrxNLU9HqpDJIC4I5b/cl/8pqMPpKXN4S9zmqvfUoLiJbV+7TBPpf9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G5NAiZKs;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AC0606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 11:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AC0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G5NAiZKs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A2EEF4E419E0
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 11:59:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 703CC60887;
	Wed, 16 Dec 2026 11:59:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0208B103C1BE8;
	Wed, 16 Dec 2026 12:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797422363; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=xgzIqcgjJDkwMK7o1kmLuupHA+MlliEMIiyw8EPlJCw=;
	b=G5NAiZKsKr2sAYJXjlVkGUKJj2m8tr/bCpXehTREB+XhvtP2G/7AeWIrTO/AlAq/YToBB+
	Od/GmGGT4y8UA4MbZ4F/OKA8Je9zL271k8hoauKsA0QbfI/2MWkIfYdtC8cxQFpkeTzjem
	Fni7hRoj6i4kg4g25btb+9vfJ5m44qDHbWIbGJCjq/4mrYA6KlHWZtcU/j67/lV+D0Ccvn
	m/8EHdnuBxeNtq6pOP3tMZE3gp4Txe8ot260gKCyPNOl2PFAKWc10jKhumOOVnnHlLbgQL
	DA6hMPZW2KeriWAp5AH9ikERajOgQM7H63IYqAxmxCYpp3+yFY3ZyhigZ5r8KQ==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH 0/4] PCI: Better handle hotplug after root port reset
Date: Wed, 16 Dec 2026 12:59:01 +0100
Message-ID: <20261216115906.103709-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

I am working on a root port MAC driver for the Marvell CN10K SoC
(which is not part of this series). When unplugging a PCIe card, the
driver gets an IRQ and triggers a hardware reset of the corresponding
root port, which causes its config space to become temporarily
unresponsive.

This did not play very well with the hotplug code, which was probably
not designed for an unresponsive controller. For starters, pciehp would
fail to process the link-down event, leaving the unplugged PCIe card
enumerated (and of course unusable). The first patch fixes this issue.

Then once unplug was processed properly, any subsequent hotplug wasn't
detected, because hotplug support wasn't re-enabled on the controller
when resetting the slot. This is addressed by the second patch.

Following that, once unplug / hotplug were working correctly, I noticed
that the NVMe card I was using for tests was only running at 2.5 GT/s
after a hotplug, vs. 16 GT/s before unplugging it. I fixed a first issue
where pcie_failed_link_retrain() would leave a discrepancy between the
configured transfer rate in LnkCtl2 and the cached 'cur_bus_speed',
which is my third patch.

Finally, after noticing that my NVMe card would still run at 2.5 GT/s
after a hotplug (which means that patch 3 was not enough for me, but I
still think it is a valuable fix), I added a change where I bail the
failed-link retrain if I don't detect a PCIe card plugged in a
hotplug-capable port.

I decided against using Fixes: tags, as I don't think they are needed,
given that my usecase (root port being reset on unplug) seems to be
pretty new (?).

Cheers,
-Paul

Paul Cercueil (4):
  PCI: pciehp: Handle hotplug ports that are temporarily inaccessible
  PCI: pciehp: Re-enable notifications after slot reset
  PCI: bwctrl: Fix failed-link retrain leaving link at 2.5 GT/s
  PCI: Skip failed-link retrain on empty hotplug slots

 drivers/pci/hotplug/pciehp.h      |  1 +
 drivers/pci/hotplug/pciehp_core.c |  2 +-
 drivers/pci/hotplug/pciehp_hpc.c  | 58 +++++++++++++++++++++++++++++--
 drivers/pci/pcie/bwctrl.c         | 14 +++++++-
 drivers/pci/quirks.c              | 13 ++++++-
 5 files changed, 82 insertions(+), 6 deletions(-)

-- 
2.47.3

