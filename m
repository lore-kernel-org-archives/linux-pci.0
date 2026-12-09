Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858927;
	b=WdG3Jm/SlhX7xyaHWGGE8XCgHtiGThHAI0+yfyQ81Sjo5t9EqsYn2sJPo58QO64SDACg
	 CAQOzS4gu6WuLPlJkUH9Q1139VnHh3XDeqo/JKhRxwobC6GwDzxauKYj8H+XWGdeFVqQD
	 f7b9H6R1Kz5/AhKCfB/Lrl2ad9oxoqNx6ZCkSm9RJyPfwbAPFyo3HHINbbGlJMGwXDhYP
	 cu3bEQQK3yyROjyiucHy+F/iNu2BpQIzIwLAoQxd82HPIHKaGukeYT1M86y/cMLcIlbJb
	 2ZnuWhGl8fhkWwtBGKP7+NdrOVmgDZ+CJEBSozHU5d90OpOjKZlfSkbgCgrkHC+7rDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858927;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MuZn343Ofxtaf1cL5gFD+fAt9AZl7QVRu63AXv0Lkmk=;
	b=wYwpxaUndjqhDEc2st3S9dKyoceZ+Fc/kObPDFSj/x7/ire2soNnEMcqHaIsU0nmf1t5
	 DeZlUlGFCdXFf+DOzMLe2csg0rMMTbkZzWaw06smCX+MnbNVULFQfvB8kOs0N54P58lOH
	 KWvrdNmumPMrdPW/djmC04V1+r3pxUYFFgIg3nJcMT85Vtks6XFGxNqD0HH00FYWPSbX7
	 TPvwKkbGZJSZgZQDSi7jyfuwihUKBCCYd3uyycovuRcHGwyt/fgOOBTGw56cOVrfCf3LR
	 h5mQzFRHV8BvaY/Gd8jHTx7BwaMC/k8wgL4mGPZWOV5FucjbouaAduf+C1nG96Hx0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5wljixm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEA3606A31A;
	Wed,  9 Dec 2026 23:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5wljixm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D4C1F0092B;
	Wed,  9 Dec 2026 23:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858927;
	bh=MuZn343Ofxtaf1cL5gFD+fAt9AZl7QVRu63AXv0Lkmk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S5wljixmG7sruGC7Ux/QRvXWw29NwwbcQifp1MHb45Ig52MJ2ayhwBhSbSpFdp6jW
	 1qIlAfxMF+rFrmKDmPJQecHQYaLSlxOkyIm39OxW2YColL4RT5dwc2KsjVN4vR+S/V
	 t/cLlNLqgjfJkLku7RkHdAB1Dud5T9zW6pqsW/tnK/a7W4PKpRWPEuTXLaVRdrapSI
	 YPlicF6YhpzCzkFovfbPpFH4nOCKrCFMz08eESV0uMkjXZxTo3F7gDInZfMYhXnhPj
	 2Fze5W5Iq/FX/WPPBnfBhxGaZ12QKTKHrUiz44paYjgdqBxsBDa0i3PykJAkzavtkU
	 hppSZS4sX2grA==
Date: Wed, 9 Dec 2026 23:28:32 +0000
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
Subject: Re: [PATCH v8 01/22] ACPI: APEI: GHES: wait for RCU readers before
 unmapping
Message-ID: <20261209232832.2b13afe6@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-1-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-1-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:06 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_has_active_errors() walks the SEA and NMI source lists under RCU
> and reads the mapped error status register for each source. The
> corresponding removal paths delete the source from the list, but unmap
> the register before waiting for existing RCU readers.
> 
> A reader that obtained the source before list_del_rcu() can therefore
> dereference the mapping after it has been released. Keep the mapping
> valid until synchronize_rcu() has drained those readers.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
> Fixes: f2edc1fb9c81 ("ACPI: APEI: GHES: Improve ghes_notify_nmi() status check")
> Fixes: b73cf7eaa6ee ("ACPI: APEI: GHES: Improve ghes_notify_sea() status check")
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Looks like a correct fix to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/acpi/apei/ghes.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 5d888c82efea..18dc77491277 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -1598,8 +1598,10 @@ static void ghes_sea_remove(struct ghes *ghes)
>  	mutex_lock(&ghes_list_mutex);
>  	list_del_rcu(&ghes->list);
>  	mutex_unlock(&ghes_list_mutex);
> -	ghes_unmap_error_status(ghes);
> +
> +	/* Wait for RCU readers before unmapping the error status. */
>  	synchronize_rcu();
> +	ghes_unmap_error_status(ghes);
>  }
>  #else /* CONFIG_ACPI_APEI_SEA */
>  static inline int ghes_sea_add(struct ghes *ghes) { return -EINVAL; }
> @@ -1660,13 +1662,12 @@ static void ghes_nmi_remove(struct ghes *ghes)
>  		unregister_nmi_handler(NMI_LOCAL, "ghes");
>  	mutex_unlock(&ghes_list_mutex);
>  
> -	ghes_unmap_error_status(ghes);
> -
>  	/*
>  	 * To synchronize with NMI handler, ghes can only be
>  	 * freed after NMI handler finishes.
>  	 */
>  	synchronize_rcu();
> +	ghes_unmap_error_status(ghes);
>  }
>  #else /* CONFIG_HAVE_ACPI_APEI_NMI */
>  static inline int ghes_nmi_add(struct ghes *ghes) { return -EINVAL; }
> 

