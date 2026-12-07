Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669816;
	b=c26g3LMABwHHlFPhQGa9UiiKKb6m7AIV0ZooLVLRYvGqNfy9DNEk6n3EBewaleZ+lh5Y
	 eTLwz9V6NWDEOWbzg2HofNrm8P2pnxgp50E8S05tHLugTdyyEJTOKqGZJHOS1MsMciwRm
	 vm821jccBu5mOf1a2uBtmXmohlK8ukSFffug8HGlDEwFgpsWYuaI7R6AogDlQNSCWnMrG
	 WLatMCumNyl7Z+bzKAXihoOrG0NSqacmzh0OVs0GahUeHBP62RHhI8k6Fb4Rcj/N/3bQq
	 jWy8tTHbXs/s7jt7p1R8x8MXD4yQ+PxXfkh9W3F27DspLSi80hIzll2iHA+5+yH3/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669816;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=BNkTf8qYkQGZXZUbigmbo9CO04WAo+cB/71D7Fu2X3o=;
	b=iIZSJ4BFyZi1O1uXcpsY1kPvnY2FtNuWr/4s3ktoRDLJvwV3IjRnwqODn0Xf7UsnFqX2
	 Dzf41zEtcSp9gU/F4l9t5cmR0Sc4KD6XtjRhVQS8AACekoh0IGYz3bp08CXcm2fJyGjoo
	 IrM1eMvPJ5lAsQeGBgQfZlU/fSqRcibVrab/8SywjOgCfuOon9HEzMzSvfTd9cMFafxPW
	 5joJhKGkeuz92pWN/yrBMU78bEgc8sXgO7XNhc8cvLZSEVz+5OE/9hG0tv8TR/1O0RyR1
	 tfjDf9zl93BtydnxKw1kbnzo643+xULXUZ0tMviWdgZsWFvWs+96gWe+ZJyh9UXPvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=da4T87w0;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1706606A31D;
	Mon,  7 Dec 2026 18:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1706606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=da4T87w0
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c001:b47a:e9f6:978c:2c06])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a47b63;
	Tue, 8 Dec 2026 02:56:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] PCI: keystone: Set ks_pcie->pci before requesting the error 
 IRQ
Message-Id: <2294420F-67F0-421E-A24D-37076F25E66B@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 02:56:40 +0800
Cc: linux-kernel@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>,
 Shawn Lin <shawn.lin@rock-chips.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Yuho Choi <dbgh9129@gmail.com>,
 Koichiro Den <den@valinux.co.jp>,
 Niklas Cassel <cassel@kernel.org>,
 Kees Cook <kees+treewide@kernel.org>,
 Hans Zhang <18255117159@163.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-pci@vger.kernel.org,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 kwilczynski@kernel.org,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Rob Herring <robh@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251dda86a03a1kunm3cbd9f181262c8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTB9MVhgZSklMH0MZGENPGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0pBGU9MGkEeQh1NQUJMQxhBSR
	hLTVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=da4T87w0nx49uUEyCVp5xXq+ojof+9GX7DfSn3PApktEPpSfFKNwjtA9M3IUzNk+OMXiLBhKBd1LYpCKpI0iFYSc9r6lwTB3rAY+nUTbQDow9aKj8gE7e7hZr8yuy9vGXkIOCfmewPcLCvYcdgIExgquiUkx5zaRajaKfjZTR1o=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=BNkTf8qYkQGZXZUbigmbo9CO04WAo+cB/71D7Fu2X3o=;
	h=date:mime-version:subject:message-id:from;

ks_pcie_probe() registers ks_pcie_err_irq_handler() with IRQF_SHARED
before it stores the dw_pcie object in ks_pcie->pci.  Once
devm_request_irq() has returned, any interrupt on that line runs the
handler, and the first thing the handler does is to read
ks_pcie->pci->dev.  If that happens before the assignment further down
in ks_pcie_probe(), the kernel dereferences NULL in hard interrupt
context and panics:

BUG: KASAN: null-ptr-deref in ks_pcie_err_irq_handler+0x2d/0x120 =
[kscombo]
Read of size 8 at addr 0000000000000000 by task sh/76
Call Trace:
 <IRQ>
 ks_pcie_err_irq_handler+0x2d/0x120 [kscombo]
 __handle_irq_event_percpu+0x115/0x430
 handle_irq_event+0x59/0xc0
 handle_edge_irq+0x1a1/0x360
 __common_interrupt+0x58/0x120
 </IRQ>
RIP: 0010:ks_pcie_err_irq_handler+0x30/0x120 [kscombo]
CR2: 0000000000000000 CR3: 000000000b08c006 CR4: 0000000000770ef0
Kernel panic - not syncing: Fatal exception in interrupt

Move the assignment ahead of devm_request_irq().  The handler only
reads pci->dev, which is already set there, and nothing else between
the old and the new location reads ks_pcie->pci.

Fixes: 0790eb175ee0 ("PCI: keystone: Cleanup error_irq configuration")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.3 in an x86_64 QEMU guest (KASAN, lockdep).  The
unmodified pci-keystone.c and DWC core sources of that tree were built
as an out-of-tree module (kscombo above) and bound to a synthetic
ti,keystone-pcie platform device whose error IRQ line is shared with
the 16550 UART; a second CPU kept writing to that UART while the driver
probed.

  without this patch: NULL deref in ks_pcie_err_irq_handler() in 8 of 8
    boots with the probe window stretched to 2 s by a kretprobe module,
    and in 5 of 12 boots with unmodified timing
  with this patch: no splat in 7 boots with the window stretched and in
    6 boots with unmodified timing, under the same conditions; in a
    separate run with a kretprobe counter on the handler, IRQ 4 fired
    57,678 times during the probe and the handler ran 57,201 times
  a boot with no UART traffic prints the same kernel messages from the
    module load onward with and without the patch
  both module builds are warning-free

  Rechecked on master (Linux v7.4-rc6, commit 292ac9b693fa) with the
  unmodified driver, built the same way as an out-of-tree kscombo
  module from that tree, bound to the same synthetic platform device
  with the shared 16550 UART IRQ and the kretprobe window stretched to
  2000 ms: 3 of 3 boots reproduced with the same signature,
  BUG: KASAN: null-ptr-deref in
  ks_pcie_err_irq_handler+0x2d/0x120 [kscombo].

On master the patch was only applied with git am and run through
checkpatch --strict; it was not built or run there.  A reproducer is
available privately on request.
---
 drivers/pci/controller/dwc/pci-keystone.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pci-keystone.c =
b/drivers/pci/controller/dwc/pci-keystone.c
index ebf341b45cd6..ce5bc9a4ff15 100644
--- a/drivers/pci/controller/dwc/pci-keystone.c
+++ b/drivers/pci/controller/dwc/pci-keystone.c
@@ -1185,6 +1185,12 @@ static int ks_pcie_probe(struct platform_device =
*pdev)
 	if (irq < 0)
 		return irq;
=20
+	/*
+	 * The error IRQ is shared, so the handler can run as soon as it =
is
+	 * registered and it dereferences ks_pcie->pci unconditionally.
+	 */
+	ks_pcie->pci =3D pci;
+
 	ret =3D devm_request_irq(dev, irq, ks_pcie_err_irq_handler, =
IRQF_SHARED,
 			       "ks-pcie-error-irq", ks_pcie);
 	if (ret < 0) {
@@ -1211,7 +1217,6 @@ static int ks_pcie_probe(struct platform_device =
*pdev)
 	}
=20
 	ks_pcie->np =3D np;
-	ks_pcie->pci =3D pci;
 	ks_pcie->num_lanes =3D num_lanes;
 	ks_pcie->phy =3D phy;
=20
--=20
2.43.0

