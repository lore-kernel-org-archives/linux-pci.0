Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034683;
	b=SjtHhRh7rrotnhROcsJm+vjrLJpPD910pSTONsnfgcYa5b+JW0AndXb1QuRs1xg33zl5
	 yI0VLuHE2pVM706B+iLWSwK6deazyU3qD/d7LmZsiOVyM/wZAXY0nvF9DyBbcV4fM9jgx
	 ukoS3apDfruxaQQeanbBpkOhYfaOtanRoCEzmk/eYEANlp6pN5CvXAPTCltF+rOVk03Dt
	 LJaAC0RELiGl1pM/5Cn2h8U0uv1SrImNl5zxiQFY57Ur/wqTS6tDwJ+RFa1cGssV3VlBe
	 bkbiMrMojtRfdoNLAmjQbvJx3OEk3ujPhlIse/ORA900yTHtjYkTiU4GPv5WmbSQZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034683;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WQh6u4jpSkHik0bUpYwyT9Hm/rU3/zRdbkSRirLR5ds=;
	b=LaVKbQtBQRo1kGcvbmHy8OizClH4LZxvpMaSLcenjlGL+G5qDEPXK92aaKOhSoRPIciu
	 jo37s+/5wkrbkzOdXRIc/x8cKWtm0GKffqxBXr+1MqiZB4hmvq8NO1p4qkqjHQqCDwBSU
	 D6qurwNH5ccl3slChUIJyHX5kTUyO2srlhvXl6V7oRet1BoHDefXUDUtLn2uvqrUDI5Nh
	 x+bS2NXwQtzfqCH9Ksvk2VwFHmF2JzjY7pN7L8u7utBMnyWcP7Q1vtUkcRLBl7axIEpJj
	 UChG+Jw0wA2haCxTdeKkwrx6fDT3Tt9hLvSz1xfaAblWF+XH/RrjGY5+9iaoGfYvSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Svpa/h8s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C399B606A31A;
	Sat, 12 Dec 2026 00:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Svpa/h8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F34C1F00936;
	Sat, 12 Dec 2026 00:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034683;
	bh=WQh6u4jpSkHik0bUpYwyT9Hm/rU3/zRdbkSRirLR5ds=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Svpa/h8sQfVmCERD27Ie7/DqikRLlFYKbZPKTdNwHkZ/MITIMIG2Hl0y2+LZUoY1g
	 c+fklbO/NCpGGqGk17FEmwVslUdbnQdyAvDN/lzJFk5wH41SRLOdGNd5llpT8uvTau
	 sCjhwHNqV5V1X5qtUgOsiLbWMwGSUcSac3hm29Vm/dlMLpFmy37zfTW+O+9PbpQQLJ
	 u9nE776mwnAMnCaExgvkyAax3wlf+bYdXVGaxYAGa8rK94N6FL/C7gE0cF3vdYwgBk
	 NCQuJJJkCj5pTgpu/LMVMcvfLfLCrXm6t3ioZfrfbFrBC0rnamt2qayg5i0n8UnrvW
	 38DuNy6knvoWg==
Date: Fri, 11 Dec 2026 18:18:02 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: lirongqing <lirongqing@baidu.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	ibm-acpi-devel@lists.sourceforge.net
Subject: Re: [PATCH v4] PCI/ACPI: Initialize the handle in
 acpi_get_rc_resources()
Message-ID: <20261212001802.GA2299406@bhelgaas>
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
In-Reply-To: <20261209064657.2127-1-lirongqing@baidu.com>

[+cc Henrique, ibm-acpi-devel]

On Wed, Dec 09, 2026 at 02:46:57PM +0800, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> The ARM64 host bridge drivers for Cavium PEM, HiSilicon and Annapurna
> Labs use acpi_get_rc_resources() to find the ACPI device describing the
> host bridge registers that MCFG does not cover.  It matches by vendor
> _HID and by _UID == the segment from the host bridge _SEG.
> 
> If firmware provides no such device, or one without a matching _UID,
> acpi_get_devices() completes the walk without a match, returns AE_OK and
> leaves handle untouched.  acpi_fetch_acpi_dev() then passes the
> uninitialized handle to acpi_get_data_full(), and it is dereferenced in
> acpi_ns_validate_handle() while the host bridge is enumerated.
> 
> This is an expected failure path, not just a firmware defect: Cavium
> falls back to computing the PEM resources on old firmware, and the
> HiSilicon and Annapurna drivers should just fail probe.  With the stale
> handle all three crash instead.
> 
> Initialize handle to NULL so a missing match is rejected by
> acpi_get_data_full() and cleanly turns into -ENODEV.
> 
> Found by inspection; a zero handle is rejected by acpi_get_data_full(),
> so builds with CONFIG_INIT_STACK_ALL_ZERO never hit this.  With the
> default CONFIG_INIT_STACK_NONE the slot keeps its old value, and with
> CONFIG_INIT_STACK_ALL_PATTERN the oops is deterministic on affected
> machines.

tpacpi_acpi_handle_locate() also passes a pointer to an uninitialized
handle as the "void **return_value" to acpi_get_devices().  Maybe this
path never dereferences uninitialized data, but it would take some
analysis to prove it, so it might be smarter to just initialize it.

Or maybe acpi_get_devices() should initialize the return_value itself,
but I haven't investigated that to see if it's feasible either.

> Fixes: 169de969c018 ("PCI/ACPI: Provide acpi_get_rc_resources() for ARM64 platform")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
> ---
> Diff with v3: Refine the commit message;
> Diff with v2: Drop the explicit "if (!handle)";
> Diff with v1: Add the Fixes tag.
> 
>  drivers/pci/pci-acpi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/pci-acpi.c b/drivers/pci/pci-acpi.c
> index 1150f2f..31e2096 100644
> --- a/drivers/pci/pci-acpi.c
> +++ b/drivers/pci/pci-acpi.c
> @@ -82,7 +82,7 @@ int acpi_get_rc_resources(struct device *dev, const char *hid, u16 segment,
>  {
>  	struct acpi_device *adev;
>  	acpi_status status;
> -	acpi_handle handle;
> +	acpi_handle handle = NULL;
>  	int ret;
>  
>  	status = acpi_get_devices(hid, acpi_match_rc, &segment, &handle);
> -- 
> 2.9.4
> 
