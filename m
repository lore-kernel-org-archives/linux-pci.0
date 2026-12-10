Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863820;
	b=IdjZUvmcBLsi5CcyujrdWejFiamijKQdtpvf0PnO8JfewYFI2WIgf4IVGHq0ue+XMUED
	 5UOvjkq1OWCSBRCHvd8qYRLwGhXd/YzquDiIasIheVWcKUSQMP9FPtBHC+ix8bzJYbekp
	 YEjGLiL6L1zxvXAeaB7pTeCm6nZExzwNPoRQ1zh13tCAaJ1NezN+FGExpdYczL/Ul+gFv
	 blYSBt5C9+2mKVyiUL5CyOXjAukxnyaiRPQXkDPG2ImjpxCjjNVts486G7J3n8IpaZl6y
	 yllnJTIUVAwEHGidScpod0aVLH5tao0SvwPsmIrh3sZN/dNJbud8fBJIoLYU5OG883g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863820;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z9lNO6TcwrMExGvFOKu6QYOHsr5NXS78s8mIEqdHTvo=;
	b=zACU6PaUvRAvnjE8ywrHptChYZrNuFiLOKH3Ffc1tahb1QqHftnnl/VjNUfpAbv4LE4Y
	 ColvaNs9WyRtb2PtSawPPND9raiyVB+g2euDw8qLg/hY+TeTGwnPHxgg8VTNafWLGM2nr
	 IDZJkfUB6sa9mk7YqUI1yBTDx7MaGz6Ngxq1rjRM0Q02j21sqskgmuQH8hH+2KhxzVAfr
	 ZF6jqhe2S6SAlueJKHgvgO9PExBUogn4eLmS8UjYXA+Do9w+V1lPB/waCE8uARt5Vp7FL
	 +ys5gfkQiNOhmS2V9zVMuTFOvO10azPaptfxg3Y6Q/pcfj3lsHQr84t3Rb8YdO3s6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSDFthXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38CD606A697;
	Thu, 10 Dec 2026 00:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSDFthXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC60E1F00A10;
	Thu, 10 Dec 2026 00:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863819;
	bh=Z9lNO6TcwrMExGvFOKu6QYOHsr5NXS78s8mIEqdHTvo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZSDFthXVcfkSlW5eHM5OU8GGRp3WBDLDnx0ozD1nU9mQwgI7FF2hB2euthTvVGa3a
	 /v4dsiz4XpxLKfKu4n3P5QaESHxpTD17uquYVssaPxBKskmwq+c8zHTICcGk6i0AfG
	 aqH1rZ4oqTkWAU4UhUSoVoOQR8Bnx5MrHzHpkVij0fD/e289dJeeTyc8TjrxRTyKFU
	 q1bIbHzRGJnIg+78gKww5uBKAWODfy6pixpb3txr3wAyqUuVZgGirqWjr19WMILd4z
	 6LbvZPjOU0rVHDBELowDDh4kJhz7hDaFffTeHLHM32+j9DFJy/YNKbZxSsDIo+baBP
	 PttL9rKHsFSeg==
Date: Thu, 10 Dec 2026 00:50:08 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo
 <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai
 Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Saket Dumbre
 <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang
 <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Mahesh J
 Salgaonkar <mahesh@linux.ibm.com>, Oliver O'Halloran <oohall@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/22] ACPI: APEI: GHES: revalidate the error status
 length after copying
Message-ID: <20261210005008.1ffd8f84@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-6-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-6-157aac88560b@arm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 03 Dec 2026 13:40:11 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> GHES first reads an error status header to validate its length and size the
> destination buffer, then copies the complete status block. Firmware can
> change the header between those operations. If the second header reports a
> larger length, cper_estatus_check() can walk beyond the copied buffer.
> 
> Recalculate the length after the full copy and reject records that are
> shorter than the status header or larger than the supplied buffer.

Similar to earlier, I'm not convinced that defending against malicious firmware
is really a problem we want to solve.  But if we do I'd check for a precise match
not a 'did it fit.




> 
> Fixes: e00a6e3392cb ("ACPI / APEI: Split ghes_read_estatus() to allow a peek at the CPER length")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 6344bfc15a50..d4ddf3c79216 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -421,7 +421,21 @@ static int __ghes_read_estatus(struct acpi_hest_generic_status *estatus,
>  			       u64 buf_paddr, enum fixed_addresses fixmap_idx,
>  			       size_t buf_len)
>  {
> +	u32 len;
> +
>  	ghes_copy_tofrom_phys(estatus, buf_paddr, buf_len, 1, fixmap_idx);
> +
> +	len = cper_estatus_len(estatus);
> +	if (len < sizeof(*estatus)) {
> +		pr_warn_ratelimited(FW_WARN GHES_PFX "Truncated error status block!\n");
> +		return -EIO;
> +	}
> +
> +	if (len > buf_len) {
> +		pr_warn_ratelimited(FW_WARN GHES_PFX "Invalid error status block length!\n");
> +		return -EIO;
> +	}
> +
>  	if (cper_estatus_check(estatus)) {
>  		pr_warn_ratelimited(FW_WARN GHES_PFX
>  				    "Failed to read error status block!\n");
> 

