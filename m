Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620808;
	b=02FThjzexYMgpSwMv6VvHndfDeyAv4zSBrYrNpBRBmIcTsdLkDCgBBWp/X7oT8mFIcdv
	 GmpULY7CkvoVObs9Uj95b0Ssffd1q+Q9VyTKmOYIAhaaZYD5pY1n0WIzQp32faDhsloIX
	 q6ignMk9SW1M1CgbvXKsGEINYu5TIYsURygKWKrgfmORoenYZaFfCg4EkFx/e/Jfkklp8
	 uQDaRtWOsl0MUudCvmJuh/rnAlFA9dt1ok8wUFdtF8cDR2h3o3FOrek+3YdWtvexcUeDM
	 gsIZqWAKlVhud5ZWXCO2M5aWs4zglo1j7VJmgIeXUrBIDuAWnxRLg+nPf0XTb2Tsu8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xd439gTwzb+ynX55merT5lTW1E6mTrTHTulJVaF8nL8=;
	b=In80dOWIC+MZakKFwfsEr+rVBHuFDz3mapiPtAQabGLyvDfanRuONkfcELRlZLXTEvDI
	 VZpS8lrBwFWYLaE0yx0BxN7gZQC+fb0DbU1iqEm0sUOSYaszhnA2BcekcARROpk4sg9TN
	 gR2wQMAIdgCXnBa2D/LHqRUgwDcHZFjaHDj1SiY/hoBAgwrk0h5Sg/BUEKnHT22xRHiob
	 WGVQ+aNd831Q1UQ1nFcg29UvK6ZN5PSJuTxIuWfZrO6fp221tDkloFIMGJ93GSpENcmBY
	 8XR8VjtyE4L5I3PkgOV/nDLgrGj297MxPTtm5wSzfAMq2yx6ehT7TZNMuKY1sbrWquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVOO1o+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52341606A32D;
	Fri, 18 Dec 2026 19:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVOO1o+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FEDA1F000DA;
	Fri, 18 Dec 2026 19:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620807;
	bh=Xd439gTwzb+ynX55merT5lTW1E6mTrTHTulJVaF8nL8=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=fVOO1o+tJVN+OKtHcNbHT2XEZGuRNQDdo23a9FlgzYFHZDOBbHsDGIeBhRWD4OZX3
	 FjrhuSzhoW7joLIpVjLVhozJVlXLMV5nsf7EC4bgGuAL4IWUglqN8m+IgL9BX5MWTT
	 n5Tu5mxdVLqsCQ0++IF7HvSaSWzLu15TjqgyzJHmlpBna9Nq4lRyQ563Vzl4XXGckE
	 OUd5Y/h3k6yuMUnAyjSuc5TqpG1r5fAC8sBaMaUnwFjUbB7/q3xfx66t0OSEkfcF9c
	 YDq0gvtX3qXNhrT0g3cpxjhl88lQ3fa3A4eZC+DjqyclymI1rRwcoKb946b+iGbJXJ
	 Xse51hXcRWutA==
Date: Fri, 18 Dec 2026 13:06:46 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Message-ID: <20261218190646.GA3027310@bhelgaas>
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
In-Reply-To: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 04:22:49PM +0800, Shawn Guo wrote:
> On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
> (PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
> same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
> any of them, and the global IRQ handler only looks at
> PARF_INT_ALL_STATUS.
> 
> Some endpoints send a Device Readiness Status (DRS) message after link
> up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
> latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
> the level triggered global IRQ asserted. The threaded handler then runs
> in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
> and stalling the boot (RCU/SRCU stall warnings).
> 
> Mask all PARF_INT_ALL_3 events and clear any latched status on Nord in
> qcom_pcie_host_init(), after ops->post_init() and before PERST# is
> deasserted, so the mask is in place before the endpoint can send DRS.
> PARF_INT_ALL_3_MASK is reset along with the controller core, so doing
> it in qcom_pcie_host_init() covers every path that resets the core:
> probe (before the global IRQ is requested), qcom_pcie_reset_root_port(),
> and system resume through dw_pcie_resume_noirq().
> 
> Fixes: f75d2d64fff1 ("PCI: qcom: Add Nord PCIe controller support")

Since f75d2d64fff1 is still queued and hasn't been merged upstream
yet, would you object to squashing this fix into that commit, so
there's no bisection hole, nobody will trip over this tight loop, and
it's one less thing to backport?

> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
> Changes in v2:
> - Mask and clear PARF_INT_ALL_3 in qcom_pcie_host_init() rather than in
>   probe and qcom_pcie_reset_root_port(), so that system resume is covered
>   too (PARF_INT_ALL_3_MASK reads back 0x43fff after s2idle on Nord RRD)
> - Drop the qcom_pcie_enable_global_irq_events() helper and keep both
>   PARF_INT_ALL_MASK writes where they were, so the global IRQ events are
>   not unmasked before the handler is registered (Mani)
> - Drop the code comment and reword the @mask_int_all_3 kernel-doc (Mani)
> - Add Fixes tag (Mani)
> - Link to v1: https://lore.kernel.org/all/20261114084700.907031-1-shengchao.guo@oss.qualcomm.com/
> 
>  drivers/pci/controller/dwc/pcie-qcom.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
> index a890acd3ddb1..37a279c9f12d 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> @@ -73,6 +73,8 @@
>  #define PARF_DEVICE_TYPE			0x1000
>  #define PARF_BDF_TO_SID_TABLE_N			0x2000
>  #define PARF_BDF_TO_SID_CFG			0x2c00
> +#define PARF_INT_ALL_3_MASK			0x2d8c
> +#define PARF_INT_ALL_3_CLEAR			0x2d90
>  
>  /*
>   * Outbound blocker range registers. The blocked range has a write pair
> @@ -294,6 +296,8 @@ struct qcom_pcie_ops {
>    * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache
>    * snooping
>    * @firmware_managed: Set if the Root Complex is firmware managed
> +  * @mask_int_all_3: Mask PARF_INT_ALL_3 events, which are unmasked by default
> +  * and are not handled by the driver
>    */
>  struct qcom_pcie_cfg {
>  	const struct qcom_pcie_ops *ops;
> @@ -301,6 +305,7 @@ struct qcom_pcie_cfg {
>  	bool firmware_managed;
>  	bool no_l0s;
>  	bool disable_cgc;
> +	bool mask_int_all_3;
>  };
>  
>  struct qcom_pcie_perst {
> @@ -1522,6 +1527,11 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
>  			goto err_pwrctrl_power_off;
>  	}
>  
> +	if (pcie->cfg->mask_int_all_3) {
> +		writel_relaxed(0, pcie->parf + PARF_INT_ALL_3_MASK);
> +		writel_relaxed(~0U, pcie->parf + PARF_INT_ALL_3_CLEAR);
> +	}
> +
>  	qcom_pcie_clear_aspm_l0s(pcie->pci);
>  	dw_pcie_remove_capability(pcie->pci, PCI_CAP_ID_MSIX);
>  	dw_pcie_remove_ext_capability(pcie->pci, PCI_EXT_CAP_ID_DPC);
> @@ -1741,6 +1751,7 @@ static const struct qcom_pcie_cfg cfg_nord = {
>  	.override_no_snoop = true,
>  	.no_l0s = true,
>  	.disable_cgc = true,
> +	.mask_int_all_3 = true,
>  };
>  
>  static const struct qcom_pcie_cfg cfg_sc8280xp = {
> -- 
> 2.43.0
> 
