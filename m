Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633406;
	b=LBF61FQv14R6Tucj8je+0Y9QHDDC+mbip+93bor0O0p5ZUYnsQoedUadb2thup26uL0Y
	 NY/GBosWe6vXOa2Q2LYq2U4mNRKc36XyckvN2k1uwPPEk0DPA9sWuOJnLqV+yr9IScEiP
	 ppp2a1cOwvu9gp1zh8l9FvHNhXQvtitADFRKT6YlweMJCBdjXCSAKCeD8ToCCVDWwZ3bh
	 KhBGHFS6gbhX9ihyFq6Lwt1VJVJicLoqbBEh6QouHhi1WnAYZ/fm3xVIfs5aXmI6cY55D
	 6X6C+PzPDETcQ7CUk0rKIWbjks+78JgMwUaYvsErVkil2DEOUoBHwdU1p+Ji1brcLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=G6ek5jVQrJRTCD9WQAtmbPc6RQ1GxpZqPRGA3BIArEQ=;
	b=yoFBbbHFUypMpE6UcUgcAE01uqFonXwmNGQmfa+lxMJ6/UtwnYjG3FZDKyDfYxW2Hiap
	 N149NdLWvW504oHJJ9J8SMhLfRlUq4c25Pk90I+X4IyTc1eEXz068Tqg2KZGcNJaL/otP
	 MQoxukJ+YBknymr6T82WFR0HtXHIVSpNQFPSCQu85pUsEwjgBDI99/o2PGWxWco3+u1TQ
	 2O3NxoKzCAuhAKd2f9fm77xM0L0PbpeNvU1sHE56uGendkAMVSWs5J+5+GY/f78vhtL66
	 LTrycAGdI0MKDpPmONISIqBYnlNEwhvjtu78o1jO0xbA8XN5QCnVwzLowim2OXlvBXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/YDlu+L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D59D606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 08:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/YDlu+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35C81F00936;
	Mon,  7 Dec 2026 08:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633406;
	bh=G6ek5jVQrJRTCD9WQAtmbPc6RQ1GxpZqPRGA3BIArEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/YDlu+Lv00j6i3MFv+8Hdizdb8Q+ajBIAvSuR/Z5pbV5PV5IjTDsoGBP+fQffqvm
	 vHy2/XocKEqp1Ntu2+CJh9f5CAPKBVTg303KKWsphSEUsEQTG3F1UGUXa++089gFgo
	 xQsB1YXZjzoqylVx8vRCYOCV0o2ExfemYxuVMtiLEPekdkKIQmP0qYRsrLOh2gpNjO
	 wWnoq6dyHA3HUL6dV8i/qDsV9asR/Hvhver//bV5IrSYJlnfmEMIH0qAYsaY9SBH9L
	 FZlZvHrvgMiQNkf23SxOW36at81iwL4ZyaPG/fpCWsnNZmRMR0w1pGtr1Z1/cSvbuM
	 amtuVTbTubK2Q==
Message-ID: <sashiko-outbox-253629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Zhang" <yifan1.zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207082844.3937459-1-yifan1.zhang@amd.com>
References: <20261207082844.3937459-1-yifan1.zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:50:05 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI: Runtime D0 quirk lets parent Root Port enter D3 above D0
  switch port
- [High] PCI: pm_suspend_in_progress() race allows runtime D3hot on AMD
  gfx12 swus
- [Medium] PCI: quirk_amd_gfx12_swus_suspend() disables D3 during
  hibernation poweroff
- [Low] pci: data race on pdev->dev_flags in
  quirk_amd_gfx12_swus_suspend()
--

commit fdbdeb23b7f38a4078f476395e12192a45db6308
Author: Yifan Zhang <yifan1.zhang@amd.com>

PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe switch upstream port

This commit adds PCI quirks for the AMD gfx v12 PCIe switch upstream port
[1002:1478] (revisions 2.4 and 2.5) to set PCI_DEV_FLAGS_NO_D3 during
runtime suspend while clearing it during system suspend.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index fff85df3c301c..be7d750984579 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -2092,6 +2092,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0,=
 quirk_ryzen_xhci_d3hot);

[ ... ]

> +/*
> + * pci_fixup_suspend runs before the PCI core selects the power state, f=
or
> + * runtime suspend as well as for system suspend.  Keep the port out of =
D3
> + * only for the former.
> + */
> +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
> +{
> +	if (!quirk_amd_gfx12_swus_match(pdev))
> +		return;
> +
> +	if (pm_suspend_in_progress())
> +		pdev->dev_flags &=3D ~PCI_DEV_FLAGS_NO_D3;
> +	else
> +		pdev->dev_flags |=3D PCI_DEV_FLAGS_NO_D3;
> +}
> +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
> +			  quirk_amd_gfx12_swus_suspend);

[Severity: High]
Does leaving the switch upstream port in D0 while runtime suspend succeeds
allow the parent Root Port to enter D3hot or D3cold above a D0 child?

With PCI_DEV_FLAGS_NO_D3 set, __pci_set_power_state() returns 0 with
current_state still PCI_D0, so pci_pm_runtime_suspend() succeeds and lets
the parent Root Port autosuspend.  pci_dev_check_d3cold() does not check
PCI_DEV_FLAGS_NO_D3, so bridge_d3 remains enabled on the Root Port.

Unlike pci_pm_suspend_noirq_common(), pci_pm_runtime_suspend() does not
propagate skip_bus_pm to the parent bridge.  The Root Port can then enter
D3hot above a D0 child (violating PCI PM r1.2 Table 6-1), or continue into
D3cold without putting [1002:1478] into D3hot first.

[Severity: Medium]
Will pm_suspend_in_progress() return false during hibernation poweroff and
disable D3 for S4 as well?

hibernation_platform_enter() calls dpm_suspend_end(PMSG_HIBERNATE) ->
pci_pm_poweroff_late() without changing pm_suspend_target_state, so
pm_suspend_in_progress() returns false and sets PCI_DEV_FLAGS_NO_D3.

pci_pm_poweroff_noirq() then leaves [1002:1478] in D0, and
pci_pm_suspend_noirq_common() propagates skip_bus_pm to the parent Root
Port, keeping both out of D3 during S4 poweroff.  Using
pm_sleep_transition_in_progress() instead would cover hibernation too.

[Severity: High]
Can a runtime suspend race with pm_suspend_target_state and put [1002:1478]
into D3hot at runtime?

pm_wq is not freezable, so runtime suspend can run while
pm_suspend_target_state is still non-PM_SUSPEND_ON.  During resume,
device_complete() re-enables runtime PM before console_resume_all() and
platform_resume_end() finish resetting pm_suspend_target_state:

CPU0 (resume)                      CPU1 (pm_wq)
suspend_devices_and_enter()
  dpm_resume_end(PMSG_RESUME)
    device_complete()
      pm_runtime_unblock(dev)
      pm_runtime_put(dev)
                                   pci_pm_runtime_suspend()
                                     quirk_amd_gfx12_swus_suspend()
                                       pm_suspend_in_progress() =3D=3D true
                                       dev_flags &=3D ~PCI_DEV_FLAGS_NO_D3
                                     pci_finish_runtime_suspend()
                                       <-- enters D3hot at runtime
  console_resume_all()
  platform_resume_end()
  pm_suspend_target_state =3D PM_SUSPEND_ON

Because PCI_DEV_FLAGS_NO_D3 is cleared, the port enters D3hot at runtime
and can trigger the exact L1-exit hang this patch avoids (a similar window
exists on suspend entry before device_prepare() blocks runtime PM).
Concurrent access to pm_suspend_target_state is also a plain data race.

Distinguishing runtime suspend from system sleep in the PCI PM core rather
than polling global pm_suspend_target_state would avoid this race.

[Severity: Low]
Is mutating pdev->dev_flags in pci_pm_runtime_suspend() a data race with
lockless readers?

__rpm_callback() releases dev->power.lock before calling
pci_pm_runtime_suspend(), so quirk_amd_gfx12_swus_suspend() updates
pdev->dev_flags with a plain read-modify-write while holding no lock.
Previously, dev_flags was only written during enumeration and probe.

Concurrently, updating IRQ affinity for a downstream device runs
amd_ir_set_affinity() -> iommu_flush_irt_and_complete() ->
pci_for_each_dma_alias(), which reads ancestor bridge dev_flags with a
plain load and no runtime PM reference.

Because PCI_DEV_FLAGS_NO_D3 changes value on the first runtime suspend
after boot and after each system resume, this triggers KCSAN data-race
reports even though concurrent readers test disjoint bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207082844.3937=
459-1-yifan1.zhang@amd.com?part=3D1
