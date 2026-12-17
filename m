Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530852;
	b=3WhZJy0wT/GTBA/LGDH2+ynTNL8AvmTAs0bU/kjD1CWB2LmqROimjUx5o7PTQnY3JDRs
	 IvHNNwDARC+fgeKO6cy3bykiJDdIHdip8wjQTJBHbzRQAH4ZbQJpQOO9jVTJ+AobsWMdG
	 iUcvYuxbBFr9DoJDEgsSfraHwc4KzhRSMH0o2edaH9b6OmfB2MY+dEuj4t/C0nGBoOic3
	 nk+E+tJu3dNS6x1yh5/XkBWHOOeCHcN9tpal1DXPlX1SlQFdZqawNyBJ3jm4iaqDC+PT2
	 COlA6wnze1/dYZB4T2Ynr0BEjcKjXHTAzeZdT3osid1n3KqOE8Ib9RVCJqjzhCMCFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530852;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=koRbFGkB1zjE0Vh3BvK4xjrsnK4jsMH265DthS2xuy0=;
	b=oYIdk7sF1cAA+jaFF7s+TDDyu6gfjmky4agLCz9XiGZ7xHN8chrNtrMxJR1a0EjGtACO
	 DAAB2a9GxO95rMxhNF+VOKMtYROvELOv9kaqVR9gSInazMWWhqxMzfI+w0Xm2OGRrDMkM
	 jsBj0R769Pr7qMBE8MnWJhdT2W9052Mpj6R/1u6fDNp3M9iQiNLL6Gsq7rRRTBbApf+CY
	 AoRWFIhVzftmiFruD0T57t7/T1MRXqygQoOQ7wZrR+ZXOl3vOEgNIgBpklh1x5fCSdBlB
	 F4Y8KspOfwONVkXqeYK60VSxMHHpYkBbp32noKss2v+6CT5pShiHQCW7LURy7KZA2iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0OrI4JW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44046606A31D;
	Thu, 17 Dec 2026 18:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0OrI4JW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABDE91F000D9;
	Thu, 17 Dec 2026 18:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530851;
	bh=koRbFGkB1zjE0Vh3BvK4xjrsnK4jsMH265DthS2xuy0=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=g0OrI4JWTb8P7ECMHhwPiIXf873IUrPxicf4BRQQHLJa43DawhGTe+kfQJPdhvBKo
	 9wAwqoJF8lyW0jQ38GSW1s9mxlXW+OIzfximR5raPdXPMpFaoAmkUcpoec0ABswza2
	 5CzwyGFAbhSxWjkHJzgMph2EEAj3l6MstlhGgO4L8npqbEvGG9sEEMd9XEXpMACdfJ
	 +E+VvH2M9CdNoCsO2f5G0FFy/Yz21rq23tjFk/WXLQAwlCkaGBWf//DXyHj2ja7cRR
	 AeWfyAlGLK4e8V8RhGDER1o/ICso9IB4SLgL/F+sfgYmRIAMEBr6jSWSBv6Gx4jkhk
	 pxHpVAfqxWMgg==
Date: Thu, 17 Dec 2026 12:07:30 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: linux-pci@vger.kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Leon Romanovsky <leonro@nvidia.com>,
	Hans Zhang <18255117159@163.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH v1 0/3] PCI: Replace whitelist/blacklist
Message-ID: <20261217180730.GA2761905@bhelgaas>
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
In-Reply-To: <20261210232256.2020426-1-bhelgaas@google.com>

On Thu, Dec 10, 2026 at 05:22:53PM -0600, Bjorn Helgaas wrote:
> Rename whitelist -> allowlist, blacklist -> denylist.
> 
> Bjorn Helgaas (3):
>   PCI/P2PDMA: Rename whitelist -> allowlist, blacklist -> denylist
>   PCI: Rename whitelist -> allowlist, blacklist -> denylist
>   PCI/ASPM: Rename pcie_aspm_sanity_check() to pcie_allow_aspm()
> 
>  drivers/pci/controller/vmd.c |  2 +-
>  drivers/pci/p2pdma.c         | 50 ++++++++++++++++++------------------
>  drivers/pci/pci-pf-stub.c    | 10 ++++----
>  drivers/pci/pci.c            |  4 +--
>  drivers/pci/pcie/aspm.c      | 22 ++++++++--------
>  drivers/pci/vpd.c            | 30 +++++++++++-----------
>  6 files changed, 59 insertions(+), 59 deletions(-)

I squashed the first two and applied on pci/p2pdma to avoid conflicts,
and applied the last on pci/aspm, all for v7.5.
