Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228058;
	b=oyN7sj7GlRRHdXzrYouR2J4JgtoGpJ7tAlZQOASd/6TgrqLRmHtan87+NCpzGeEDqIhU
	 Tr6NlvDSiF7Ehjnch+X2hMiRfhjmLfNo1FAXccHrEzZMDU3AUhloKCnvUyOYq2GtK1MGI
	 y7mGQNeeQj8JPuaS3Ciq+aB6aX0mqagzDChGewUV4lIFUWPkCcGoOxnU0ZkJmu0owYElo
	 RqO/RS3mjyCgZzEdbJ3tQQKDadaKFQShtcDmowJnyi3yGx5w/dBvu8HmdZ32vlyEoitcX
	 eFO+9KBkZ5EzErTL6oJ5WoXzBhd/dl2Swf7ojeuDwyGNjRCC9PBqP3IXojaj/3uMsxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ElKGRpc+94jDbqQXmXgFY62/17nQlsUBplEWBJHrw8Q=;
	b=TFxL295bUD36jUCrdeTmTSA6UFz91DXEgPhkNB2np1RCH2vRQB/LCnJkEXW/leXqNiyc
	 vEyOaItBex3fT2BW1rKN55ndWGUoHpLDklXCmc1JvulsffvE75gxIYIJWNa/Ik7Ls5Nvo
	 N91t6WHLTXdQAIb8cER4X1ZL6vJvwEDMOmdLT2K0gPcQ2wpie1ygtTw5uUJgGb1FA0SSM
	 C3lsXkTHm48SQcGbkUXP+kOf3vVw5DUHww+pXdVmicu+0jEpfcghaXN6RmB6f8d90GjLb
	 qGFizENfsJw0Jx1Gypp2kSpxgkTizecEtZ/QwgYes2RknNEHXivSPq4WLdx+AuJ0iyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knNEkHzv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5529606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 06:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knNEkHzv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473DC1F00936;
	Mon, 14 Dec 2026 06:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228058;
	bh=ElKGRpc+94jDbqQXmXgFY62/17nQlsUBplEWBJHrw8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=knNEkHzvqmmRgAHdvhtdFdfNui7DU2fqXV9bwPJtH8asTp3nvWdJVVjkQ80pDXEh8
	 +dVL2UWilqgrpxvx+tHtf0qwRMp0olOQqGj9M80J5/cAapTiKEdFAh8E8NSEnPTqAW
	 dmechRblQqYtFnwPxC/+kdfH3s/GN5sDdgwPZ+UUkzOs5uszY6HdVdGpmTAh2jznNN
	 I1Vfb4QSCjjUF8NBdLPG0v7unkDbCgz31ho/R6IOMvYyr3LZFLg5GIdOF7yZ5XDFd3
	 3bK9HeoOK9UHOz0JFtdMXFjciKLmojaULZupG44lcj9wNqv9TdM2Yk7UMDueBKinuX
	 bepjuR/4x3wsQ==
Message-ID: <sashiko-outbox-267872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: shpchp: Fix poll timer teardown and cleanup
 ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261214055035.643728-1-runyu.xiao@seu.edu.cn>
References: <20261214055035.643728-1-runyu.xiao@seu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:00:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: shpchp: cleanup_slots() after free_irq() breaks
  shpc_wait_cmd() wakeups
--

commit 9ad5fa3b26806ebc4be2f3588479d24bee99bf41
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

PCI: shpchp: Fix poll timer teardown and cleanup ordering

This commit snapshots shpchp_poll_mode into ctrl->poll_mode during
shpc_init(), switches poll timer teardown to timer_shutdown_sync(), and
moves cleanup_slots() after stopping the poll timer or freeing the IRQ in
shpchp_release_ctlr().

Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@hus=
t.edu.cn

> diff --git a/drivers/pci/hotplug/shpchp_hpc.c b/drivers/pci/hotplug/shpch=
p_hpc.c
> index 183bf43510a10..33f44c318a757 100644
> --- a/drivers/pci/hotplug/shpchp_hpc.c
> +++ b/drivers/pci/hotplug/shpchp_hpc.c

[ ... ]

> @@ -552,8 +552,6 @@ void shpchp_release_ctlr(struct controller *ctrl)
>  		shpc_writel(ctrl, SLOT_REG(i), slot_reg);
>  	}
> =20
> -	cleanup_slots(ctrl);
> -
>  	/*
>  	 * Mask SERR and System Interrupt generation
>  	 */
> @@ -563,13 +561,15 @@ void shpchp_release_ctlr(struct controller *ctrl)
>  	serr_int &=3D ~SERR_INTR_RSVDZ_MASK;
>  	shpc_writel(ctrl, SERR_INTR_ENABLE, serr_int);
> =20
> -	if (shpchp_poll_mode)
> -		timer_delete(&ctrl->poll_timer);
> -	else {
> +	if (ctrl->poll_mode) {
> +		timer_shutdown_sync(&ctrl->poll_timer);
> +	} else {
>  		free_irq(ctrl->pci_dev->irq, ctrl);
>  		pci_disable_msi(ctrl->pci_dev);
>  	}
> =20
> +	cleanup_slots(ctrl);

[Severity: Medium]
Does moving cleanup_slots() after free_irq() break Command Complete wakeups
for shpc_wait_cmd()?

In default interrupt mode, shpc_wait_cmd() sleeps on ctrl->queue in
wait_event_interruptible_timeout() and relies on shpc_isr() handling
CMD_INTR_PENDING to wake it up.

When cleanup_slots() runs, destroy_workqueue(slot->wq) drains in-flight
work items and pci_hp_deregister() waits for active sysfs operations.  Both
can issue SHPC commands via shpc_write_cmd().

Because GLOBAL_INTR_MASK and COMMAND_INTR_MASK are already masked and
shpc_isr() is already unregistered, no wakeup arrives.  Each SHPC command
issued during teardown then stalls for the full 1000 ms timeout, or fails
with -EINTR if a sysfs caller is signaled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214055035.6437=
28-1-runyu.xiao@seu.edu.cn?part=3D1
