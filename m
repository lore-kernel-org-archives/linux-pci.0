Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570747;
	b=jySiFiMoFSBh9Yvy+q4cU5PYY6sf5ys5kaqpbyUtmf2MffGsEbFi+OT5WTY77mVjCmBk
	 H4MEpzI83f2alITVNyHuqLgQEmCzytUch7BqW0kdilhoui5v5QkjYqeRwzwi7fJAfJOCA
	 v0mxHC2oQ1xNHGgEPRZxIJ0F/AypDyxZKaI59ybsLJ2pD1rGQs+QWS5TFoUNaizo5iUW6
	 7e7+wgbzi4fB1eMIJIBcf+1GUzRuLa2nEAr0E5TTsj7C1hE1Z3+5VuwAZFG8LP5N2ZGNq
	 dmYndYwS6qA+tGWybggVSIChGyGFfSiEidbpeCaUiTyCW7SJ3ZtrZGX3DRKW+CVNpdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570747;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/eaalX5WUtzGDV8jbonGdnWLgASR2Smw3LoppPbSP3Y=;
	b=BAN2vAXXRR4nPzc0LwFBwUfYbokd6NPs8P+P4bXuSleSLCOKjrRApCdnUOidV0R38IkA
	 GSJktymv0xdG2eXmpEDO8+bpqk6d48JYVK44RLb0m5MR3wP+bPD7LhZtekfZ7StH2SQD/
	 g2aRXJ9uTib6kRTZrNPDO7jYpkKmQpE6ANVdA/Wh/2umR+wTZoWqT+YoKjlex4iNJgLMA
	 i/MPYbV49CIR+uYYnVNIQu6f4LBBDHAvHT5tzNeuPQHic1hHXoWjWkLYevIizeKCxcqC3
	 mzys43XQC335vVTnGsEuuRz/uz6cPkoZxQup0IvQRbaEfbnv9Dkj8u7wqky+XBmrq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZEsBhF7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5D1606A31F;
	Tue, 29 Dec 2026 18:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZEsBhF7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3D71F000D9;
	Tue, 29 Dec 2026 18:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570747;
	bh=/eaalX5WUtzGDV8jbonGdnWLgASR2Smw3LoppPbSP3Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KZEsBhF7/Dcn02GqjbP35jjIbUs0Hbe7Vg+YD8ofGquHHVotAbQW6LAbcg1ujdehl
	 BK4G+aCMjqiYrsRiz0pyTJ56MGYKLsoxFYpfecysEZtALo1p6OvsyEXyZqsuPOfKtS
	 q/Izk4j93iyjEHYJFuHyO68nYX4ryRit6eDUQWU8xlUFCNAYqZkrpBiTGGqH23XakM
	 9zHwb0filpi5hftPUm55tzDbuQ0NN1gzylzMX/yLReYdQym1w2rLCMMBisOJxSYxle
	 26FJKdeHVs8u/Y+sUACfdsu9XSHzJl58yH5OzFBfd311bT7wxIQqCjXxBdUY8otgtr
	 cbTUph2zwYhVQ==
Message-ID: <88309c53-d0c2-42dd-8a22-b4632e5ab009@kernel.org>
Date: Tue, 29 Dec 2026 12:59:04 -0600
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] ACPI: PM: Honour StorageD3Enable for devices below
 VMD
Content-Language: en-US
To: Szymon Durawa <szymon.durawa@linux.intel.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Len Brown <lenb@kernel.org>, Lukas Wunner <lukas@wunner.de>,
 Nirmal Patel <nirmal.patel@linux.intel.com>, linux-acpi@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 17:11, Szymon Durawa wrote:
> Storage devices below Intel VMD have no ACPI companion of their own, so
> acpi_storage_d3() ignores the StorageD3Enable property that firmware
> puts on the VMD controller, and the drives stay in D0 in s2idle.
> 
> Patch 2 reads the property from the companion of pci_real_dma_dev().
> Patch 1 adds a !CONFIG_PCI stub for it, so patch 2 needs no #ifdef.
> Patch 2 depends on patch 1, so it would be easiest to take both through
> the ACPI tree.
> 
> Szymon Durawa (2):
>    PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
>    ACPI: PM: Honour StorageD3Enable of the DMA device for devices below
>      VMD
> 
>   drivers/acpi/device_pm.c | 11 ++++++++++-
>   include/linux/pci.h      |  5 +++++
>   2 files changed, 15 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 7161004595a766697526af856704f9cebad77ff6

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
