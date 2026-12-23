Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798048762;
	b=pqk5pCoqweLuMluV5dNnDn0kMAwm5KCWhJhRT1fcYBG+nstCuHGGqxtRzhKuqmR+WBlr
	 fja3HoumsNceNrLoFlD2cgdqoR/y1JW64GkmcWnCsTm7pzfLXPJoej68lfcS7ywN1xVoW
	 AtPvYuGQjdSTBe1jRW0e9bk1JN58FIVt+mXHAwJGp6oyRBSaGv5f76GebzCKJKZgm6Ddb
	 Kg5ooC29u8fXt/IEP4QqCaWTioHHDzWMSl/sHdk1pJkiObf22/bu3eabO10bFdFOBWr4H
	 MD9alxKq9cUpAzOmi9CA5V5eX2zg/PBxY/2ZbSiwieyvx/arCYy3awceqKExfxht4pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048762;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KFoC7LLvLEofXG6nffrm+ajDhOWOS307J2wMyWkCTmw=;
	b=0Cpr6aG6R3ohOYsXJl83S1n6o3zFxq3cBeN171/mYY5YdIt38Ern6CmlAOYfVR7m49oM
	 iAiNPrXjxYXt5FQ734GDUgN+NTVtz9H7pr4Uvz/4IWy7lGOSNIZPs5dNBvzJznWzlDLhV
	 qVVe9ua2jf0KjKSK0CnV3UxL2BKhyfpPLOasU3cdhnmXASr94RZzQhic5CkIRpJ7/+U95
	 lFKLZF6ISgjWUGmSUlFhmJbndXCNQJw9ssv0OUROw7+sKfqwAybt+RaKJNQfGeiRDVj/u
	 KOUd1h+XKr40oKbFmYukLPo+VVZEuit4X4q2Wczp3gJ2dFK4BQfMA871GvP1HVh0ksw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niAkK4Dt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA44606A687;
	Wed, 23 Dec 2026 17:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niAkK4Dt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798048761;
	b=VhfmioFqzytQnUXwbYqKR4UFeBKXv2W6Xbn+rxl04nv/k8RtgJsvY2Q81US/Dj/96sUo
	 4/EOhKMinMqE3Mkt2NP2wluSphq24wwLVBHxn5sZW4fURLF4m7RsYRZR4MbDUW15sVmsN
	 W+rOoXJg4G4aDj4Nfyt/MBDxwfcT3IE8eHdUH+UNQidoTPZz935kZOzyqS2AsrsHdh0iE
	 xcJdra4Kg5s1sTYM0MXZylrCWA+dyh7UZ6Fk5Mk2yS35r+ypm2xkHOV8d2N8+C9aeb9hP
	 G8GRcxGDPRsReCqYn45izBODtlHvtB9KQBIN2od7af+Me2gdPJclct/hSRvk3oAD7kg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KFoC7LLvLEofXG6nffrm+ajDhOWOS307J2wMyWkCTmw=;
	b=EKjolQHRjKFuOFEb0EcQO0flNOUhVLb+eCVTOYeEcTseJMOiHs/snAXxK/uvUAWNI+TO
	 yNsDDMVutHzCuProVfLcMbbKOvUg2akpRpHmOiybGW8nAsFXX50Z0ukYYBaUBJTFtZmV+
	 bLmTDDVU/Ep9qwtnLIIJAwdaeApWfKG3qRjBF403ZF+fU5Kg7LOczMbVeK4o/ruFp5pJN
	 jR4JeTdg6G5FNwimLeX40PxaMcgz30dT4klDrelI189w5mWGT8yrjxN5wh+J5DOEXg572
	 yliFp3cZzu5d3cKjo1w52lHxoloUHaZ2XZoczBI498M8UvcBQxjXd2WysnwK2/xfomQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F6351F000DA;
	Wed, 23 Dec 2026 17:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798048761;
	bh=KFoC7LLvLEofXG6nffrm+ajDhOWOS307J2wMyWkCTmw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=niAkK4DtaDkdNZY4MlQfwo9eIZGqO0pm5Acbxlbvf1Kdic+APbqBQ9HdPCr4BrJ3s
	 mdT1U1FOup5fdrPe1HFtHfN9SLv9f0zmkcVt+Yrj9/hd82ImNJinnarQxH34XB4O9e
	 LU/zpbEluyfpU2d/0Z+BfsK0k2bS9+W8uYQqYy8ahFAS2ePp5m4aSuraHiq5ubxDPQ
	 AMDPrW6w1ca53v7HK/GkL6UCfASHfD4cq80VX1KjmgosuosFBCGrLl2JZauiBaWOeG
	 Ukh874UpPEjfVp4NFoUJ64HGvw50S+E7JwvFNm8FfvJMnY3ByWTXeDnW2Len1r4mGx
	 S7mJ5Xa/2czGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63FA7570B3;
	Wed, 23 Dec 2026 17:59:20 +0000 (UTC)
From: Joshua Warren via B4 Relay <devnull+joshua.s.warren.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 11:59:19 -0600
Subject: [PATCH net v4] net: atlantic: drop redundant PCI state restore in
 atl_resume_common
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
Message-Id: <20261223-atlantic-net-v4-v4-1-ede15a635648@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPcLLGsC/yWM2wrCMBBEf6XMswt1exH8FfEhjdN2i0RJYhFK/
 92oj2eYczYkRmPCudoQuVqyRyjQHir42YWJYrfC0Fr7o2ojLt9dyOYlMMvaSj3SD0677tQQxXp
 Gjvb+FS8oH1z/Y3oNC33+trDvH7W8qrx4AAAA
X-Change-ID: 20261223-atlantic-net-v4-0fecba25573e
To: Sukhdeep Singh <sukhdeeps@marvell.com>
Cc: Igor Russkikh <irusskikh@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Lukas Wunner <lukas@wunner.de>, Bjorn Helgaas <bhelgaas@google.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, linux-pci@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joshua Warren <joshua.s.warren@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798048760; l=4747;
 i=joshua.s.warren@gmail.com; s=20261219; h=from:subject:message-id;
 bh=aNqTHOEkXhed2OIYdZ5llnrP47edCXuqcNSiHBDqjLI=;
 b=FEML+6f7YscU2/ZMCw7rw54RScp6aA4mAA2G4SbQFx3o7d+gOuHGJAiKfFyWmn/u1zhXWQ+eE
 YrTN9jTzU6WB3WQP5hQlpT9r8zEiNdmzDoEzMVuX3rvUTLv/vLOnC7M
X-Developer-Key: i=joshua.s.warren@gmail.com; a=ed25519;
 pk=gWXk6dgJENx57crDiv+dwLFKB9yZU9q6+oi/N54jOuo=
X-Endpoint-Received: by B4 Relay for joshua.s.warren@gmail.com/20261219
 with auth_id=1933
X-Original-From: Joshua Warren <joshua.s.warren@gmail.com>
Reply-To: joshua.s.warren@gmail.com
Content-Transfer-Encoding: 7bit

From: Joshua Warren <joshua.s.warren@gmail.com>

aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
to save and restore PCI configuration space and power state across sleep.
aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
unconditionally calls pci_set_power_state(pdev, PCI_D0) and
pci_restore_state(pdev), originally added by commit 8aaa112a57c1 ("net:
atlantic: refactoring pm logic").

Before commit a2f1e22390ac ("PCI/ERR: Ensure error recoverability at all
times"), those redundant calls were harmless: pci_pm_suspend() cleared
pci_dev->state_saved before calling aq_suspend_common(), and
pci_restore_state() returned early whenever !dev->state_saved. That commit
removed the early return from pci_restore_state() and added
pci_save_state(dev) in pci_bus_add_device() at enumeration time, before
aq_pci_probe() enables the device and bus mastering (pci_enable_device()
and pci_set_master()).

Now, if system suspend aborts after dpm_suspend_start() and before
dpm_suspend_noirq() (for example on an early wakeup event, another device
failing suspend, or pm_test=devices) without an earlier suspend cycle
having reached pci_pm_suspend_noirq(), atl_resume_common() calls
pci_restore_state() and restores that stale pre-probe snapshot. While
already-assigned BARs are left untouched by pci_restore_config_space()
(force=false), PCI_COMMAND reverts to its pre-enable value (clearing
PCI_COMMAND_MEMORY and PCI_COMMAND_MASTER) before pci_restore_msi_state()
sets DisINTx+, leaving PCI_COMMAND at 0x0400.

The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
driver reload and PCI reset.

On normal resume, thaw, and restore, the PCI PM core already restores D0
and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
atl_resume_common().

This issue was observed in production on an Apple M5 Max MacBook Pro
running Linux with a CalDigit Connect 10G Thunderbolt-to-10GbE adapter
driven by atlantic, where it reproduced on every sleep cycle. The fix
was tested on the same hardware and resolves the resume failure.

Fixes: a2f1e22390ac ("PCI/ERR: Ensure error recoverability at all times")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
Changes in v4:
  - Update Fixes tag to a2f1e22390ac ("PCI/ERR: Ensure error recoverability
    at all times") and reference 8aaa112a57c1 in the commit message.
  - Clarify that pci_restore_state() restores the stale pre-probe snapshot
    saved by pci_bus_add_device() (reverting PCI_COMMAND to 0x0400 rather
    than zeroing already-assigned BARs).
  - CC linux-pci, blamed authors of a2f1e22390ac, and Igor Russkikh.
  - Rebase onto latest net.
  - Link to v3: https://lore.kernel.org/netdev/20261219-b4-atlantic-net-v3-v3-1-554ff351e8e4@gmail.com/

Changes in v3:
  - Rebase onto latest net and resend without mail-client line wrapping.
  - Link to v2: https://lore.kernel.org/netdev/CADjP6_BWD0opw9QBK3hANUUzkTG+cvOMJW-LA_FTGGZZiSyRfQ@mail.gmail.com/

Changes in v2:
  - Rebase cleanly onto latest net tree.
  - Document production discovery and hardware testing in commit message.
  - Link to v1: https://lore.kernel.org/netdev/CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com/
---
 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index 8b54fce96844..3b7eb2ad7117 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -400,17 +400,11 @@ static int aq_suspend_common(struct device *dev)
 
 static int atl_resume_common(struct device *dev)
 {
-	struct pci_dev *pdev = to_pci_dev(dev);
-	struct aq_nic_s *nic;
+	struct aq_nic_s *nic = pci_get_drvdata(to_pci_dev(dev));
 	int ret = 0;
 
-	nic = pci_get_drvdata(pdev);
-
 	rtnl_lock();
 
-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (netif_running(nic->ndev)) {
 		ret = aq_nic_init(nic);
 		if (ret)

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261223-atlantic-net-v4-0fecba25573e

Best regards,
--  
Joshua Warren <joshua.s.warren@gmail.com>


