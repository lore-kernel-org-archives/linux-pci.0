Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313266;
	b=UncFi3AOZ0xmMWA4mNGAHcKCaMrvJkEqgMEB6j6eYNf9g7BdtxQw4KAh8iA2+9EcaISf
	 EgmAPIrGEbOpAB/pj0I1pYLdpev1WZwxOxXxzbXfiMYh6VZb90Y9kYBtQlOKHTn3CIaFE
	 YEDdSTqVWe7MW40EB8srFl1VARQrtKbSAi6D2782EPT6wV8ibtjdE3U162BFM3dkYoBV5
	 kJM3YnbwX9RsHFIAM8twNkKVxlsRKSVwL1wmsANAlVfln2DNuitm27KNIn6UtST659EmG
	 aIZN2BZeFKGnejmF8gN5iZHHLf6sdUCF5Y6qsuISUNOiNzI32xZZMtqbj43GU9y39MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
	b=pgyFB5psfxU2k7HNvW0qbZxeO7QhuXqdZEw5Zddl09Iv5xteDC2uTtUI6/CcyuOZamXD
	 geT0X3PznlszQVk/hlUnp5vrmL+K7Y0HnYsiDOMhVxHWiKFDFp+7m4y8wxCdc31wrHhtB
	 JqDBSGKpITdXvYy5+ogYMRzGUg3jzIciKW3UUl+r6dSKz3uDCdvFGHp+cNVRkC6oyLzUc
	 4w1dLMe02bAacf73gkwg/PQ3zh648J0nvLNbtNTyD8nXpr4fI9FjdKNcxyQ3xv7UJmvAG
	 fR4+D1IzPmLs60h2DpK+K3MroWgz48Un/TRsokYZ358kOfGDpPSvqPIbXaeztAyPO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AGM6g5DZ;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11EC606A32F
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B11EC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AGM6g5DZ
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6e560e00a86so8658702eaf.1
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 07:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796313265; x=1796918065; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=AGM6g5DZUxVyXwFAz1YF25HBq+tnwXzyeg2w869ZMeGfDye+jvCnu5h43+iOy9H0z/
         nRLfNHUB5VcVIbULijiHrscGBG1EuiM0CRl/fv+JqE2bQCuTr1DpXd932+MavHJXMDZh
         Zs6ejR94ElEGVUtFEF79MwQGJ5KzP3HnIKp39IgniHLlwf2A7kNy6bF6OMXEXM9i5nIU
         cvdmSLuKIu5AW5ttXTRL0Ik0nvOhrxKXfsrxZvStcQ3wSjhaYzPT7wmvn28owGUjoY3o
         kdSPWygyeqAYFkgtDKC0XjSe3Y6bcuy0wT/dEzG9Dck5D+r9B99eGVzrvHUt9ys3dATF
         wbEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313265; x=1796918065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=l8rENdNZGKRUURujqHYhQTpwJvu0FjX47rh0E9dHikFtL4xsEfKAfmZCKsZnIdUb9y
         F1s96UACWkvQyN4uKZp69Sz8+F8fNGbNJ6+gXGJ+hPDe+yH+G0a/F9QKmZepbFqdqryl
         fvJd17f/Xq1fQ38Jr4v4eA/mSWKS9vPzflj/hq00dyl2BUdTCMe04tLj7hsSn4OCWrQC
         /64pwLRpX9wm/EyvVGKod0yxebd6w1KoLI53U041r6l4yqjD9LFoct0qVurFPKRnC+HB
         ioR1kCBd6PqOeG67bPuJjlowRuR64j7S6MH3QJ72RjxD4x0RSpJSAy/ZeabWZtdHixSf
         K13w==
X-Forwarded-Encrypted: i=1; AL+hErG1ahWMXcut2PbnhQm5VLT1LKicagefTmsBVhPkkTg5vstEZZKN2pBE28VD4Dmg0N9bF3vLeKBsXqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lrq8boQ5PVo6dxSejgxaP7adB5oZxiZTQH7+wjTc+w827IE5Q
	UseeQqUgH0yZG4tRdUc8E3fgIIhgdCQpMXs7OTYJe+JrYVD/WH3MYs7nhF0hD93ahIc=
X-Gm-Gg: AZFdTZc6jkvCI9yU76ANJij3LJbzJw1M0CQ+4zuJdFuGZ0nhMhq4BVz17RmdK6YWhH1
	6aHix8c4IFEzhoPhKHYsIXWlqpgiD6nMCM/cxM1wZI1uAJVzDH843lNXevVY50eud53UiNiDh/b
	q/GKUIrmsr2QZPZfadceeIxw7PAMnOzch81atfb8BN1IGRldmWKftSN+GDWda6URyHWhKx0RsLc
	NrB7l+DtAnvuXQ8jiZlUew5BuaOzf1xVkuI4jhOMeHCdhWHgXc6ZfiQ7b0bVCCmil/DDvvI6XUz
	Pp+OIbQM/NA0TsbRIkWM1OFWUhheejdY/0qxse5h2TnUwoe+kbU/x0ezb+CldU4gm6tlRb+6V+I
	bi8M3rAJCt5BqFmnbDDEENQQ7kGoLa79BrL/PNtBp2fznRf+bZdDY5O4ve2amu2T+tS9NEZsZEG
	PvFL3MJhi0qxMG6NZH1Zg0ckQnwjkgBJkR6go9APC9FpACSpszKPfAmlTODucybJCi/nGliU1CP
	twdyywADGCFyqctU5MfxXrOhlHNI8B9qFNSr6zapSvuVbSWF44gIrIjwwgNZFUsEucRr6AHCRF6
	LO8=
X-Received: by 2002:a05:6820:f02b:b0:71b:8238:4e2a with SMTP id 006d021491bc7-71b82385497mr25678773eaf.6.1796313264674;
        Thu, 03 Dec 2026 07:54:24 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806fc45sm30723607eaf.8.2026.12.03.07.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:54:23 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ98Y-00000006nM8-2ptm;
	Thu, 03 Dec 2026 11:54:22 -0400
Date: Thu, 3 Dec 2026 11:54:22 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261203155422.GE1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Thu, Dec 03, 2026 at 06:42:51AM +0000, Tian, Kevin wrote:

> this patch and next intend to put that constraint only on the legacy usage,
> probably based on the observation that there is only one tsm in a platform
> so one tsm viommu can support all kinds of devices behind different physical
> IOMMUs.

That won't be true for ARM or AMD. Any viommu that has a direct
bypass command queue to the guest must have viommu 1:1 with piommu.

For these tsm cases the viommu driver should be selecting if it is
compatible

And maybe that is the proper generalization, make all the drivers work
that way and the physical drivers simple always require 1:1

> We have two options here. One is to inherit the current uapi definition
> for tsm then abandon this patch. otherwise to not break the existing uapi
> we'd better introduce a new viommu_alloc flag to explicitly mark the
> viommu as CC type which then can be defined with a different semantics
> from legacy.

Not sure I see the uAPI issue? The VMM basically needs to know the
rules for the viommu it selected when it selects it. If it is a 1:1
with physical or not is baked into the selection, I Think, or should
be returned by one of the driver's GET_INFOs ?

Jason
