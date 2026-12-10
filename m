Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863307;
	b=Z7YgZF2F3qdXAbSukXbMvdC3cpUAH6HQU9Ulm5WL3upyB33Ruc7lZ/V5vobz8l0oyRvu
	 DltqUB0TkncRPvXzmFR+j0pkfuWNzCpPeDN9r/7iQETad8njjnUs2KaxJbas0EuL5zQe+
	 +GBHiZTJ4soi9sFZ/JEh4YErzazwKrlqGOwOYHJHzgpVuNVwrKdZMRsFhe5TM39/TO2DW
	 5TOBHjCq7mzxqE6PCBW/fWS+ak0enGdXviq+c1C9My1Hjv/EkJ4GiKffpIcdV9ddLdxxk
	 gd0EMDZWe7xtS4XxISAPla13VqReJ3VM+phH6QCdBeiLCblAYWjQHRvi6PFiSWOgVOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Kx2fT1Tb0oFPSmCFcIhc3gD+bi95FSb4Hi7xVMbBms=;
	b=ANT6Nap/qcldJP2k/KC7cGHfkbaEkWwo41A3N0BqCFiz1gtqJTjSMRjUGw3vKWQhadpP
	 e6ZOnKF+2FKVzcoxHZe2uEKcbOt0uyclxC4NEf+VPoS3DyxvU7GAOhP/xEv2TurRfgX2a
	 wjIoKz4etds5tBYSGcmEOoPH95x8EIND/hwPFGAe0zD4d0buuF2lCSD8pmhSJGKLwN2Dn
	 fv3ILRqZf0d2rKUBCDz0WwmXkeXhyRfMTzU85uNFHK2rYYnR3bf3dsoWqIGAdL2OW1xB9
	 3LDPoTFiWoQWM3VO9t1Z3D2bE68YhkJ4FCJXNaNRqnj6fITUMhdKGHMG+SlUWG48hfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoNYVEBe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8251C606A31A;
	Thu, 10 Dec 2026 00:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoNYVEBe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE6A1F0092B;
	Thu, 10 Dec 2026 00:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863307;
	bh=9Kx2fT1Tb0oFPSmCFcIhc3gD+bi95FSb4Hi7xVMbBms=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KoNYVEBeApMsKlK61p8p0vIu7F+LEjkLq3DHlYy0fHeGK0iAQDKyoT+NENJApDtrK
	 /WP20AvZneUFR1gC2sW1BEDogq8JG4cZBrldkkCnw9dCO4umry2ibDrFGQyZ32wwko
	 16Gle/ygrJ/3X9nFWYBN8T4PhTi/zJvHcGzOvMUEvEuP7EG0HbyhdCrwOGtoY6IfJx
	 DP8o70Wx5NieplBVzEFnZo1/lCMVL55M1x5ZpbFdYHoxr4D3dg4oYS2lJhw6kIFzMz
	 6+9NwuP94dKQ1LDBvj9YCElHv3FjnzIU0A9i1Jncp/mBC/zJdDIBlXYqSPO9/aZ1az
	 HtaYNKRkRoCNA==
Date: Thu, 10 Dec 2026 00:41:39 +0000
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
Subject: Re: [PATCH v8 05/22] ACPI: APEI: GHES: apply read-acknowledge masks
 directly
Message-ID: <20261210004139.48a9fa7f@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-5-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-5-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:10 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> apei_read() and apei_write() operate on the value described by the Generic
> Address Structure and already account for its bit offset.

I agreed with the sashiko review, those calls don't account for bit offset.
They paper over a few corner cases using a check on it being 0 (along with
a load of other symptoms of broken firmware) but nothing beyond that.

I suspect that we only don't have a problem here as all firmware is
setting bit_offset == 0 but if they weren't then fixing this is likely
to cause regressions.

I'm not sure what we should do here...

Rafael / others:  Any thoughts on how this should be working?

Jonathan



> Shifting the
> GHESv2 Read Ack Preserve and Write masks by that offset a second time can
> modify the wrong bits and fail to acknowledge an error source.
> 
> Apply the firmware-provided masks directly to the value returned by
> apei_read().
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  drivers/acpi/apei/ghes.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index dd3a698990e2..6344bfc15a50 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -260,8 +260,8 @@ static void ghes_ack_error(struct acpi_hest_generic_v2 *gv2)
>  	if (rc)
>  		return;
>  
> -	val &= gv2->read_ack_preserve << gv2->read_ack_register.bit_offset;
> -	val |= gv2->read_ack_write    << gv2->read_ack_register.bit_offset;
> +	val &= gv2->read_ack_preserve;
> +	val |= gv2->read_ack_write;
>  
>  	apei_write(val, &gv2->read_ack_register);
>  }
> 

