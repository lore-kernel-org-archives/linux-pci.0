Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551022;
	b=Yof6ntWilghgjMM/uWJ5t3C9rrtiuXl3OyEVANk+7aDn4zrtwcUozg2Y00OblgYnoDS/
	 MjuIBvRrcA6MI/WSv2k33YS3nKZjGo96jVPF2uT4kOJWwhlHgcRwXKFODhJaazkAZ0tkJ
	 wLMner4iRZrgOgkX2E1VVrPY1IsU0IsADAr/f1ayye+Fy7IejE02bB3whBmorl3nvCgSI
	 Tx+t/tBTFI/qxWo/MB0eGIZ5toXi6BzFobjPBjWzKXU3zCJ2S+OoPkcBLA5v4w2BOF56n
	 DBv0ECaRvlj8InlQlk4XeGsWFw4/T5jx0vkpcLIyP5B5KUbg2Zs9oeWNK9hLgb2Oijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/0lGBDewe69c5HYy6tK2meInMwQ/KUkXp9jc33P42Uk=;
	b=VF4552LJshr9DbVMqCBeSt3hPgmP7b+r5wcKlgUseYNPyVCLEaWkydpLp1uY/w7y/gS/
	 m1XjdQWhjXBZg/hMDriKtavTzGdQ+bX0lXnYoPwx2dEcv1sTzpMT1glYdM2Z5bw7F9NFy
	 TKSkPtu2qeL1e7gis2xLUhyrOO94JAAFyptIa48yyHcbu0Ev+XdLGKzM2bmc0KwAiIt3T
	 Mo+VgQrhbMCvxZOcOXLBSOhyprb7bmE/wNemiT/KXOP/LLzdg+IZEgG1dom6HxW5zYbwd
	 GqPp0Z2eKdjsCorYp+kfxaAwdmTIU5HShmIMvteWCFWVPY1DyeVNZumrkoG3olUK8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boj78Mi8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EF1606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boj78Mi8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA1F1F000D9;
	Thu, 17 Dec 2026 23:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551022;
	bh=/0lGBDewe69c5HYy6tK2meInMwQ/KUkXp9jc33P42Uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Boj78Mi8/fwtoDUTBYAq5RNvkV03PDqdOuIP8V/yCy0pVTdsajF71VcE6ktWApH/W
	 c1gPnIaFlSyyrDyGAYbbbknaotR+AdUSM9iBzKhRUwiBrqFsZV4qRc4LoGIr+7ZiWh
	 zvbLrHAGSSSdlm8EsgtyC+fVGXFpmXdiMtQA6uoxrlWs/40lgFTcutMIV0u+o+4vVr
	 6ehcSeUibdER+bkiX4/4YI7b+ddKVh1FifhNdZ5oFm2QxkdW3U7B+tlf1ahXrn91tV
	 IGzQlmMsA8G18BNc3QCvFEF7u9/1LLpQ5V3NPLZka7Se5YEAcKensG9MQVs1eKX7qH
	 1lNzY46eg3znw==
Message-ID: <sashiko-outbox-276402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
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
Date: Thu, 17 Dec 2026 23:43:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI/PME: pcie_pme_runtime_resume() misreads 0xffff from
  inaccessible children
- [Medium] PCI/PME: pcie_pme_runtime_resume() abandons non-port or
  post-limit PMEs
- [Medium] PCI/PME: pci_bus_sem lock ordering violation in
  pcie_pme_runtime_resume()
- [Low] PCI/PME: pcie_pme_runtime_resume() ignores PCI_EXP_RTSTA_PENDING
--

commit 33f6a55b075646d679c3fa2fff6bd39dce1be443
Author: Ryan Brue <ryanbrue.dev@gmail.com>

PCI/PME: Clear stale Root Port PME on runtime resume

This commit adds a runtime_resume callback to the PCIe PME port service
driver to clear stale self-reported PME status bits on Root Ports powered
up from D3cold and walk subordinate buses for conventional PCI devices.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905

> diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
> index 4996cc4789f33..0ddcfae2ecc69 100644
> --- a/drivers/pci/pcie/pme.c
> +++ b/drivers/pci/pcie/pme.c

[ ... ]

> @@ -439,6 +440,52 @@ static int pcie_pme_resume(struct pcie_device *srv)

[ ... ]

> +static int pcie_pme_runtime_resume(struct pcie_device *srv)
> +{

[ ... ]

> +	/* If there are other pending PMEs, the status will be set again. */
> +	for (i =3D 0; i < 10; i++) {
> +		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
> +		if (PCI_POSSIBLE_ERROR(rtsta) || !(rtsta & PCI_EXP_RTSTA_PME) ||
> +		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) !=3D pci_dev_id(port))
> +			break;
> +
> +		pcie_clear_root_pme_status(port);
> +		cleared =3D true;
> +		udelay(1);
> +	}

[Severity: Medium]
Can this loop leave a downstream PCIe device's PME unhandled with
PCI_EXP_RTSTA_PME still asserted?

If a downstream PCIe device sends a PM_PME while the port's stale PME is
already latched (for example during the link wait in
pci_pm_bridge_power_up_actions()), clearing the port's status promotes the
downstream PME into PCI_EXP_RTSTA_PME without raising a new edge-triggered
interrupt.  The next iteration sees a non-port Requester ID and breaks out
without disabling PMEIE or scheduling data->work, and the same happens if
PCI_EXP_RTSTA_PME is still set after 10 iterations.

Because pcie_pme_walk_bus() only checks conventional PCI devices, the
promoted PME is dropped and PCI_EXP_RTSTA_PME stays asserted, blocking
future PME interrupts and waking the port on the next runtime suspend.
Disabling the PME interrupt and scheduling data->work whenever
PCI_EXP_RTSTA_PME remains set after the loop would hand it off to
pcie_pme_work_fn().

[Severity: Low]
Should this loop check PCI_EXP_RTSTA_PENDING before breaking out or
sleeping?

After writing PCI_EXP_RTSTA_PME, hardware promotes a queued PME
asynchronously, so PCI_EXP_RTSTA_PME can briefly read clear while
PCI_EXP_RTSTA_PENDING is still set (pcie_pme_work_fn() checks
PCI_EXP_RTSTA_PENDING for this reason).  If promotion takes longer than
1 microsecond, this loop exits early and leaves the promoted PME asserted;
conversely, when PCI_EXP_RTSTA_PENDING is already clear, it does an
unnecessary udelay(1) under spin_lock_irq() and an extra config read.

> +	spin_unlock_irq(&data->lock);
> +
> +	/* It may have been on behalf of a conventional PCI device below. */
> +	if (cleared && port->subordinate) {
> +		down_read(&pci_bus_sem);
> +		pcie_pme_walk_bus(port->subordinate);
> +		up_read(&pci_bus_sem);
> +	}

[Severity: Medium]
Can pcie_pme_walk_bus() misread 0xffff as an active PME from unreachable
conventional PCI devices here?

During D3cold resume, pci_pm_bridge_power_up_actions() only queues
asynchronous pm_request_resume() for subordinate devices, which wait until
the Root Port leaves RPM_RESUMING after pcie_pme_runtime_resume() returns
(and if link-up failed, subordinate devices are marked disconnected).
Downstream PCIe-to-PCI bridges are still uninitialized, so config reads in
pci_check_pme_status() return 0xffff.

Because pci_check_pme_status() ignores the pci_read_config_word() error
and does not check PCI_POSSIBLE_ERROR(pmcsr), 0xffff matches both
PCI_PM_CTRL_PME_STATUS and PCI_PM_CTRL_PME_ENABLE.  pcie_pme_walk_bus()
then clears dev->pme_poll, records a spurious wakeup event, and calls
pm_request_resume() on inaccessible or disconnected devices.

[Severity: Medium]
Can taking down_read(&pci_bus_sem) here deadlock with pcie_do_recovery()?

pcie_do_recovery() calls pci_walk_bridge(bridge, pci_pm_runtime_get_sync,
NULL), which holds down_read(&pci_bus_sem) in pci_walk_bus() while
synchronously resuming the parent Root Port via rpm_resume():

CPU0                                CPU1
----                                ----
pcie_do_recovery()
  pci_walk_bus()
    down_read(&pci_bus_sem)
    pci_pm_runtime_get_sync()
                                    down_write(&pci_bus_sem)
      rpm_resume(parent, 0)
        pcie_pme_runtime_resume()
          down_read(&pci_bus_sem)   <-- deadlocks behind CPU1 writer

Because pci_bus_sem is a fair rw_semaphore, a concurrent writer (such as
hotplug or device removal) blocks CPU0's recursive down_read() permanently,
and lockdep flags the recursive read even without a concurrent writer.
Unlike pci_pm_bridge_power_up_actions(), this runs on D3hot resumes too;
deferring the bus walk to workqueue context avoids taking pci_bus_sem
inside runtime_resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-clear-root=
-pme-d3cold-v2-1-0180141b1de2@gmail.com?part=3D1
