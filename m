Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600486;
	b=zwCNCVNEmx6lbi/Htya7/2AMZSV8oJUezo8euEeR4js08ioEGiGha5KW2u3dpJtLGA8I
	 5bL3VdN67GVXVRgn1UMvvhiApq9EWT76wZ0ieFzSmPRi1fKYybxnlsEbgeWdw7nJncevu
	 nh5JIDLtm5kDv9IINMYV1lbMUHvJSa0AkarSOU+a8zRw7lOFRGzKl2GpvV/e9EUGmTIfV
	 6wtHXix31703M07rqkoW7S0zigu2ENpXfgcH7pxU+VP9hkYiy3ZyLZzl2a0VeNS3LPrGn
	 UgL0CBIJcGEbJMyykwir7CnoqrK9wVmIZzdNFUuzckchlH4P3XkKoCRgP5rYQgZzHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600486;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0Ku9ESS+3ZPwL9JTLtVr4ISYd1AQW6PrGeeLr4mJS+o=;
	b=LPWSJdsiyV4tXPNfZkSQ+YqPnWl5sPmlIM64cea9jWfSGD+v/9fZGJhJNKKAefKOwIZ8
	 /7FsvicaIx/OX28GS2g2jqrIVY/5/CzM1N4ZXxCTYlezHlU+s4kE803NdSqVDBdS8euJv
	 Laul1qaoKdjIro+k6K57TWBWCHVIZvUCW+oNYz/PSUSIQXF8d+3xuVtiwe4ShSjNDx0+y
	 H8ftlnN+JASDNc0GmiuEbzxWf+VYiVxLHor7Caec1FkewE54v/R8gFJO2Pymim1hyfss6
	 KLuwov0MeKpT4UC4hq3ykP9T58IbMlDTuCGTlDYMUiutXnayQDKsdjg6yfd6AEBo8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT+bV0Rs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1EC606A31F;
	Sun,  6 Dec 2026 23:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT+bV0Rs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1BB41F0092B;
	Sun,  6 Dec 2026 23:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600486;
	bh=0Ku9ESS+3ZPwL9JTLtVr4ISYd1AQW6PrGeeLr4mJS+o=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=OT+bV0RsZ9fz6w2y9PDRY/CHfvf3Z8iZWEVVeinGjsPrYMv3YDSG59Ld3pHtQXS9t
	 xk6+JTuOULLwoZSWUlxNSf4mIY6vqXNbaa+hh9Lk4NtJQQmqzSA2G4MvyCFifFqgaC
	 Io9xDfrDOUNLBCT4h0VG8dVv3zxTIRok47r8ncJSmPhLa1dx1HiwrZEJAKpqQudhK3
	 R9xqjo6+gMgT2ZZvpbwSbdZDfYYvwIXPQDVOhBYsOoynLlVyGJ0FaJs82XNoWyWvVG
	 e+JYTk3x24n5iAqGZa/sjk5gJ8EsGsaAyvNdL4R6B2LYZTI7nQgXN+pU0MrIkQ6r1P
	 FBSyv7ayc9M2Q==
Date: Sun, 6 Dec 2026 17:41:24 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
	Saket Dumbre <saket.dumbre@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, linux-edac@vger.kernel.org,
	linux-doc@vger.kernel.org, pawel.chmielewski@intel.com,
	rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com,
	Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com,
	maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261206234124.GA1292060@bhelgaas>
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
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>

On Thu, Dec 03, 2026 at 01:40:27PM +0000, Ahmed Tiba wrote:
> Add a firmware-first CPER provider that reuses the shared
> GHES helpers, wire it into the RAS Kconfig/Makefile and
> document it in the admin guide.
> 
> Update MAINTAINERS now that the driver exists.
> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  Documentation/admin-guide/RAS/main.rst |  15 ++
>  MAINTAINERS                            |   1 +
>  drivers/Makefile                       |   1 +
>  drivers/acpi/Kconfig                   |   5 +
>  drivers/acpi/acpi_extlog.c             |   7 +-
>  drivers/acpi/apei/Kconfig              |   1 +
>  drivers/acpi/apei/Makefile             |   1 -
>  drivers/acpi/apei/ghes.c               |   9 +-
>  drivers/acpi/apei/ghes_cper.c          |  46 +++--
>  drivers/pci/pcie/aer.c                 |   4 +-
>  drivers/ras/Kconfig                    |  13 ++
>  drivers/ras/Makefile                   |   1 +
>  drivers/ras/cper-esource.c             | 356 +++++++++++++++++++++++++++++++++
>  include/acpi/ghes_cper.h               |  23 ++-
>  include/cxl/event.h                    |   2 +-
>  15 files changed, 456 insertions(+), 29 deletions(-)
> 
> diff --git a/Documentation/admin-guide/RAS/main.rst b/Documentation/admin-guide/RAS/main.rst
> index c1040e5a5b35..b75c27f1e3c1 100644
> --- a/Documentation/admin-guide/RAS/main.rst
> +++ b/Documentation/admin-guide/RAS/main.rst
> @@ -205,6 +205,21 @@ Architecture (MCA)\ [#f3]_.
>  .. [#f3] For more details about the Machine Check Architecture (MCA),
>    please read Documentation/arch/x86/x86_64/machinecheck.rst at the Kernel tree.
>  
> +Firmware-first CPER providers
> +-----------------------------
> +
> +Some systems expose Common Platform Error Record (CPER) data through
> +platform firmware, with the error source described in DeviceTree.
> +Enable ``CONFIG_RAS_CPER_ESOURCE`` to support those providers. The
> +current in-tree binding is
> +``Documentation/devicetree/bindings/firmware/arm,ras-cper.yaml``.
> +
> +The DeviceTree node describes the firmware-owned status buffer and ack
> +buffer used to exchange CPER data with the OS. The driver reuses the
> +shared GHES CPER handling helpers, so parsing, logging, notifier
> +delivery, and memory failure handling follow the same paths as ACPI
> +GHES whether the error source is described by ACPI or DeviceTree.

I think "CPER" is defined by UEFI, and "GHES" is an ACPI thing; maybe
there should be some pointers so readers can learn about them?

"Firmware-first" is also an ACPI concept and I don't know how it
applies in a DeviceTree platform.  Maybe some sketch of how this works
would be useful?

> +++ b/drivers/acpi/acpi_extlog.c
> @@ -235,9 +235,10 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>  			struct cxl_cper_sec_prot_err *prot_err =
>  				acpi_hest_get_payload(gdata);
>  
> -			cxl_cper_post_prot_err(prot_err,
> -					       gdata->error_severity,
> -					       gdata->error_data_length);
> +			if (IS_ENABLED(CONFIG_ACPI_APEI_PCIEAER))
> +				cxl_cper_post_prot_err(prot_err,
> +						       gdata->error_severity,
> +						       gdata->error_data_length);

This change doesn't look obviously related to a DeviceTree CPER
provider.  Maybe this and similar changes could be separate
preliminary patches to make things easier to review?
