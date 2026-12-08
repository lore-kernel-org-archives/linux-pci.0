Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761404;
	b=hwVjKiYIYsjn92LPIdsrWBeurqWyc8LuyimK2JXbWiCiEdzGG1daYKz3NOoHEVi/dsZF
	 l3ag43DIluEy+UNiEh/CTcTEu17i9qsH1Efp7r020MSIgKxaA09d/3IGqiN1ob+yf/bzr
	 pYgBD4mucxUe0x+Bv0hVjSj+kkOw5cnOh8U/9hReu3H68DPid6bkhly79hcUBMvGVVqhr
	 9Cqz5zbwBzyHW2EMvFWa1k7LFLF9KxM8/KQ12lkrbpHyxB50I6wwTBmdzbg0PIyNBeNaS
	 zKHzy3KNOSVkcWyx8eIUJw9HjMlI0aX5/YAB89lLtL7ZvYv7Y/fEyhNMWQsCaTwWWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jsbb4VGkHTr7oFaIMrXY/loaA/9Yk5wt1hNeDZuF3XE=;
	b=BqSgNYbMIm9xgXCRlOYHDgGtH69VAqQaVhtWP9TNpRWysYyigkshnihINHQqsayDU7x0
	 /ncK3WWo+PXGfVzaq2elMwTIgbQvGw2QfHHts8hElrP5XsYZi2JTysYUR1LFtO9PA52Uf
	 fqLyxJy9EmKNSjW0WQJvpGs0+/gEIjl7l7f5U48/2aH4Vn3aK4H2s8hgsfnNMifisevQA
	 HL7mkxWWor30jftGGzFL3OnUN05UjAZJBjjTWPlRlRzCWjN6LyeOsuF0jtTr6N/q15MoM
	 pAYo64r8X20Feo1wRhwL8C7RfBU2LjoTk7AZ78M49cQtMzFz66+F0/xWkTvIWryimJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3RA4PGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3F9606A31D;
	Tue,  8 Dec 2026 20:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3RA4PGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407211F00936;
	Tue,  8 Dec 2026 20:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761404;
	bh=jsbb4VGkHTr7oFaIMrXY/loaA/9Yk5wt1hNeDZuF3XE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h3RA4PGqs0GyuzGkMoMGpgPotmOpXpQGKrLlRaft7+uPy+hSJmpPaBjov43ZK7g9U
	 Nkj+o6zVFxubV1pUU5sXhRmcMgqgnwHI6oqtTtXmtddcugjY/Zvoo7UHycMAAcsooN
	 H90CYtlerEjF+/dgKzPsPcWpaOhB8hbGZsk6E/M3VphCw3SDkPJss4NUnpK1lGrHZr
	 l0MVB+NOzk/uNUiveKQadWZdD6JTctTNbrRlF2XWsjlaqBazUEaTDXelNxyrPVAT60
	 lk4erM33tyKHxi8hZkNtPISQBuUx1CEf+ASUnA5ds9RHtLMwsg4keO1XrDNPgOX8wW
	 rdc3wd+hOmT+Q==
Date: Tue, 8 Dec 2026 20:23:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>, Davidlohr Bueso
 <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>, Vishal Verma
 <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Li Ming
 <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>, Alex
 Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com, Sai Yashwanth Reddy Kancherla
 <skancherla@nvidia.com>, Vishal Aslot <vaslot@nvidia.com>, Manish Honap
 <mhonap@nvidia.com>, Jiandi An <jan@nvidia.com>, Richard Cheng
 <icheng@nvidia.com>, linux-tegra@vger.kernel.org, Alejandro Lucero Palau
 <alejandro.lucero-palau@amd.com>, Jonathan Cameron
 <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v18 02/19] cxl: Share CXL port upstream PCI device
 lookup
Message-ID: <20261208202317.5cf6a4a2@jic23-hlaptop>
In-Reply-To: <20261205041453.3946529-3-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
	<20261205041453.3946529-3-smadhavan@nvidia.com>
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

On Sat,  5 Dec 2026 04:14:36 +0000
Srirangan Madhavan <smadhavan@nvidia.com> wrote:

> read_cdat_data() resolves a CXL port's upstream device to its backing PCI
> device. HDM cache updates need the same mapping.
> 
> Factor the lookup into cxl_port_get_uport_pci_dev() and return a referenced
> PCI device to make caller ownership explicit.
> 
> Use automatic reference cleanup in read_cdat_data(), as suggested by
> Li Ming, so early returns release the PCI device reference.
> 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Reviewed-by: Richard Cheng <icheng@nvidia.com>
> Reviewed-by: Li Ming <ming.li@zohomail.com>

A small thing below.

> diff --git a/drivers/cxl/core/pci.c b/drivers/cxl/core/pci.c
> index 125abb36df7f..1dd16d0f17f6 100644
> --- a/drivers/cxl/core/pci.c
> +++ b/drivers/cxl/core/pci.c

>  
> @@ -606,30 +614,15 @@ void read_cdat_data(struct cxl_port *port)
>  	 * bytes for the DOE header. Table data starts afterwards.
>  	 */
>  	buf = devm_kzalloc(dev, sizeof(*buf) + length, GFP_KERNEL);
> -	if (!buf)
> -		goto err;
> -
> -	table_length = length;
> -
> -	rc = cxl_cdat_read_table(dev, doe_mb, buf, &length);
> -	if (rc)
> -		goto err;
> -
> -	if (table_length != length)
> -		dev_warn(dev, "Malformed CDAT table length (%zu:%zu), discarding trailing data\n",
> -			table_length, length);
> -
> -	if (cdat_checksum(buf->data, length))
> -		goto err;
> +	if (!buf || cxl_cdat_read_validate(dev, doe_mb, buf, &length)) {

If !but should neither free it nor print an error message.
Obviously original code did both but let us tidy that up whilst here.
The reason we don't print messages on allocation failures is they only
happen in extreme circumstances and if they do the allocation code is
very noisy about why!


	if (!buf)
		return;

	if (cxl_cdat_read_validate()...

> +		/* Don't leave table data allocated on error */
> +		devm_kfree(dev, buf);
> +		dev_err(dev, "Failed to read/validate CDAT.\n");
> +		return;
> +	}
>  
>  	port->cdat.table = buf->data;
>  	port->cdat.length = length;
> -
> -	return;
> -err:
> -	/* Don't leave table data allocated on error */
> -	devm_kfree(dev, buf);
> -	dev_err(dev, "Failed to read/validate CDAT.\n");
>  }
>  EXPORT_SYMBOL_NS_GPL(read_cdat_data, "CXL");

