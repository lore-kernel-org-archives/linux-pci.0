Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512682;
	b=BDQS8N2oC/5bUK0N1r9LEUthpyF+GK8CtIGJh+GgaoRB6KUWsVRUIHNPGlPM8/B41/8S
	 5MaxJI2zJAfiT0i9zs0xk9LFF02YbrXkUoSuCWoKimPsQRuOpMRNAZPQTIWJMjZ1j9Jul
	 vVaOxVHlKxWQ806xVbI4tofLH3DzcDTOomNIuHJtskt04OttzS+0OGBqPiT2onMcWvyUa
	 B0P7zTN0eCcXFuocJ4zke3RdM7Te2ZPP9PsjneXlMDmngeZBeRYmVnW7r9c6Q53lNLPhe
	 A0uh1rFHdu51Q2Np8rHu4UZ+wNRRwY6cThKmiXgmTo7J8oKIMYeMYZ6kEzoT8NjSl6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YERRwo46tvd6AKkeipoe2OOgGkXK7GF0v85i5oyzpIY=;
	b=Mf1heJitsfYhgZ9nscIropPvo4Cd8sM0Y4r4+S7hp+WMCOCXHRHPN4hOdAfReyEIwEZL
	 lmAddJYekcWrdCytFk9s75s04mPU+BHdtfEFneu33Gyd7wpJJROUuAcEhFV9GZDA6KMoW
	 jJXmuUVnBCbXpAISzwBzJv98a+o5+vJ8tyCT8mKxnKAwjvOZUyQsZB3z4DgnQeCcnSRl6
	 8aXZw7RomNkAmY7CIQleIBH5C6sdQhZBA0PYe1OJ4o5yA2qdWjZ4yCbTGHqkemf5KHFUA
	 43P/d8pAh+husMH86Y8db+nnfS3KQDLRRqlAFxp9ZINb9pnkeBlGQOedG8ETz8nCP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cm3bUrxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D26F606A31D;
	Thu, 17 Dec 2026 13:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cm3bUrxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EDE11F01565;
	Thu, 17 Dec 2026 13:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512682;
	bh=YERRwo46tvd6AKkeipoe2OOgGkXK7GF0v85i5oyzpIY=;
	h=From:To:Cc:Subject:Date;
	b=Cm3bUrxTFZawpm+Ukg3q41XLKsqD+V5Ieg+xCuTPHa8E7Pj39uFYh6/Je7YwrH9wP
	 LWwGb7jNnQoVOGFAtX+tYzWtA+RhPKDdC5w0Zi08dj7CImTz5J+rAuvPKfb2CBQYYV
	 B0KFtIKotiYhgiUC1VzSX1Job4mPKRO6wLGt950duYwi1g3UIkMfs60nsidP5zGIkL
	 /rpv6Zv7vuL3ByLmzd3Eddg0UzrBVPzic98D0ybxz/B5NZ0C6re+ZGPV157oHV/0C1
	 hbNeeYrAyTb9JGSsJQ2HX8YnqtA37EalbRIqdSc4pSYsTVQZ4YgzsMn3ZRKUj89Bzy
	 72JLILtxE3awg==
From: Sasha Levin <sashal@kernel.org>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	xen-devel@lists.xenproject.org,
	linux-pci@vger.kernel.org
Subject: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
Date: Thu, 17 Dec 2026 08:04:39 -0500
Message-ID: <20261217130440.2742547-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Reading or writing the config space of a passed-through device in a Xen
PV guest through sysfs (lspci, or any user reading
/sys/bus/pci/devices/*/config, which is world readable) goes through
pci_user_read_config_*() or pci_user_write_config_*(). Those hold the
raw pci_lock with interrupts disabled and call pcifront_bus_read() or
pcifront_bus_write(), which take sh_info_lock in do_pci_op(). That is a
spinlock_t, so on PREEMPT_RT it is a sleeping lock taken in atomic
context, and it can really block, because do_pci_op() is also called
without pci_lock from the lockless config accessors and the MSI paths.
On other kernels lockdep reports an invalid wait context on the first
such access when PROVE_RAW_LOCK_NESTING is enabled, which is the default
on x86 with PROVE_LOCKING.

Make sh_info_lock a raw_spinlock_t. The section it protects copies the
request to the shared page, notifies the backend and polls the event
channel with hypercalls, may print and may queue the AER work. None of
that sleeps. Without PREEMPT_RT the section already runs with interrupts
disabled, and under pci_lock it does so on PREEMPT_RT as well.

Found with slockdep.

Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pci/xen-pcifront.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/xen-pcifront.c b/drivers/pci/xen-pcifront.c
index b8f2921cc253f..62ed0f7760802 100644
--- a/drivers/pci/xen-pcifront.c
+++ b/drivers/pci/xen-pcifront.c
@@ -46,7 +46,7 @@ struct pcifront_device {
 	int irq;
 
 	/* Lock this when doing any operations in sh_info */
-	spinlock_t sh_info_lock;
+	raw_spinlock_t sh_info_lock;
 	struct xen_pci_sharedinfo *sh_info;
 	struct work_struct op_work;
 	unsigned long flags;
@@ -117,7 +117,7 @@ static int do_pci_op(struct pcifront_device *pdev, struct xen_pci_op *op)
 	unsigned int irq = pdev->irq;
 	s64 ns, ns_timeout;
 
-	spin_lock_irqsave(&pdev->sh_info_lock, irq_flags);
+	raw_spin_lock_irqsave(&pdev->sh_info_lock, irq_flags);
 
 	memcpy(active_op, op, sizeof(struct xen_pci_op));
 
@@ -167,7 +167,7 @@ static int do_pci_op(struct pcifront_device *pdev, struct xen_pci_op *op)
 
 	err = op->err;
 out:
-	spin_unlock_irqrestore(&pdev->sh_info_lock, irq_flags);
+	raw_spin_unlock_irqrestore(&pdev->sh_info_lock, irq_flags);
 	return err;
 }
 
@@ -711,7 +711,7 @@ static struct pcifront_device *alloc_pdev(struct xenbus_device *xdev)
 
 	INIT_LIST_HEAD(&pdev->root_buses);
 
-	spin_lock_init(&pdev->sh_info_lock);
+	raw_spin_lock_init(&pdev->sh_info_lock);
 
 	pdev->evtchn = INVALID_EVTCHN;
 	pdev->irq = -1;
-- 
2.53.0

