Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691245;
	b=XGyWJIJocu3a8opDgkD0dQVj0sQzbkWmb2/O8p9HxclAEh6DdJ5sNnNqFHXv1Nyj4sI6
	 vWWAhBupV21GY36Lxu/3y0tTDDTB5uwju/KAmiF/RUcjGbHMljmyR2Yu4t/8ckqnHntlA
	 HUgWcHHlW/jiwFbOD9SY1Wkmr6lmyPU8oKcVV7abPj8UAEweI3+QPK+EFyWVoZn7ywFDV
	 jZ+1WL8kPOTUZin4ZSv1WpB8Sta9WPJc1EaA228OwB5EtlcxbymqwXHKbo8T3wNpqL2Ay
	 Fp/4leX9sIjFCZ15uuCM4kJV3ynvfoz+WverJthzyzg7LLMm2KDvOtAk6ov4Hb922hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691245;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+nTcjiYNNaRK8fsbdOugw11Lj5BmSVy1DK2UOttHol0=;
	b=2mP/0ScI0ltan11FzTzQWkKpnrruz3BMOjfg8EuiUDJxnOBT+kWCMqfdUxWg3JavVnIU
	 CErjaOkdy9cLI/xUvSoXeG2LybZiI5QyWiV0lIS722X38VFJzB4TM5DZOEIzQE5VO8Lhj
	 orJhaB67EPXZO+tAeabAdksUfll4T4vULBFfPPHyTZ3S1cBZpYAj0Xrw3Pt9IhUzmbtA2
	 +wh8ODfkVBIi/XlEgPg7x0LJMGZUjDMeLIvaA8ftug8WheXmtcJooqcWiJNvDY90ZNt3m
	 oOIc17ScTxl6c2aBGZ553uU4UzOQ08w6SMxBSH9XVCtM1GxdfCUHkbL7karm/lBGwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDUWDBtY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDA2606A33A;
	Tue,  8 Dec 2026 00:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDUWDBtY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04981F00A12;
	Tue,  8 Dec 2026 00:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691245;
	bh=+nTcjiYNNaRK8fsbdOugw11Lj5BmSVy1DK2UOttHol0=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=FDUWDBtYdW8wFOdR8EJxvHe4f4IGj/LvpmduPFq/JeNdAt5ZyKiF7unfa4mQ2EP9y
	 KvsTqIbsC5XlHVHwLLSe9QAoLA9q+0l0CDeRYar0EXMOJcpKrK0+Ffwk5HQZ8EINom
	 PAvddxkZVU2fJDq7n9E73hPDllNW2IaWCQ/DpLI3i1MiKCgkutUBslGCuNdOyjF8To
	 iHKUD4vhmPmFBjzLDJueiQ5l0MYmMFHpOTx5fAuMk0MZce56rf+NI/YQ674yjv4I07
	 wX2x9CKyU9H74QAdYyDG43AEDE7ArVZFX78z+XoHDgrMqsBLXRC4ZkWayaSLWf4MJ6
	 +okLo7f1nwD5Q==
Date: Mon, 7 Dec 2026 18:54:03 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: lirongqing <lirongqing@baidu.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] PCI/ACPI: Initialize the handle in
 acpi_get_rc_resources()
Message-ID: <20261208005403.GA1527560@bhelgaas>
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
In-Reply-To: <20261116120721.1713-1-lirongqing@baidu.com>

On Mon, Nov 16, 2026 at 08:07:21PM +0800, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> acpi_get_devices() returns AE_OK even when the namespace walk finishes
> without a match; in that case its return_value argument is not written,
> because it is only updated when a match terminates the walk early.  The
> caller passes an uninitialized acpi_handle, so on the no-match path a
> stale stack value is handed to acpi_fetch_acpi_dev(), which treats it as
> an ACPI namespace node: acpi_get_data_full() rejects a NULL handle up
> front, but the garbage value passes through and is dereferenced in
> acpi_ns_validate_handle(), which may crash or yield a bogus acpi_device.
> 
> Initialize the handle to NULL.  A missing match then makes
> acpi_fetch_acpi_dev() return NULL, and the existing NULL check on the
> returned acpi_device turns it into -ENODEV as intended.

Thanks.  Can you distill the subject line and commit log into
something more meaningful?  This is basically line-by-line description
of the code, but I'd like to connect it to the higher-level issue.

I see that we end up dereferencing a garbage pointer, but I don't what
situation causes this.  Since you mention 169de969c018, I guess it's
because acpi_get_devices() looked for a device ("AMZN0001",
"HISI0081", or "CAVA02B"?) with a _UID that matches the _SEG value
from a PNP0A03/PNP0A08 PCI host bridge and didn't find one?  So is
this a symptom of a firmware defect?  Obviously we shouldn't crash
even if there is a firmware defect; I just want a little back story
here.

> Fixes: 169de969c018 ("PCI/ACPI: Provide acpi_get_rc_resources() for ARM64 platform")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> ---
> Diff with v2: remove check if handle is NULL
> Diff with v1: add fix tag
>  drivers/pci/pci-acpi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/pci-acpi.c b/drivers/pci/pci-acpi.c
> index e260089..f14f74d 100644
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
