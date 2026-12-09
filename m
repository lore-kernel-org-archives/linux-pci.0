Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829899;
	b=FatEKyxi0wAwepqbMK/fpcVt51JA4HCbQBkgduN9QK9Jx9CrMk87It9pmzrXh15XZeME
	 x7nHh0xsaw46W12kgi1h8t4CfFT/0eFYBk1ouepahxUQ0V1ilgnw68snjS7A5qcs5FsoX
	 FSeMgtrp8Z1NwzA3rlFtqxorks5y1X0SaflBNeK5RKhDurgy2vuI6d8tU8/T8rFqRhh6/
	 TAJeKz2QIiLh4kc80LisJSPL2R4b03pVAGfLH5SdZDIfw+v8SkiTFk6ER7CTlfdZchzF1
	 ZLqdsxLWNj1Jjq8MMikKHZe4QqbzLTxYbrq1ZAQnDdsiEVPsF56M1uxTXTe4lUP6hVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
	b=WO+yIqyccJYrcTLoJw/MWLvztHuSShBexpsGsY9Ofm6xB9mR2K/VdwHs/VqdQliLSkTG
	 kTNrzeLMgNjn0tbb5gwb9kMHBP3zISy4IIZgMF2um20FRpIitMy2gMb4zdj/bQd+Zh7uI
	 cNBahaJUoK/2Jq+yogxeiinNQ7JOhu3ORr0d/2fGNFH0iZrVHNta0oUHTe7FQalBISllO
	 6OnYbS4G8hhTQ6R169st2gWwkI8lzKCg9vFJrHfA42WP+J8anfv8UYScdv9VbDLlRq2Nn
	 P7+VqH47OwLj8f+ZmpQDVf1j7v7VmSR43XrFpVcMZ1wv1HdKH2PRgnZxPf1QjBA/MIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d36FMA4C;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8C5606A6B6
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 15:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8C5606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d36FMA4C
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94961ed97bcso130454985a.1
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 07:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796829898; x=1797434698; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=d36FMA4CYx6vPiFHgtjYPXZgYtb8C2UMPvJnS2l1zI15A8JqHb1OJvRKaebEKP8mm/
         A2+psixNaetvxiHd0a5PIqNA64LZNH0cwjr2Avep3Q+M9XW+5oi6T+Rfw+ZaRJlh+CXK
         L/cmj6UwjvjdYcDl0oCJvuUqUtfxeIAXutCEX6VxVFgESPE1EbXKh7nRPVQJnSlV+ezR
         V9eljM7Q1pjQ3U4G3nW0W8GNkxj/FZbFk+E6b6UuwV76siApRjFZk6a9qhnpAhnnAFat
         fvbh+uxhte2ZwGlBK4layEzvFJjJ24UW5+JYnFYzGF5vjddJ7tjFdf2rAEm0BhXrlp31
         QHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829898; x=1797434698;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=cbIu26EOOxEU9Zez14lulnClsiJiGU+sgEE+fKxldr5TqAcy2LD2heDOCfl/XriMpn
         ox78wdst68YJzs8fUvh7IXIO3wSUk9ys6st6T382YzHuzeCGioC0kaVjf+1xEIKjUxEl
         aVJlUiUET/9W0Nc3pbbMsFQNYBCXAxKGT6gRaCl9nSFagiFP0H4aG0mP2Q5w10aelizE
         BNVIvf18UIHltslizqk+RL2wQlqr5adQnngbvsuNNeCPiLlCW8yemj/dPHRXZ14CMltg
         jvkq4pVjmlzQtz1R1NxOND5MBVaC3BP403kebkbtow/RfmbFR30Bu8eCipenMO45+E5a
         cE8A==
X-Forwarded-Encrypted: i=1; AL+hErFhYg/RYYRPshBLY9vQshdxS4qvlhRHS3elxVR56iDDCLSVt+4luTBbwQJc0m+aED2ndvyK/51tIIw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ul09HnoKbhcCnkyq7xxIlCj2guz4DYdJ43LplQKe4GE9vbOOB
	g5/Sq7yPaUrPI0WA8Kf7kD9A/RKf3iwZwsUOeQihciTO5sKJAzJnSZv/oIXxYr8UiAw=
X-Gm-Gg: AZFdTZe6afh9Zsdq3oLcXRTez7Z7Ka9hZbR7XdLTkDBLWtbo76egNsjNVM/jnPVu9Xc
	DacgN+xgqh3Ywf2ruEdG0qtcu8VvbikmnkBtWZN4xN54/qROT8TNoCvECMIof8bCDx/w9BszOXw
	oR3Ui68S0fzN9ugyFDUNFeIgjb8z4jLbiNqbHlVt1G1LXzU7695yhJVe4XQh9C/Vw9o5SdEFoDK
	zyzxoYfrqHbAQesOGE6oGMlZlE6WjJqju9aKQdArQOewZhd5BKl1vI9PEaFrpsl5QSF4P4bYJHM
	cDV7Nou4l24NuYmPfrQ5GVqSHTy9wzFrVayS3PP7mwkZcQTW3hzq0Q5klUTJpEX4vCACZx084D+
	0xjbuWS7yxbAUDTyl4h3Vx7xg59tlCDnvM/zeJ61QYjV5IjBC+tPzFx8ZWjoGEbxoBu33e9RRJ6
	blm441H+0i3tTrhKTXiogKiV/piqT1HVlJhi0ecuf8HIHJsYdqUB6717YXFXo4OXRTWvvNdELRU
	lYD2cPQNZ8Bb+U4FwVF+v1Fqr5cpaPfPNG0eT4d5E9ZGjVBtyzCzvunM77IUmoG0PoKFwyg0WZX
	5OsFGh4k2ta6RbmXO9MSNg0y7DOWI7Dv8HksS78J8mC8/Ez/y/gdLaBUqoyOYNNffxyjxYykN2X
	DZmXgVcuL
X-Received: by 2002:a05:620a:29cf:b0:94a:889:5a33 with SMTP id af79cd13be357-94ac2d3e5a0mr563016385a.30.1796829898111;
        Wed, 09 Dec 2026 07:24:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm200873285a.40.2026.12.09.07.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJXN-00000007B3C-02dA;
	Wed, 09 Dec 2026 11:24:57 -0400
Date: Wed, 9 Dec 2026 11:24:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jacob Pan <jacob.pan@linux.microsoft.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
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
Message-ID: <20261209152456.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
 <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
 <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 05:49:14AM +0000, Tian, Kevin wrote:
> > I think mshv/pkvm use case of viommu may present a subtle exception
> > here.
> > 
> > In case of attaching device to a VM with hypervisor owned S2, it is mshv
> > or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> > mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> > viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> > the iommu_dev is synthetic, does not represent a physical slice of the
> > hw iommu.
> > 
> > I think this restriction "device->iommu_dev == viommu->iommu_dev" still
> > works for mshv but just wanted to see if there are things I missed.
> 
> yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
> a valid iommu_dev pointer may be helpful in other cases, but no concrete
> example now...

There is HW where mshv cannot hide the per-iommu differences. Unless
you fully give up on guest command queue.

So you need *some* way to create viommu objects linked to specific HW
resources that encompass specific sets of struct devices.

And userspace has to discover this so it can create the right
groupings.

You are probably right that a fake iommu driver per grouping is the
right way forward for a future mshv.

TSM has the same general issue, but it should be able to use the
physical iommu as guidance for the grouping, and userspace already has
visibility into this.

Jason
