Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556113;
	b=YOVmkxnc4RwApL5pmhWKQ7OnAxmdh8TNJWQc4SIrzffZTnKqsp/O4aFlHS0z8HikmNj0
	 kzW2AxvosFZtkZKjLYhocGsL5VRxz/csgMP9C5auOG0PXsPFTMOJ51wLGQ0L58artAnPc
	 RB14Gkd8iVUYBRSs4ywWL0IRcb8l9ikNS6K18Lby+A/CyMLivlrybI3dY7qp/sOScgD1s
	 R7N1u5/uYNx1oI3GFWcWKj7jg7ummv/H+PPI0PrhKvSVdCOzB3IguIrZ5DMgXRyCeC7RO
	 mWshClKJ46g10REDOntyJecajSQa31M+5kOy4DStGtANE7zZHS5swCSMdc4ATH64Tyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556113;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=c71cK9cYluhkgxAnHsREBKiGK+BqVspBMz6OfcShr/E=;
	b=d4jSH1goQbsWRkzC9CUKvTM7xuo2hBtvbwi4MdhLi36R//3GhxZ3ilDMzZJDWLfOZEHp
	 BIwmPRhZQBuSldKAHN0/WrjcoC0ltxr4YVXYr5EmeRB6JtTVxvac5b89IwUdRQ5hyCtHE
	 w8HPPSDjaY0CDgJPiLTdJaPLA3N/xa8b8rxnb4d+dCQBsv1SS3q+wrVX+UtpD6a7xB7B1
	 yjeirbqV6TCNVUC6QPznbuJTDF6RmkBbkvRvRsWiM1efwoAlYLgHVK7p8UcRCrAPzGNds
	 ggiunaB8z7IXZEw4/UZOKaopeJp6Y5Ha84YRL3iLvJ8K5pywv+GV8KvQZ49feGGmGCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wbxgvc9E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DC7606A693;
	Fri, 18 Dec 2026 01:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wbxgvc9E
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556113;
	b=zoXXDgW7feJ9qDejC0t3YYJWte4Fs1wthbgaXiR9TJfvZs5oLkSqi/dgt1QLol5hNQyY
	 kiWaxBXw1uZAle/wNaGmbCg/dIiMT9IbAGH6HyIu8YBe5cxQR34QlhuO+A631n0dk2qFQ
	 avjp0voD9Af4IBHqzxYVcP9kE3/mXdMyOnxHAWnASZ8mxKkVpBnt7ccl6vn63bLQiaceE
	 BpLZ5USa3eshfBO6InaklX2CYt4qsd0ux6Yjr3PjKmfjOrnyvoS46h0GU57NL3A0Ju5th
	 vM/JWLw9UnlM65yLA1mCNVTqBkdM73FT9TmihTCJ7f/5H70juwxER4kx2T3ZtCoUZLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556113;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=c71cK9cYluhkgxAnHsREBKiGK+BqVspBMz6OfcShr/E=;
	b=QDavFiWrcv9+KsoRzSe84DVdQb4PxbJ9jyrDnLeahiYn0uyHwnkK8XLIWYbJ/R0txXB6
	 7LEjMwtCKxy6vL1AzuwE8zjL82aDAYKHUIafbetmPnhwqZ41mSjHEkfUGIRZSXF4RSjal
	 PN9xb2mGspTdqdRMN9rLXexixWTnUt/S1yNubhmz24E3gdA7vJLNxZe4/XEV2lOU+NBKj
	 Tn0kSJoZhjn6J1OrA7HBKnQ2BuPF8OWMglkkvdRwVNctWlYrUyjVHnFeOc6uHsdLEV8IS
	 0bNtJsuLnzRalr/SmCJa7BeMZIoQswtLXdhuucujw36jjW5aRAcrqOMdcuhq/zBrVvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 793661F000D9;
	Fri, 18 Dec 2026 01:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556113;
	bh=c71cK9cYluhkgxAnHsREBKiGK+BqVspBMz6OfcShr/E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Wbxgvc9ED7ucebFXWZNc/NWldOc4buVPKiTrQicujBU6b2a7uJMoJAMf18Kq5rAAh
	 q9Wevb5hu7dsPk7496AYi4oQv+6y3Uw74o4aznu+Mk1maqdLtlIcj/DriigUmh0bk0
	 S0ddXvEe5VYag4Wt80xROoIspX4rN8OaKN2qZc1HDMvhAmppS3yQXaWpeaZwJZ/2lJ
	 vLwCrLRrJJV1za7EA1jIYBt7yEeA/fhzmcnRvAYxHadxphtU9HvToASIOU6KcHMz7D
	 9jvr3EITb6+7nTp2lHVdgB0WwSSnPFchIdHJoR2iabosF2k9eGM86oe11xs+SlfYLE
	 FI6Yfiz4Vzssw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04F0342248;
	Fri, 18 Dec 2026 01:08:32 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH v3 0/2] PCI: rockchip-host: Fix hibernation with endpoints
 in D0
Date: Fri, 18 Dec 2026 01:08:25 +0000
Message-Id: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNwQ6CMAzG8VchO1uzlgnqyfcwHsYortEA2cyiI
 by7g4OejMf/l/TXSUUOwlEdi0kFThJl6HOUm0I5b/srg7S5FWmqEPEAjYEwuJvzMsLohMFLA1o
 bRts6ow2pfDoG7uS5sudLbi/xMYTX+iXhsv4BEwKC3rUdGefqmquT2LS9J7Voib4CIf4QKAtE7
 PYG0VLZfIR5nt98r36z9wAAAA==
X-Change-ID: 20261119-b4-rockchip-pcie-hib-004e1adc4042
To: Shawn Lin <shawn.lin@rock-chips.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Brian Norris <briannorris@chromium.org>, Anand Moon <linux.amoon@gmail.com>, 
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2832; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=I0cBzSeRewAbwY4RpUpaCaIb0SODYNnRc8BivM5o6Yg=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkq7b1nLd3VmSK6dFc3SE6J+rFKd4KSyubrlqmxs24Uz
 /jc/4Gpo5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAEzE/Q/DP23Jhdt+9NUdsPjn
 6jv7DL/dM93iwP4VxioKzLPlZZX5VjEyrH0sJau28OJckY7zdfP2f3R1aWf82LPncfg2rjcmQpN
 6GAE=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv

Patch 1 keeps the port up across hibernation freeze and suspend-to-idle
when the hierarchy does not allow D3cold, and powers it down and up
again on restore. Patch 2 makes an L2 timeout a warning, as asked in
the v2 review.

Tested with both patches on pci/next 04c8883c61a1, ROCK Pi 4A with a WD
SN770 NVMe: 5 of 5 hibernation cycles restored after a power cut;
3 of 3 hibernation runs with pm_test=core (restore in the same kernel);
s2idle 10 of 10 (NVMe in D3hot, port powered down), and 3 of 3 with
PME_Turn_Off skipped by a debug change, off by default in the tested
kernel, so that the L2 wait times out: the warning is printed, the port
is powered down and comes back. The NVMe was readable after each. Deep
sleep does not resume on this board, so the firmware suspend path is
untested.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
Changes in v3:
- Split the L2 timeout change into patch 2: warn and power the port
  down anyway, as dw_pcie_suspend_noirq() does (Mani)
- Add a TODO and a line in the commit message: wakeup from D3cold is not
  handled (Mani)
- Mask the parent interrupt of the chained INTx handler, made
  IRQ_DISABLE_UNLAZY, while the port is down (Sashiko)
- Mask that parent interrupt instead of writing PCIE_CLIENT_INT_MASK and
  PCIE_CORE_INT_MASK in restore (Mani): the controller may have no
  clocks there, and resume resets the core in rockchip_pcie_init_port()
  before it enables the interrupts again
- Return early from suspend if the port is already down
- Rebase onto pci/next 04c8883c61a1
- Link to v2: https://lore.kernel.org/r/20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv

Changes in v2:
- Broadcast PME_Turn_Off only if pci_host_common_d3cold_possible()
  allows D3cold, instead of dropping the freeze and thaw callbacks (Mani)
- Keep powering the port down on firmware suspend
- Keep the callbacks listed one by one, now with freeze and thaw:
  NOIRQ_SYSTEM_SLEEP_PM_OPS() followed by .restore_noirq trips
  -Woverride-init with W=1
- Drop the comment above the pm_ops (Mani)
- Say "Fix" in the subject, add the Fixes tag (Mani)
- Rebase onto pci/next 403f34154288
- Link to v1: https://lore.kernel.org/r/20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv

---
Igor Velkov (2):
      PCI: rockchip-host: Fix hibernation with endpoints in D0
      PCI: rockchip-host: Power the port down even if the link does not enter L2

 drivers/pci/controller/Kconfig              |  1 +
 drivers/pci/controller/pcie-rockchip-host.c | 89 ++++++++++++++++++++++-------
 drivers/pci/controller/pcie-rockchip.h      |  2 +
 3 files changed, 72 insertions(+), 20 deletions(-)
---
base-commit: 04c8883c61a1a55b006293d564b21ac55c785517
change-id: 20261119-b4-rockchip-pcie-hib-004e1adc4042

Best regards,
-- 
Igor Velkov <iav@iav.lv>


