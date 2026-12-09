Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805802;
	b=DUT43XIr1rPiIUNoH275F9x8Vaq745RymjSAZsj//tAj/4Ao2LwmJdywfedheXpTOlfU
	 oXm9NxHBExr5xJKUByRrt5vrfK1Q2IOOPgohAkdamqjUQQLQGttU6Of3o7n91YKNvTnSx
	 znHRf55NY4QiJCFXAcq0QDK0AoTk9VpJTt9pGVhpU8xjlhLXfDkrkJTw1VhCpwdFhpAh1
	 /Ob/DMAFtuQ671l3gJEye/zhp0J32MjRlMG/YMoBQF8cGqNjwM0f6HrVyewhUWYggXHOl
	 gzdnls8zivEv6RDt9Ey88vKoCIPl5tqH9P/trObE1eovcE8X0GeLfhdxLihVv4XCnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805802;
	h=DMARC-Filter:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=x5iRZVUOnbCK22DMr4vEEV/pFBmiFOHWo3k+PNCZn9Y=;
	b=UzEWzWF2PWnb/OkOsKn8cbbYxN88YxJjGziYQ1KKbezWsPqcK6Df8SpHn/qMtoU1eGYI
	 ZYWibNCqwVq7vLhaFN0FnTU6CIdjn2MG2y7fMKUvOx0JokmxGGjYqYsW+RY4cz8vbhql/
	 mawUqt/QN0dsXkylP6GfWHM0whypyF1AumjIjmEwW6EI70F29bP3ku/ZGm40EMe/zNtco
	 CgoEQStDxSb9nEbtsXUXutvqzrTORTJ4Z7m0jDqRLqUc7QEFYtYPpO9zo9LSYQpq3L8Pp
	 6/2+hYrIut6WSp797RngY6sx2PNfBhFey0IuiDQKPaRnVL1/oyinbzGZVicZVJUXmwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=N4v1YwHq;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF50606A335;
	Wed,  9 Dec 2026 08:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF50606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=N4v1YwHq
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 704925457;
	Wed, 9 Dec 2026 16:43:15 +0800 (GMT+08:00)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH v2] PCI: keystone: Fix NULL deref in error IRQ handler during
 probe
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261207193457.GA1350506@bhelgaas>
Date: Wed, 9 Dec 2026 16:43:04 +0800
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
Content-Transfer-Encoding: quoted-printable
Message-Id: <6508F583-C160-4EC7-996A-F6CB0A36138B@stu.pku.edu.cn>
References: <20261207193457.GA1350506@bhelgaas>
To: linux-pci@vger.kernel.org,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 kwilczynski@kernel.org,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Rob Herring <robh@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa259f89d0103a1kunm61de30873a4cb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTExPVk9PHh9PS0seTUlJGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=N4v1YwHqhbHxpYD58NKBzSWgEPNVundbmCDhlKMmbDAr/TCLQ7QK4MYivBMeb1E1EwDYBw6Z/w9bNWIUU2QHgoVxYxwcZGx5QqKsJZADZm4FE0juirqAUr9AHkjg0D6FDaEHIuVJUQYQnGP5E4Z2/a0IFIf4DQZmlf/3OA3eBmg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=x5iRZVUOnbCK22DMr4vEEV/pFBmiFOHWo3k+PNCZn9Y=;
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

Move the assignment ahead of devm_request_irq(), so that the first
thing the handler reads is already set when the handler can run.
Nothing else between the old and the new location reads ks_pcie->pci.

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
Changes in v2:
- Reword the subject to say what the patch fixes, and drop the extra
  space in it
- Indent the log excerpt
- Drop the comment that the diff added; no functional change

Link: =
https://lore.kernel.org/r/2294420F-67F0-421E-A24D-37076F25E66B@stu.pku.edu=
.cn

 drivers/pci/controller/dwc/pci-keystone.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pci-keystone.c =
b/drivers/pci/controller/dwc/pci-keystone.c
index ebf341b..f05632c 100644
--- a/drivers/pci/controller/dwc/pci-keystone.c
+++ b/drivers/pci/controller/dwc/pci-keystone.c
@@ -1185,6 +1185,8 @@ static int ks_pcie_probe(struct platform_device =
*pdev)
 	if (irq < 0)
 		return irq;
=20
+	ks_pcie->pci =3D pci;
+
 	ret =3D devm_request_irq(dev, irq, ks_pcie_err_irq_handler, =
IRQF_SHARED,
 			       "ks-pcie-error-irq", ks_pcie);
 	if (ret < 0) {
@@ -1211,7 +1213,6 @@ static int ks_pcie_probe(struct platform_device =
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

