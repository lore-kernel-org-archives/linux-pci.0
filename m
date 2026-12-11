Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030188;
	b=Ua9dbAnfCVZAC748snpHwA3PUeV7CQsPGlCPKa8okORRNmCfYe9QTvjJgeZAKCPD4xut
	 bBwyCFG2XlzSLkYy6LOTTjkIzBerO5wYUpzEhNoQm2wGgKivNa49wAfYemlLlKpjRGJRt
	 SnO8xuBTaCEklElRxYfz6PrGo9SPCRbCxbgEJn34ov2X+jV0hSDAI4YEF4bBbP2+rKoIF
	 en+xa5OG42D4CHBYiA6g/KTLaCoM8HMvctGUhL4uVJ19FNuRi4IQ3u7dB3U6c9vl2JzxD
	 EmopLiBIIjMWs8SNOeREl5cvgReyq+h0J0tmHBU2h08snOIgGsTtkFHsYyBUvzg81cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WqddftXuC+k+DXX2hRX8jVgWGrlczwcUsgdc4gliawk=;
	b=ucoMwXL/ZwZydqaCSwp2stp5EI8jPyxqgY81IgAOcYC2Ph0snF3HiNPcLpp+FVJdQpjf
	 LjIci5+d1lFTEkuz0GU86D51Xm7RcEIhq9O340HsjvpDlCtOtef4shMhvzFqMuJoDNKcP
	 s7XexzK4y1P1YDS6LIT/oVDxH3HfunfIv8Ay1xuK20il2uOqIRy7KZquvAlTfel9VHdYs
	 WIr95N1wOV7NrEhj5sPOTe/QoXXSCoA5/9w49H6Bl6TeY92P2GZa0V5TCP6mr53MhjvPk
	 T6iidRDZDqDP4ggvcoYuYCHB6tki0P8YOGyKf1l6Ttb5DGNywVAPatvgF9W95HZobBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzQxxjz1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A89606A31A;
	Fri, 11 Dec 2026 23:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzQxxjz1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B531F01562;
	Fri, 11 Dec 2026 23:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030188;
	bh=WqddftXuC+k+DXX2hRX8jVgWGrlczwcUsgdc4gliawk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hzQxxjz1qmEqsj1l2VHRHgplIhnS7YXZOfmtIU8Ihh1TmTsV/qJ1TGWjGvJredOV9
	 yPz3xGGBAKHgMG+Lq2wxAmFp3pos+YFKuICYC3U5YRBv+r6q1OBnWJv9xFzYYICqHm
	 feL6AUR1txrN+rpZVstpqMVuwIN3UMKHNg/4hxD6Q9c30WSr8Qtxf/FDIcu8eswOOQ
	 0xxLBHDgpDkZLVdcTIpVRAwwexNP4Pxew5lpS4D7n3VALkNuQc0+tiiwx5b5HZBqGK
	 Xw9+yCHXy35rcUsu95766ZOq3YQ3wlFrMOOC9PavAUCl+O1bsNTyPMZ3Wnuu3Edx8y
	 iFRr8DP3RLbWg==
Date: Fri, 11 Dec 2026 23:02:54 +0000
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
 sourabhjain@linux.ibm.com
Subject: Re: [PATCH v8 20/22] ACPI: APEI: share GHES CPER helpers
Message-ID: <20261211230254.0e266d84@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-20-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-20-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:25 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> Move the remaining GHES CPER status-processing and error-status pool
> helpers from ghes.c into ghes_cper.c. Replace the local processing entry
> point with a wrapper that supplies the device, source descriptor, and
> notification context to the shared implementation.
> 
> Export the pool and notifier interfaces needed by other firmware-first
> providers. Provide the architecture memory-error fallback required when the
> helper is built without ACPI APEI.
> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Other than the possible issues Sashiko has higlighted this look fine to me, if
large.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
