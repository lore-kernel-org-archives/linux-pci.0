Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864150;
	b=re8ZXB996t26bAjCrpoRUGVSBXd/c/64214DQyJBR83aof/yL2lw0SSvQKhjetXAUMjg
	 3X24TwKgz+Sy+mIaLNF5Mi0UGWfOeRhBNzEQnG9+TneA8hUQaqRXNUUZnVrFkWWoFwDPF
	 tFH/fiCaH73Jktix83ChfAs46+QlWOby25R7Clax4MjTK3a261jDDwaCDpk3hgpFYo32m
	 Bwn5Pm1Qd7xlp5NU1aQqfcc5SIP3ylszZg+s1IJ3PsqdtaGpz0RgNOQchVDYm7BDPRb9A
	 Dhr9sW5cD1tJQw3dh3bRajsxAY23gSXQfUlZmHNU7D9/zPBDxrqv9z0Cxnw4V/LQhag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864150;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EJ8I6noW/Lowuzn6kEtmMshkaXRdBT8UVpoa30Pv7H0=;
	b=IrBGwVl2nYLK39rWIT1Za2ulS9e8jcyo4Xg8TXfFOGNDMypDDHIagGaJoUEMFTWu3bXT
	 zHuYIydHIf8soOBWCHfxpBcoG4vOz9zcZJUjRwg9QJVQ6XyDyhaNzpIs2GM4aS1pMKG9Q
	 n5a3u8fYiLLr0+4X8GVBTexehmRFKvnuSnljzRsaD3D0mKHEKN1h0ygOc26TFqer5MGs1
	 gmi9/HTizUmwsEZMvTQwD97p8WvkHF6LMd7L7836jKVLIg6LQgLWKq88khfhD2zlccseB
	 wu1UlyA85/D0M6JCvWpE4slUoCZU5FoJVWwzbCtftQIyTiigSi3W6rQ17mfZv73RZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2Wte0Ll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C9E606A339;
	Thu, 10 Dec 2026 00:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2Wte0Ll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F116C1F0092B;
	Thu, 10 Dec 2026 00:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864150;
	bh=EJ8I6noW/Lowuzn6kEtmMshkaXRdBT8UVpoa30Pv7H0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S2Wte0LlmhM0gJ/2TenmiBUliopu+i6IJrwK6neo35kv8KIbRy3SGXCj8tGyHTkCw
	 tGqkNznXGAN/EoA778jv3CKOnnFSTAm3nxFlnq1xN4gD8BazhSvqtuFspgEAY+P0ET
	 +h9Xe2yQanKjUFLJcQ/GnsWhISZ6D++zijYW0QI3Qi0UnGa/DrCI4A8JLzJaNWCEaj
	 geWz/tHk4BSOoWEkWtxjMiFiWiFAH4vwXCPWgnLAc8ltsI9ChDrqTYZQTvu4+dEeIc
	 6DGOjO13AHCA8R2T3qnK/s9IpHsrF3/suuzKilUWA8zOSiW39hf4yN6vW1aYPFF1Lh
	 jT5wM0NzlcIBA==
Date: Thu, 10 Dec 2026 00:55:36 +0000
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
Subject: Re: [PATCH v8 07/22] ACPI: APEI: GHES: free an estatus cache entry
 when no slot is found
Message-ID: <20261210005536.5608eb13@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-7-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:12 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_estatus_cache_add() allocates a new cache entry before looking for a
> slot. If every populated slot has a zero average period, the selection loop
> can leave slot at -1. The unpublished entry and its allocation counter are
> then leaked.
I'm going to guess in practice that never happens, but the code is easy
to understand and perhaps easier than reasoning about why it can't happen.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Return the entry to ghes_estatus_pool and balance the allocation counter
> when no slot is selected.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260617141000.8392A1F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index d4ddf3c79216..b38806d205ab 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -1233,6 +1233,10 @@ ghes_estatus_cache_add(struct acpi_hest_generic *generic,
>  		if (victim)
>  			call_rcu(&unrcu_pointer(victim)->rcu,
>  				 ghes_estatus_cache_rcu_free);
> +	} else {
> +		gen_pool_free(ghes_estatus_pool, (unsigned long)new_cache,
> +			      GHES_ESTATUS_CACHE_LEN(new_cache->estatus_len));
> +		atomic_dec(&ghes_estatus_cache_alloced);
>  	}
>  }
>  
> 

