Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921628;
	b=fv/Jrq3SIU5vVOKsNLCfevWIYJDEMW1NBUXBKvyyOC9fDykj5sj/kdbjshqEFJo5q/o9
	 AXqXdnwbSptpkZDQC94CtAQ1vYbMsSe5ctk2Wsf8vNAdk68nypUcv8DQNNfNOKCOCehex
	 nosI3GERI1fQpXahhpayXhaPEmy1B9ncr5kDOGoQ1w+txDLUCSljyYVEcQ1fglWhxzwSI
	 a9BlrpvQOsxzNAE79+LWMdpPRsMX42EdjGZPYdLSoFXBRsjQaxZa3LS6Tr5xQz9OgvODG
	 UFATnsx1vsPWKOPx0jzxiQ13vYNSRkTn5k+bWWHh9qjkGdkiGP3b6XxW2dQ4r/FXhlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AXM+W/wWVg9YKB8jBcN8nRZTAlOArCIEbPs3Eg0uGp0=;
	b=IG0rKdbuJUP/FnE7arKD7Po3E6qQRPDx9nhylTXjEUbOslR2JpNgFhyDAIBjtjq2DRb2
	 ht6RC6LvfUTqtGyFX5WccjggNeh75k1taBAo+TUmLwXjEKQHBX3Roay57H4NaY0wM4pUF
	 dAuvL6vrcLokhPcEajaImfBSx6vr2Z8byOdhTdLMWzZKHR0zp+Z9nZ2sNFrxtX5mkmkJU
	 W2hA3yZzH82Bx6/MfT8hF1/hCDziqOi+Ue7pWHYsn8m3Q2wO0jB8OzIt4adyQ+GabcmSZ
	 ZXNCiSbtqntD98AlvLTJN53MrvpgCOF8uqMuXs9rzfoxsHnAasIl+ODZjjrkybNN75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLvmzFfM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DB9606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 06:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLvmzFfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D4C1F000D9;
	Tue, 22 Dec 2026 06:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921627;
	bh=AXM+W/wWVg9YKB8jBcN8nRZTAlOArCIEbPs3Eg0uGp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RLvmzFfMOmvOg/Vn/TWupI/ZneUeDU3WxiKUcnWkqDDxE5POmbj22KStvmFIQ5wp9
	 I2JF0xPrZYu1coqrIGKtDaonOBWNosU2mWAZVKAYBTxRaH5TO6FxlnuFypPK8MopNI
	 Vq9QhDf9z6zasXIHPCLol4DdMzQm7TpjEheN2ZnY6CXJRKaSscBohd0R555UG3VWUg
	 pgZWpdJ1Px2gVXjcEYUyoBbjw3b1+37JUtDQ/5L0lj6Lyw4YEBXtzBmyFHYWALP8Uf
	 u9TB3K8UP/PTSZzpEQReim0QM8Qypb01cFSGNuEjNmuUhdKD9Kahb5h8rA+GvY5Wmd
	 FbVKGrxksSouQ==
Message-ID: <sashiko-outbox-283865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/pwrctrl: tc9563: Add device link between PCIe host
 and I2C adapter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222-tc9563_i2c_fix-v1-1-0db4dfd8bd1f@oss.qualcomm.com>
References: <20261222-tc9563_i2c_fix-v1-1-0db4dfd8bd1f@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:40:27 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI/pwrctrl: missing DL_FLAG_RPM_ACTIVE breaks tc9563
  resume_noirq I2C
- [High] PCI/pwrctrl: resume_noirq link cannot unblock suspended I2C
  controller IRQs
- [Medium] PCI/pwrctrl: DL_FLAG_PM_RUNTIME defeats I2C controller
  autosuspend
- [Low] PCI/pwrctrl: tc9563: commit message contradicts fw_devlink
  i2c-parent tracking
--

commit 811c98e1e5b127faefc8d3af4a0bc000c7db766e
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

PCI/pwrctrl: tc9563: Add device link between PCIe host and I2C adapter

This commit adds a stateless device link with DL_FLAG_PM_RUNTIME between the
PCIe host controller and the I2C adapter in tc9563_pwrctrl_probe(), and
removes it in tc9563_pwrctrl_remove().

> The PM core has no knowledge of this dependency: "i2c-parent" is not
> tracked by fw_devlink, and the PCI core device links to pwrctrl devices
> were removed by the same commit.

[Severity: Low]
Is this explanation of why fw_devlink and commit b921aa3f8dec
("PCI/pwrctrl: Switch to pwrctrl create, power on/off, destroy APIs")
leave the dependency untracked accurate?

drivers/of/property.c already tracks "i2c-parent" via parse_i2c_parent(),
including explicit handling for TC9563 ("pci1179,0623").  fw_devlink does
not enforce suspend/resume ordering on dev->parent because "i2c-parent" is
on the child TC9563 DT node, so fw_devlink_create_devlink() only creates a
FW_DEVLINK_FLAGS_PERMISSIVE (DL_FLAG_SYNC_STATE_ONLY) proxy link on the
ancestor PCIe host.

Also, the device link removed by b921aa3f8dec in drivers/pci/bus.c linked
the downstream struct pci_dev to the pwrctrl platform device, not the PCIe
host controller to the pwrctrl device or I2C adapter.

> diff --git a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c b/drivers/pci/pwrct=
rl/pci-pwrctrl-tc9563.c
> index 4091a2f30aa72..9f43ca0bb4aca 100644
> --- a/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
> +++ b/drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c
> @@ -731,13 +731,31 @@ static int tc9563_pwrctrl_probe(struct platform_dev=
ice *pdev)
>  	if (ret)
>  		goto remove_i2c;
> =20
> +	/*
> +	 * The PCIe host powers on TC9563 from its resume_noirq callback and
> +	 * the switch is configured over I2C, so the I2C adapter must resume
> +	 * before and suspend after the PCIe host. DL_FLAG_PM_RUNTIME extends
> +	 * this to runtime PM, for when the host supports runtime suspend.

[Severity: High]
Can ordering resume_noirq callbacks actually allow TC9563 I2C transfers to
succeed when the I2C controller relies on suspended interrupts?

dpm_resume_noirq() runs dpm_noirq_resume_devices() to completion before
calling resume_device_irqs(), so any IRQ without IRQF_NO_SUSPEND remains
disabled with IRQS_SUSPENDED throughout qcom_pcie_resume_noirq().  Most
in-tree Qualcomm TC9563 boards use i2c-qcom-geni, which has no polling or
.xfer_atomic path and waits for completion on an IRQ (gi2c->irq or GPI DMA
gpii->irq) that does not set IRQF_NO_SUSPEND.

Even if the I2C adapter resumes before the PCIe host, geni_i2c_xfer() in
tc9563_pwrctrl_power_on() will time out waiting for a suspended IRQ and
leave the switch unconfigured.

[ ... ]

> +	if (!device_link_add(dev->parent, &tc9563->adapter->dev,
> +			     DL_FLAG_STATELESS | DL_FLAG_PM_RUNTIME)) {
> +		ret =3D dev_err_probe(dev, -EINVAL,
> +				    "Failed to link PCIe host to I2C adapter\n");
> +		goto remove_i2c;
> +	}

[Severity: High]
Does omitting DL_FLAG_RPM_ACTIVE still leave the I2C controller suspended
during qcom_pcie_resume_noirq(), causing geni_i2c_xfer() to fail with
-EACCES?

qcom_pcie_probe() calls pm_runtime_enable() and pm_runtime_get_sync()
before creating pwrctrl devices, so dev->parent is already RPM_ACTIVE here.
Without DL_FLAG_RPM_ACTIVE, a stateless DL_FLAG_PM_RUNTIME link neither
resumes the supplier nor increments link->rpm_active, so i2c-qcom-geni
autosuspends to RPM_SUSPENDED.

During system suspend, pm_runtime_force_suspend() then skips setting
needs_force_resume, so pm_runtime_force_resume() leaves the I2C controller
suspended with disable_depth =3D=3D 1 during dpm_noirq_resume_devices().  W=
hen
qcom_pcie_resume_noirq() -> tc9563_pwrctrl_power_on() calls
geni_i2c_xfer() -> pm_runtime_resume_and_get(), rpm_resume() returns
-EACCES and aborts switch power-on.

Conversely, if qcom_pcie_probe() defers and retries after the link exists,
pm_runtime_get_sync() calls rpm_get_suppliers() and keeps the I2C
controller RPM_ACTIVE, so runtime PM state diverges depending on probe
order.

[Severity: Medium]
Won't DL_FLAG_PM_RUNTIME block I2C controller runtime autosuspend for the
entire active lifetime of the PCIe host?

Whenever dev->parent transitions to RPM_ACTIVE (such as on a deferred
qcom_pcie_probe() retry, on a runtime-PM-capable host, or if
DL_FLAG_RPM_ACTIVE is added), rpm_get_suppliers() calls
pm_runtime_get_sync(&tc9563->adapter->dev).  Because I2C controller
drivers do not set pm_suspend_ignore_children() on adap->dev.parent, this
keeps adap->dev.parent->power.child_count non-zero and makes
rpm_check_suspend_allowed() return -EBUSY.

That permanently defeats autosuspend on i2c-qcom-geni and pins its clocks,
interconnect bandwidth votes, pinctrl state, and IRQ active.  I2C
transfers already runtime-resume the controller on demand and
i2c_mark_adapter_suspended() is only called in system sleep or shutdown
paths, so dropping DL_FLAG_PM_RUNTIME avoids this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-tc9563_i2c=
_fix-v1-1-0db4dfd8bd1f@oss.qualcomm.com?part=3D1
