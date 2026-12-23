Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034846;
	b=qa1IkYuFIa9EE+hbm3Wy7v6aPY7fMazl3yftGBXlJg9iqGOfmQB+wL8qoPDVkH0J7Vvk
	 ehwUp3SMMSm7cJg3fecc6iqgCqav73QcDTefudpgQ7QUxmIjIBtfezicVyl+L+fCna/Xx
	 /f3yhZdcf6OxOpKdv3hRXdMMK1kn2rfWWkKHu+xqFRfaJDAJCc6vPo3f2Bv+V8LGR4kik
	 6KtR3rUP0Auyxpir0wBllDhcnXVrFrbUY27FXsxaFjyXX7UL6cw9kbxtzai87ipCzczcv
	 MiRC7AQPyG/QDIXX3Ehi9OatfZLcv4IFDQLt9RQnXbYsfoK9gROapt6AKi+zROcqiyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m0cIZI8YGI4D+zApsjrdaHl9Vvu6CTPoJUrZpQUfa8Y=;
	b=lac5Tt2hM37CWZyQhG83pL0NoDjOYxVJZzbwPr+jBzvx1vAG7NhlFiNqOPo5LVAi8Iqi
	 76DyB3LWPU/lpnFPSbY25qdyc1Exm9pvfFv3/+yg1K6FIptrjBKi+V5A1dxlgdYDvWpJ2
	 QAY4LPkurfln8kOd+QsZLGuqCc6YfENfUgzYqvCxVPs2O0Pe2O1N67RNobkFIXfkbv6D4
	 JaVQ8y59fNdfwWs+Fz4URPruqSLBXqtcwpZsnP2eLRdzxoAiaznSiImAeIl/mIqAZ4lu6
	 ymKiqlGcVeSikP1/61eMkNVw6yuzmlUNIrSsFZtrp/7EPBrF/VHqj18DsiPVRbBz7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUcv1Ltx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16B9606A31A;
	Wed, 23 Dec 2026 14:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUcv1Ltx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C0B1F000D9;
	Wed, 23 Dec 2026 14:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034846;
	bh=m0cIZI8YGI4D+zApsjrdaHl9Vvu6CTPoJUrZpQUfa8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CUcv1LtxyUPOuuR/ouE07rh0nvLGohMu7HCDban5CXowlHOaDNbsuE05lww2Gaiyx
	 tKFU9A0Lu3cGqZ7VetTQKcm/yLSeppoIhWq9ssPninljrNVS3igQ5sJT0yqAGya6jE
	 CkeafD8XKWCNJts6emk92145jlBrdTRUZLR6/ucVh5m1Zo8y6Il6+MtEzt+9BYvWWy
	 U/dAR8CM4uw5LmdwexksDBiibjei37aWgcVn6gRFair8cTgXi+trlc8PFO9e28FOdr
	 o20pmjP5UZNFkOEH9jHr18JXUEIJ3hS0clXlnTtd9TVIudRb1dDqhrFH+4eNIdNyuk
	 EBfVlv9MYMOMg==
Message-ID: <sashiko-outbox-286276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-2-edf94f443358@kernel.org>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
 <20261223-amd-usb4-rp-no-msi-v1-2-edf94f443358@kernel.org>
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
Date: Wed, 23 Dec 2026 14:07:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI/PME: pcie_pme_suspend() breaks s2idle PME wake when Root
  Port stays in D0
- [Medium] PCI/PME: pcie_pme_runtime_suspend() races with
  pcie_pme_work_fn()
- [Low] x86/PCI: quirk_amd_usb4_rp_no_d3_pme_irq() clears pme_poll
  without ACPI wake
--

commit bc4941814ce1acfe95a7e04bb66df396c8b46626
Author: Mario Limonciello (AMD) <superm1@kernel.org>

x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports

This commit adds a PCI final fixup for AMD PCIe Root Ports with the
"usb4-host-interface" ACPI property to set no_d3_pme_irq and clear
pme_poll.

Link: https://github.com/omacom/omarchy-pkgs/pull/5210

> diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
> index 795d81c7a4de4..0bc86ba694083 100644
> --- a/arch/x86/pci/fixup.c
> +++ b/arch/x86/pci/fixup.c

[ ... ]

> @@ -1180,3 +1181,29 @@ static void quirk_tuxeo_rp_d3(struct pci_dev *pdev)

[ ... ]

> +static void quirk_amd_usb4_rp_no_d3_pme_irq(struct pci_dev *pdev)
> +{
> +	if (!pci_is_pcie(pdev) || pci_pcie_type(pdev) !=3D PCI_EXP_TYPE_ROOT_PO=
RT)
> +		return;
> +
> +	struct fwnode_handle *fwnode __free(fwnode_handle) =3D
> +		fwnode_find_reference(dev_fwnode(&pdev->dev),
> +				      "usb4-host-interface", 0);
> +	if (IS_ERR(fwnode))
> +		return;
> +
> +	pdev->no_d3_pme_irq =3D 1;

[Severity: Medium]
Can setting no_d3_pme_irq break s2idle wakeup from downstream tunneled
devices when the Root Port stays in D0?

During system suspend, pcie_pme_suspend() runs before
pci_pm_suspend_noirq_common() decides whether the Root Port enters D3.
With no_d3_pme_irq set, pcie_pme_suspend() unconditionally disables
PCI_EXP_RTCTL_PMEIE and skips pcie_pme_check_wakeup() and
enable_irq_wake().

If a downstream device remains in D0 and sets skip_bus_pm on the Root
Port (or bridge_d3 is false, e.g. under pcie_port_pm=3Doff),
pci_pm_suspend_noirq_common() skips pci_prepare_to_sleep() and
acpi_pci_wakeup(), leaving the Root Port in D0 with neither native PME
IRQ nor ACPI wakeup armed.

> +	pdev->pme_poll =3D false;

[Severity: Medium]
Does enabling no_d3_pme_irq expose a race between
pcie_pme_runtime_suspend() and pcie_pme_work_fn()?

When an in-band PM_PME arrives from a downstream device while the Root
Port is still in D0 during its autosuspend delay, pcie_pme_irq() queues
data->work without holding a runtime PM reference.
pcie_pme_runtime_suspend() only calls synchronize_irq() and never drains
data->work or aborts suspend if a PME is pending:

kworker                             CPU1
pcie_pme_work_fn()
  spin_lock_irq(&data->lock)
  pcie_clear_root_pme_status()
  spin_unlock_irq(&data->lock)
  pcie_pme_handle_request()         pci_pm_runtime_suspend()
    ...                               pcie_pme_runtime_suspend()
                                        pcie_pme_disable_interrupt()
                                        synchronize_irq()
                                        return 0
                                      pci_finish_runtime_suspend()
                                        /* Root Port enters D3 */
    pci_check_pme_status()  <-- config read/write behind D3 bridge

Because pci_check_pme_status() does not check PCI_POSSIBLE_ERROR(pmcsr),
a 0xffff read behind the D3 Root Port matches both PME_STATUS and
PME_ENABLE and issues a PMCSR config write across the suspended bridge.

If pcie_pme_runtime_suspend() runs before pcie_pme_work_fn() takes
data->lock, pcie_pme_disable_interrupt() clears PCI_EXP_RTSTA_PME and
sets data->noirq, silently dropping the wakeup while pme_poll is false.

[Severity: Low]
Is it safe to clear pme_poll here without checking whether ACPI wakeup is
actually available?

acpi_pci_bridge_d3() allows D3 when acpi_device_power_manageable() is
true even without _PRW.  When neither the Root Port nor its bridge
satisfies acpi_pm_device_can_wakeup(), acpi_pci_propagate_wakeup()
returns 0 without arming a GPE.

With no_d3_pme_irq disabling native PME MSI in D3 and pme_poll cleared,
that leaves the Root Port with no wakeup path from D3hot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-amd-usb4-r=
p-no-msi-v1-0-edf94f443358@kernel.org?part=3D2
