Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869064;
	b=cfUVPSb15elPomt7BaH6Mda3Qf5890rCkxx2BKqxUjSD/XHfXxy5bE4ix1KBiB3ary/U
	 1d7xSSSihHyVS69iAisJHhR6snvPYVau9kwt7QP46lyiB2EDWOogMoBaO/RfpQfTEmByA
	 w2KmDaBJzLDtr4vBP8XpINePBPu5vcGwHWU53wAtA1Mzb4STfuTxNPOcDGIwNHNSkqFJR
	 ydbRbvTkd4oqMtzbBLw5zlqSdA7UxlhNnlwCcHEeNlOhpXwBnGwu2IqJBAMd9DxZAs2o/
	 cQAAPoH0R5JtWbSLI8Pm6fmRuoL0d/Ow7p4unmuWrVxScEY93uTDVamb8/lsyNEiHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7GHxS9XgpeEGwTzgo2N/mepnr4GH/WmBSw05qX9+uPw=;
	b=yBgmOk5ynrwuAlPy7OWwtNi3bH67zHb4/vOGt6a0cGlfYuaNSQiLJhZrQRi4NU28lq3O
	 Watv37v7NVm7Jnsw3JZV4+wKQ6c3TxtudQWuWdm/WEExBqDsUZ8AhCDsD/dRqopcLtVtr
	 Ca1lePcmkjhG8+mC41y1EjqYl1zLwlwa79r4aiYRTDdcc5aAYqGtVKh8Ez8YE7PW/IwLZ
	 2MnKVH/EBqbGDnp883rvuGTxAdgZZBEBzYd5CiFOVLEKY4SfEEleR6vpHCtFzgye2w/EI
	 k2qIBevqSe8bg7TSS1+2hy3fyJXCLNZI63rRzhkv+93P0sVIRsDMVGrn2ZvoVDB7ZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkqUpXxK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D246606A333
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkqUpXxK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310741F000DA;
	Mon, 21 Dec 2026 16:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869064;
	bh=7GHxS9XgpeEGwTzgo2N/mepnr4GH/WmBSw05qX9+uPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bkqUpXxKlo/FDr2RZRXJjOAArRmRwt835PZ4XiQoCDw9wiuFNMKaIXf4ZS0u3E2qg
	 9eo9F6pvQ1JhIvvp3gI45QtssC8pN65Fp6fhSCctQ26lBp5JHZDIFIqb644TtHHbOd
	 kGcBJGgV7G6dzQVhuEzh6ggtAFfMlpWk0QOSsjGeajfSMwHJ4TW3hotZshTrb0OGY+
	 nXEI6pFrKqSkJ5qAFinrdUmm6mILSZBNSr/gz6c9qbZJ5AHTRa7qLVCM+7gaMBgOl8
	 cFoO/WzWSs0FUezgB/s8UNLNPA5O9/uIz9eSyChdcV4qev/VeM+h1x1ZT22ql51Mfn
	 fVuc5vba2L7mg==
Message-ID: <sashiko-outbox-281912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] PCI: pciehp: Return -ENODEV if Power Controller
 Control can't be read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernand Sieber" <sieberf@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221155332.92609-3-sieberf@amazon.com>
References: <20261221155332.92609-1-sieberf@amazon.com>
 <20261221155332.92609-3-sieberf@amazon.com>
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
Date: Mon, 21 Dec 2026 16:04:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: pciehp: pciehp_disable_slot() sets OFF_STATE after
  -ENODEV skips removal
- [Medium] PCI: pciehp: pciehp_get_power_status() misses
  non-DEVICE_NOT_FOUND read errors
--

commit c7bdf4bd953ba33b776cbe4905755323712a493a
Author: Fernand Sieber <sieberf@amazon.com>

PCI: pciehp: Return -ENODEV if Power Controller Control can't be read

This commit changes pciehp_get_power_status() to return -ENODEV when
reading Slot Control fails or returns all ones, and updates callers to
check and propagate the error.

Link: https://lore.kernel.org/all/20261218170035.1261019-1-rathodpriyank@go=
ogle.com/

[ ... ]

> diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pcie=
hp_ctrl.c
> index 7805f697a02ce..780dd864e557b 100644
> --- a/drivers/pci/hotplug/pciehp_ctrl.c
> +++ b/drivers/pci/hotplug/pciehp_ctrl.c

[ ... ]

> @@ -361,9 +364,12 @@ static int pciehp_enable_slot(struct controller *ctr=
l)
>  static int __pciehp_disable_slot(struct controller *ctrl, bool safe_remo=
val)
>  {
>  	u8 getstatus =3D 0;
> +	int ret;
> =20
>  	if (POWER_CTRL(ctrl)) {
> -		pciehp_get_power_status(ctrl, &getstatus);
> +		ret =3D pciehp_get_power_status(ctrl, &getstatus);
> +		if (ret)
> +			return ret;
>  		if (!getstatus) {
>  			ctrl_info(ctrl, "Slot(%s): Already disabled\n",
>  				  slot_name(ctrl));

[Severity: Medium]
Should pciehp_disable_slot() still force ctrl->state to OFF_STATE when
__pciehp_disable_slot() bails out with -ENODEV?

Returning early skips remove_board(), leaving subordinate devices
configured, while pciehp_disable_slot() unconditionally sets ctrl->state
to OFF_STATE.  On a transient read failure (such as an upstream AER/DPC
reset), later sysfs disable calls and surprise removals will skip teardown.

Restoring ON_STATE on -ENODEV in pciehp_disable_slot(), similar to how
pciehp_enable_slot() restores OFF_STATE on error, would keep ctrl->state
consistent with the configured devices.

> diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pcieh=
p_hpc.c
> index 3bb4d882f5164..3a63c44c565fe 100644
> --- a/drivers/pci/hotplug/pciehp_hpc.c
> +++ b/drivers/pci/hotplug/pciehp_hpc.c

[ ... ]

> +int pciehp_get_power_status(struct controller *ctrl, u8 *status)
>  {
>  	struct pci_dev *pdev =3D ctrl_dev(ctrl);
>  	u16 slot_ctrl;
> +	int ret;
> =20
> -	pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &slot_ctrl);
> +	ret =3D pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &slot_ctrl);
>  	ctrl_dbg(ctrl, "%s: SLOTCTRL %x value read %x\n", __func__,
>  		 pci_pcie_cap(ctrl->pcie->port) + PCI_EXP_SLTCTL, slot_ctrl);
> +	if (ret =3D=3D PCIBIOS_DEVICE_NOT_FOUND || PCI_POSSIBLE_ERROR(slot_ctrl=
))
> +		return -ENODEV;

[Severity: Medium]
Can pcie_capability_read_word() fail with an error other than
PCIBIOS_DEVICE_NOT_FOUND and still report power on?

Host controller drivers such as dw_pcie_rd_other_conf() and
advk_pcie_rd_conf() return PCIBIOS_SET_FAILED on downstream config read
errors or timeouts.  pcie_capability_read_word() resets slot_ctrl to 0 on
any non-zero return, bypassing PCI_POSSIBLE_ERROR(slot_ctrl).

Because PCI_EXP_SLTCTL_PWR_ON is 0, pciehp_get_power_status() then returns
0 with *status =3D 1 instead of -ENODEV.  Since pcie_capability_read_word()
returns 0 for all valid reads, checking ret || PCI_POSSIBLE_ERROR(slot_ctrl)
would catch all config read failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221155332.9260=
9-1-sieberf@amazon.com?part=3D2
