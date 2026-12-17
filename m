Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532204;
	b=vsIO8oIbTI4slhNh4+BZtcEJ8bNk5dTFtZvBmIgMlH0XpmUsLZbMLDjr4M2Z0CZFIDZx
	 oiB4NilVjjxiexDhmAidKQdqxd5RelQSo3DKoIrpBcDyFP0EhQPKzcGVdN9Z9Bvnog1in
	 biW5lZXTAiUi/BCrhnRs2N1SsTvMl0okqadMgcbpTi8KeTUVJf4XUzk91W2/2hfPVANOM
	 wX6dMU7OUiDgpytRctJEny9QuftJ0fMJUjedTpV/cGISLLtTqFUi7oQcYHZ6L4bEgdOHB
	 Hvb3s0f1nbE3rBylE3G592W3wro9Tarz22mneIo+5uPJ3QtXT6hJA1u5vmW+o6WvGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VoxO8ZtEFuY8BraZATz1rRrbwzdVLc4diyBJI/3oXf0=;
	b=pPZBhnC2X2M6c4pvj/rH7cjo3/yj8s4DS12lZ0eCPEXGxCdoj3SnpsrNkLHsA9HUBFtV
	 bnFbscx6DIUUSuyI/lYcpQAJUbi1Tb5cm/CegMzffau0Qwrtmb1BArSZhrGZUL54uXYhW
	 2DXAQwZp1KYArNPOmz4wdTaFBwCQhEcjrhggzt+mgT1E/h4lbz0gRc3/2b5Tsf0fimJqW
	 8EI945lrhyEdOqYsfqSuqz50HB+PKRN68SqEsvYUNArlThC4/wsaxcx/rkCxYiRO8v55f
	 798wwzGGXOtUQ+aG/1ZU3Z/Hi/DBtDioyq86MBqZyQR21oLQ4pW5U1p7I+h3S9CfLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnQvCNJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FB6606A31D;
	Thu, 17 Dec 2026 18:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnQvCNJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBDDA1F000D9;
	Thu, 17 Dec 2026 18:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532204;
	bh=VoxO8ZtEFuY8BraZATz1rRrbwzdVLc4diyBJI/3oXf0=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=lnQvCNJTfS5nFsoc9vvFvscDuppn6xcjfRGCgtioNlB9EYNOk8eDhD2ThFj8CXrH3
	 Hf9jqM0ISKd+0UA3C/d01Qb6HjUazuTz1Ogb86i27ZoZrcF4BLHnAYT0SnIk1Qbuo9
	 UHSicHtMl7d/DvbmBaoWJ2u17LdKSsEQrNRxhcVDjFUQ9ohaf6nzmaO2P32qkcYyAp
	 HrAgt8lDLXnhHeAJqE/RTLSSj911hygiutpgLDYItFFNNd/f46kCh/RM4P4m7z/hOF
	 kr8Uxa3XCwaA5LPLRJ90YP6fwo4eCnfGyJAqFpia2qLWe5yj3Ofo+/d4OVH6YfAZkw
	 DlMmQLPHKS9rA==
Date: Thu, 17 Dec 2026 12:30:02 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	xen-devel@lists.xenproject.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
Message-ID: <20261217183002.GA2764120@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217130440.2742547-1-sashal@kernel.org>

On Thu, Dec 17, 2026 at 08:04:39AM -0500, Sasha Levin wrote:
> Reading or writing the config space of a passed-through device in a Xen
> PV guest through sysfs (lspci, or any user reading
> /sys/bus/pci/devices/*/config, which is world readable) goes through
> pci_user_read_config_*() or pci_user_write_config_*(). Those hold the
> raw pci_lock with interrupts disabled and call pcifront_bus_read() or
> pcifront_bus_write(), which take sh_info_lock in do_pci_op(). That is a
> spinlock_t, so on PREEMPT_RT it is a sleeping lock taken in atomic
> context, and it can really block, because do_pci_op() is also called
> without pci_lock from the lockless config accessors and the MSI paths.
> On other kernels lockdep reports an invalid wait context on the first
> such access when PROVE_RAW_LOCK_NESTING is enabled, which is the default
> on x86 with PROVE_LOCKING.
> 
> Make sh_info_lock a raw_spinlock_t. The section it protects copies the
> request to the shared page, notifies the backend and polls the event
> channel with hypercalls, may print and may queue the AER work. None of
> that sleeps. Without PREEMPT_RT the section already runs with interrupts
> disabled, and under pci_lock it does so on PREEMPT_RT as well.
> 
> Found with slockdep.
> 
> Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Acked-by: Bjorn Helgaas <bhelgaas@google.com>

I assume Juergen will pick this up.

> ---
>  drivers/pci/xen-pcifront.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/pci/xen-pcifront.c b/drivers/pci/xen-pcifront.c
> index b8f2921cc253f..62ed0f7760802 100644
> --- a/drivers/pci/xen-pcifront.c
> +++ b/drivers/pci/xen-pcifront.c
> @@ -46,7 +46,7 @@ struct pcifront_device {
>  	int irq;
>  
>  	/* Lock this when doing any operations in sh_info */
> -	spinlock_t sh_info_lock;
> +	raw_spinlock_t sh_info_lock;
>  	struct xen_pci_sharedinfo *sh_info;
>  	struct work_struct op_work;
>  	unsigned long flags;
> @@ -117,7 +117,7 @@ static int do_pci_op(struct pcifront_device *pdev, struct xen_pci_op *op)
>  	unsigned int irq = pdev->irq;
>  	s64 ns, ns_timeout;
>  
> -	spin_lock_irqsave(&pdev->sh_info_lock, irq_flags);
> +	raw_spin_lock_irqsave(&pdev->sh_info_lock, irq_flags);
>  
>  	memcpy(active_op, op, sizeof(struct xen_pci_op));
>  
> @@ -167,7 +167,7 @@ static int do_pci_op(struct pcifront_device *pdev, struct xen_pci_op *op)
>  
>  	err = op->err;
>  out:
> -	spin_unlock_irqrestore(&pdev->sh_info_lock, irq_flags);
> +	raw_spin_unlock_irqrestore(&pdev->sh_info_lock, irq_flags);
>  	return err;
>  }
>  
> @@ -711,7 +711,7 @@ static struct pcifront_device *alloc_pdev(struct xenbus_device *xdev)
>  
>  	INIT_LIST_HEAD(&pdev->root_buses);
>  
> -	spin_lock_init(&pdev->sh_info_lock);
> +	raw_spin_lock_init(&pdev->sh_info_lock);
>  
>  	pdev->evtchn = INVALID_EVTCHN;
>  	pdev->irq = -1;
> -- 
> 2.53.0
> 
