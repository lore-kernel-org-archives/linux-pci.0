Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910846;
	b=EM32tdDeBa2tZcUFIGWKuZ0LeomwnfoyrvYZ6vEDutbbtNPVpB/gDXrRbEUsnhq0EeWU
	 AT9luUkygGBh8tuEgXCRUeYcNsx/cjB7BW2pwdMxat1L+pWj2p5R5NFy09bofaPa+Ap4d
	 8Jv8390IK9hUJ+tPagANU3DbI6ltx2RFftAr+sbpKMYeTqPxCg6L0OCn/7RlmrH2gwbVB
	 U2OLefQzUBs8xlMzoBPl0WtWrPuIJigKyt81fBt7yWyoxfV5bLfWZiG8i6y1OFiROR+a5
	 KswxonnY9DvVzm0SdjQu6aGKcV21d/uudj0tLjTJ4xcklPOLtR5FKGRnmkhkb3JqfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910846;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MC+h/bluvt8ExtuJYSnce2lESqjzOStGUrl3whBcYN8=;
	b=ZPy73ZwUePFsegKKgK5KHEblM1tEe+aPDkoV8WKKDRjD3nqY8HhnQKxKpiUA4nWf4sYp
	 V1f5K3hIykd3G9XIGP/uy3asUDiAWetZnMMhP81S+RXJz0H6UOZLuUpsZIIkrItZv4Ijm
	 Jds3rnLTBzI5nfqyK8cTxPL+rdIonqz/Xl8OSsUZZChTWpJZ4JLmThB5G3y+OMplMnwZ+
	 kiXs7kSAylJCRxsVqzgHVNqDdoFGZpfqE5RXlOqLUNFvZcXWmhBIAiMs3VG7esO/yOg7Q
	 DsB78J7AygKITH+l9mqX35f1tlLm5AtIbEu9kkGaavfRxV2Xi9MCON3uyCyX6PGGJvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB329606A327;
	Thu, 10 Dec 2026 13:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4AA61F00936;
	Thu, 10 Dec 2026 13:54:04 +0000 (UTC)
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
Subject: Re: [PATCH v2] PCI: keystone: Fix NULL deref in error IRQ handler
 during probe
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-pci@vger.kernel.org
In-Reply-To: <sashiko-outbox-258313@kernel.org>
References: <20261207193457.GA1350506@bhelgaas>
 <6508F583-C160-4EC7-996A-F6CB0A36138B@stu.pku.edu.cn>
 <sashiko-outbox-258313@kernel.org>
Date: Thu, 10 Dec 2026 19:24:00 +0530
Message-Id: <179691084070.82809.15534998505435805644.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2224;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=G5w85GHb9x7u01223o2GyLTWhBs39Bw1NCzBvxKrDZ8=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGq77qzrqi8NqBtAmwxRBs2r1Onu3NxOJkJvqg
 1TO9nZO8K6JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxqu+wAKCRBVnxHm/pHO
 9fpLCACa4XlEhNkNbPB/ZTqOFEHJXw/0abe/kE1HBk3QjTKxqDfcsCeJT5DNocU3oMC0yu3SsLy
 2U5pvx3kUb7+ynGR5qIupHW1IostTY9hMPtJpzCj1e5rt2rzrqA1P8Q4Be6Ae4mAXWeAUA+KcKu
 CsI+SAHuTxkX1a/NE/+DCqfgd/BPdCKolt7WF+rdjdpXiX1qL4hcLYkGmCeN5yngs5KW996EdCD
 eDgg2m4c8Cxigi2IdJiuaCUt4RGNreZ5j9RRQDfWDT62BW6XaqLMKk7YqCF8/7+Foz9Z970qf/7
 Eqp0fXzy6ewrcG1o7djQ6UCTQp/DxdwlDh/VXXAwL/bcOZik
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-09 08:59 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: keystone: error IRQ still registered before clocks in
>   ks_pcie_probe()
> --
> 
> commit 79760141ca9f45554697a3312befa0833fed4518
> Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> 
> PCI: keystone: Fix NULL deref in error IRQ handler during probe
> 
> This commit moves the ks_pcie->pci assignment ahead of devm_request_irq()
> in ks_pcie_probe() so ks_pcie_err_irq_handler() does not dereference a
> NULL pointer if a shared interrupt fires during probe.
> 
> Link: https://lore.kernel.org/r/2294420F-67F0-421E-A24D-37076F25E66B@stu.pku.edu.cn
> 
> > diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/controller/dwc/pci-keystone.c
> > index ebf341b45cd62..f05632cd6d04d 100644
> > --- a/drivers/pci/controller/dwc/pci-keystone.c
> > +++ b/drivers/pci/controller/dwc/pci-keystone.c
> > @@ -1185,6 +1185,8 @@ static int ks_pcie_probe(struct platform_device *pdev)
> >  	if (irq < 0)
> >  		return irq;
> >  
> > +	ks_pcie->pci = pci;
> > +
> >  	ret = devm_request_irq(dev, irq, ks_pcie_err_irq_handler, IRQF_SHARED,
> >  			       "ks-pcie-error-irq", ks_pcie);
> >  	if (ret < 0) {
> 
> [Severity: Medium]
> Does keeping devm_request_irq() before pm_runtime_get_sync() leave an
> unclocked MMIO access in ks_pcie_err_irq_handler()?
> 
> Right after reading ks_pcie->pci->dev, ks_pcie_handle_error_irq() reads
> ERR_IRQ_STATUS via ks_pcie_app_readl().  On Keystone2, the PCIe PSC
> clock is only enabled later in pm_runtime_get_sync(), because
> pm_clk_acquire() only calls clk_prepare() and clk_psc_ops has no .prepare.
> 
> If a shared interrupt arrives before pm_runtime_get_sync(), the handler
> reads clock-gated PCIe registers and risks an external data abort or bus
> hang.  The same happens on probe deferral under CONFIG_DEBUG_SHIRQ, when
> __free_irq() invokes the handler during devres cleanup.
> 
> Moving devm_request_irq() after pm_runtime_get_sync() would fix both the
> NULL pointer dereference and the unclocked MMIO access.
> 

Fair concern and suggestion.

- Mani


