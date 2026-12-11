Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029631;
	b=xaSohlvOoElH1La0UT57C+EHzJ0Yg102cz0d6R812kt1Fu/B2iFcP/o5COM1cvZqgZm4
	 RRJtFqPJ7joEGO8dsQs4F7XFQEB+ZR14z+uZbWA77In9A6ib1z5b6KcaIPxhtcF6FOHQe
	 PgQp62+ssnYq87n1KE0XLBJaaVcC64h0HkHJ1HCbakMkkdmf4LYhq6w5CD+fuOU6/z8EM
	 FgIYFSIskEFXLFjcUwPWkHucvsOCFhO3zkHu+EZ9BWXh9dC/9v87mDj00NQRngsXmaHOq
	 3szopkiuxwnGm6RMydBspfpTmVUsB14cXlKhCFceRmQzRdoVbwnv/PYIWF4ai8rw1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029631;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kYVkSz99KxDnHi+UguFYh6lKIRKwOlcYc3ULK4TwzpE=;
	b=DZ5tOMS1UZNH6NQ5JNEpqmNMAervicPb9KyWZta1AUwzom5LT1ug140yAJd7DWmqy5tX
	 gVoewo8wtqcstmkp7CIUZyEywt95OEeM3a2qNlWTHEDN1Z++gexTSkUewJ0JYy7NmxpwH
	 wOhdIVTO5qA1ik+YJibnQni79YMPQ//w93Uhj6HYioVvm2he0/1MZz/pE4pfUpnPT5RJ5
	 NsW9eP09/nZweWdi3SS8QIMRUNI6jUlpRYRS6kkidw0tsWokJBHYfEMW5XjCKkFEQZaKp
	 QLZ8uvl8hE/Z95r7osqBWtrR21dkNk7dbe7kkydV59vW19NV/OIC0I9m09Eq7nDgWfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIwz5dGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1EA606A325;
	Fri, 11 Dec 2026 22:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIwz5dGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995E01F01562;
	Fri, 11 Dec 2026 22:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029631;
	bh=kYVkSz99KxDnHi+UguFYh6lKIRKwOlcYc3ULK4TwzpE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YIwz5dGWJ9ivQQh0XzZwtGOIzyjgrwJ636nXFukp1BoGIP0ghotpYlfZztlaqJYWE
	 2pqPeaEXdqN3GsD9z5p+wQWWwxRR6rtKPyIp/pVSviRr43Ctc23IKoiELPyCORxFOH
	 9kIVfPuQC5ZgeiTBiBe82faFjQ1j9lzwmdwxxpsqw3Jt/h+wGBTa8azNloN0KUbNU2
	 LFaWv31CPOlLrjc5Eqe1MEwGnC55PFgozpOVOsfw9gEyR3zGCw4ZtuoJ7eO3rdksig
	 T9Wxtp2al6+bPTVfIBEz/ho47U96cWhV9nJiDoAxAOYw63cH7bZawzwv69AIX8W3Mp
	 Sx3sdnIS0EqtQ==
Date: Fri, 11 Dec 2026 22:53:35 +0000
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
Subject: Re: [PATCH v8 12/22] efi/cper: validate the remaining length before
 reading a section
Message-ID: <20261211225335.75c0a259@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-12-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-12-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:17 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> cper_estatus_check() enters the section loop whenever any data remains.
> When a malformed status block leaves fewer than sizeof(*gdata) trailing
> bytes, acpi_hest_get_size() reads gdata->revision beyond the valid buffer
> before the existing record-size check can reject it.
> 
> Require a complete generic data header before dereferencing the section.
> 
> Fixes: c4335fdd3822 ("ACPI: APEI: fix the wrong iteration of generic error status block")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708143557.91D601F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Might be nice to get a few of these fixes / hardening changes upstream
even if the rest isn't quite ready yet (or hasn't had enough review).

Jonathan

> ---
>  drivers/firmware/efi/cper.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
> index 13b3e72c3b62..118953d41cc2 100644
> --- a/drivers/firmware/efi/cper.c
> +++ b/drivers/firmware/efi/cper.c
> @@ -793,6 +793,9 @@ int cper_estatus_check(const struct acpi_hest_generic_status *estatus)
>  	apei_estatus_for_each_section(estatus, gdata) {
>  		int record_size;
>  
> +		if (data_len < sizeof(*gdata))
> +			return -EINVAL;
> +
>  		/*
>  		 * The <acpi/ghes.h> helpers sum these as a signed int, so a
>  		 * huge error_data_length wraps small rather than large and the
> 

