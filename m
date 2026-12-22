Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907096;
	b=DmY88CSme+CsHYEPMcq479nJVIRdT6l1mQEsiiKbUo5DhDcvSBR2XqGPH3YY5R0K9L08
	 f6PEGUPvqpKkfrbpT7/LQ5HyTqbRAzPzyVWnpXofYtIgjSjUCu3j9ecHnxFcLWQflERXF
	 WhB6XaCIE8tvfg+c2mB0WYT/KK4Z6vTpBGe23OqDXHvg+1gKmnyi3lf5lSsa8GTE/KukU
	 4isDIJT4d6DdyfWAV79G1WbnL5btSq9CK1UTCpeuhh0aQPFNGUO3zym6DVYzTu2oqkEBI
	 nnTrn9Z6SUeuaq0e6kRqJuuhuBBN1u4/8cTqg0GQG8RjtGgWRRZcECETbDyvdk9lTpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kDJS8hatQVVzkDZvXE5o9claiwodpC/JklS0vTTcL0M=;
	b=gogEbLlgyBbJyDEqdCNBEq5+SUAHnRKI1k4tOzo3zu0CVngo6uXc4r2zFdit+XtHG9iA
	 KWMw2Nrq6f0iMADLF4Z8TAyNcKvjK9EZ4hTaIDTUy84c5d8+E2YiAu/0R1wAYvVd/8t65
	 /pn1talFOuSJ+/xV1uM+hcQNWtMOiitvpuYlMqXHD9Pb2JTYawSpMJP3Af88yIECA0G8M
	 wzdjmnMtVb1Tlr3LTvRaMjZMUe4GAiT4SmkstcxfLSkdu8eU7z0OPPV1GI0u14/9rBaR5
	 /gRph/Z5K5Sw1R+IzHTkKmzv3VCeoGpke1GRuadF69hwJgApiNxNkqpfMWLM/f8/LDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyRXeohL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4A8606A31A;
	Tue, 22 Dec 2026 02:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyRXeohL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8C91F000D9;
	Tue, 22 Dec 2026 02:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797907096;
	bh=kDJS8hatQVVzkDZvXE5o9claiwodpC/JklS0vTTcL0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyRXeohLKGeMfm1P08kVdDaqPkYzV/wgSDAOJQNtAbiXvMhWK/eXrqLAWm+IynTYa
	 x+/hGYGwwm2ebHQAuihwH9C5b+UhRrfLm5HtMLBd3/RlzaHrLSYLd6YoFV0qjXJ8qF
	 pTuU9/DO5H7owTqPJcxANsBU9yvoYh5tQBxImK9FD20NpOKh2mxoNRMt2jhacN1UNB
	 WMUfcqaq+h2PFsB/1bFl96KqJ6OOnyEXko/CV2zfax0M1tUip1EM8apDAUpoZi/9At
	 cZhhugITZak+urSv2+y5FmMm1MjJ9jEyk0/0CdWQYQcZX7AyKP75RULbyd++S7Bs3F
	 4w+2K5LPE0Xvg==
Message-ID: <sashiko-outbox-283635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] PCI: Add KUnit tests for slot and bus reset
 IOMMU handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <18b762669bd5f6c664b130426678a5b489f1e18d.1797906038.git.jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
 <cover.1797906038.git.jiangtianfeng@linux.alibaba.com>
 <18b762669bd5f6c664b130426678a5b489f1e18d.1797906038.git.jiangtianfeng@linux.alibaba.com>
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
Date: Tue, 22 Dec 2026 02:38:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: pciehp: UAF calling kthread_stop() on self-exiting test
  worker
--

commit d5946db156a5b7662ba39a1797fbbc5d623178ae
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Add KUnit tests for slot and bus reset IOMMU handling

This commit adds in-tree KUnit tests for PCI slot and bus reset IOMMU
handling along with a pciehp lock-ordering test, using static stubs for
low-level PCI and IOMMU boundaries.

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 9f42cb2191507..29d5d8845ef39 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c
> @@ -147,3 +147,105 @@ void pciehp_unconfigure_device(struct controller *c=
trl, bool presence)

[ ... ]

> +	complete(&ctx->rescan_held);
> +	deadline =3D jiffies + HZ;
> +	while (time_before(jiffies, deadline) && !kthread_should_stop()) {
> +		if (down_write_trylock(&ctx->ctrl.reset_lock)) {
> +			ctx->write_acquired =3D true;
> +			up_write(&ctx->ctrl.reset_lock);
> +			break;
> +		}
> +		cond_resched();
> +	}
> +out:
> +	pci_unlock_rescan_remove();
> +	return 0;
> +}
> +
> +static void pciehp_test_reset_lock_order(struct kunit *test)
> +{
> +	struct pciehp_test_lock_ctx ctx =3D {};
> +	struct task_struct *worker;
> +
> +	init_rwsem(&ctx.ctrl.reset_lock);
> +	init_completion(&ctx.rescan_held);
> +	down_read(&ctx.ctrl.reset_lock);
> +	worker =3D kthread_run(pciehp_test_lock_worker, &ctx,
> +			     "pciehp-lock-test");

[ ... ]

> +	pciehp_lock_rescan_remove(&ctx.ctrl);
> +	kthread_stop(worker);

[Severity: Medium]
Can kthread_stop(worker) trigger a use-after-free on worker's task_struct?

kthread_run() does not take an extra task_struct reference for the caller,
and pciehp_test_lock_worker() returns on its own without waiting for
kthread_should_stop().  On the normal path, the worker unlocks and exits
while the test thread is still waking up in pciehp_lock_rescan_remove():

test thread                          pciehp-lock-test
pciehp_test_reset_lock_order()
  kthread_run(...)
  pciehp_lock_rescan_remove()
    up_read(&ctx.ctrl.reset_lock)
                                     down_write_trylock(...)
                                     up_write(&ctx.ctrl.reset_lock)
                                     pci_unlock_rescan_remove()
                                     return 0  (exits, task_struct freed)
    mutex_lock(&pci_rescan_...)
    down_read(&ctx.ctrl.reset_lock)
  kthread_stop(worker)               <-- use-after-free

The same race applies to the timeout paths, where kthread_stop() on a freed
task_struct can crash boot-time KUnit runs.  Using kthread_create() with
get_task_struct() and kthread_stop_put(), or waiting for
kthread_should_stop() before returning, would keep worker alive.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797906038.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D2
