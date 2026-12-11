Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029402;
	b=s1Ontp4iDsKAPHOZB61/ZdSs4c+fxrFoXActGh4z5UPoIEAOFOPjpSEfH6n++NXYT5Zg
	 kPgTGC3gC7jwsn4kF62wBypuYILQJr3tx01l6vptS3Xbv7i0O8anR48dovg4CYokG004E
	 UYgA+3h6IAPr/SISuURQ6LimtBqdeHNaEQz7cGDHh5OvSZ1e84JFI22ZGI9Fu+reg32VW
	 Zm9xyhp0/Cxc5VN4ym59joc8YquB/wD6slaEOYCTPvb56fl0b8kWPEM+GSC9ErT/UDzZ+
	 hKpKfQjzm1FLqeYFgj50Snlcw1NrEwzoEBbOTd3d5VAEOW4PQpuPKgYTPOdKE9Hoj4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029402;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7/1+NJIjXdDs8LTdzc4F70z4SS+unZPRjAIS9DwBfWo=;
	b=VuzVTCncMHHX5WXW5q1FZSx4pBeou+Spzur/lj83FygkefzXs5Yp1bzQxApSsz0f8v5p
	 xX4pR03GBFyaGGLmDIQmHoDoHsfyLv69lIGxGzjrk+JjRHcbdRl91vnzop+/NfaRggkaL
	 ouflqTcQq75NvTFMh95GtRGONJZkggsU+yG4fH2Nq4nTsC3eXyTYaY4SL+dh3SbZ79uVC
	 R63Ykz0xSEmRjjEnEtTnqS+t0+Pz9xe8K/elxfTW1al3+OdBtjLQnuI0iKrodu5Qzh+eu
	 m5ZdmwkG06jjm7o1U5B4vLbE2cjtmwafUjtwLlbf0mX+mdiXEH33tacW9tbbYuWh8vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VqPPb8/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F811606A329;
	Fri, 11 Dec 2026 22:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqPPb8/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7A41F01568;
	Fri, 11 Dec 2026 22:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029402;
	bh=7/1+NJIjXdDs8LTdzc4F70z4SS+unZPRjAIS9DwBfWo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VqPPb8/+GJhvloQxwsY/UDV4JSZFrb37uO6KM+PH/hcHmHtvW+cBnFCU4k3Zar1Qx
	 kDd8rwFZ51IRO7mp/bTnkMlSA7EiVcyiNnMNKaPP1HVCh3APGu9EmWlknQg6YD3m/f
	 yYC2fnEC+9QpOkQxbLS6KBIKsxww6h3w/fQviK4SdZjQskjc8sceMitbJeJeO7w/3N
	 hRtdMAGrM4G70J2b+w7fYEDXwXXFrTQp/gmxpV2KEnr+SaKAIKXW6a52lEK48Z95e1
	 ZehJF3GM2IlVo95JJZMw1I8onvD+SHYUMk4jgsN7fRh3HNKCani97YEILibuwV3yZD
	 dJ2iqSGDb+Mog==
Date: Fri, 11 Dec 2026 22:49:48 +0000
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
Subject: Re: [PATCH v8 11/22] ACPI: APEI: GHES: reset FRU metadata for each
 CPER section
Message-ID: <20261211224948.46986fab@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-11-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-11-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:16 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_do_proc() initializes the FRU ID and text only once before walking
> all sections in an error status block. A section without FRU validation
> bits therefore inherits metadata from an earlier section and reports the
> wrong FRU through the non-standard event tracepoint.

Not ideal but anything using the tracepoint 'should' be checking the
validation bits.

None the less, nice to cleanup.  However, there are neater ways to do it.


> 
> Reset both values at the start of every section before applying the
> validation bits from the current section.
> 
> Fixes: 297b64c74385 ("ras: acpi / apei: generate trace event for unrecognized CPER section")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 94f539f5d676..84a8b7ee911f 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -998,6 +998,9 @@ static void ghes_do_proc(struct ghes *ghes,
>  	apei_estatus_for_each_section(estatus, gdata) {
>  		sec_type = (guid_t *)gdata->section_type;
>  		sec_sev = ghes_severity(gdata->error_severity);
> +		fru_id = &guid_null;
> +		fru_text = "";
Move the declarations in here so the scoping is obvious.

Ah. I see sashiko got this one.  Anyhow, seconded!


> +
>  		if (gdata->validation_bits & CPER_SEC_VALID_FRU_ID)
>  			fru_id = (guid_t *)gdata->fru_id;
>  
> 

