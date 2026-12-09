Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830096;
	b=aEoZcnuSjhdFmGytBFeHNNScQbRBn0p79Ymerd54ZP1ufKLErru7rSobXRxhXWrvS7Cp
	 0MT3x4YK/GLKsqsDr6OgVpEAlnycamA1EMML1qekg3h8AporxvXCtyD/PTAo2Y/9c6lwS
	 9iOiHA0Wo1fHvirV+ctvJylt9XX0PO6p84gagVWlASbXPzAQk7Ppkj4K802wFe2/Zxtdx
	 AHsBlcoRkgkikH10d0Yiz3/5sqe+J9YwdDHTC+cxH23PQEvNJo8c4erlt823uAfgaUvGm
	 nbAiAFoYETrVtCsTagQeDcyXTycgAPvWoaP8bz5+XlYnYTfLU+9QkXQ7AeEjF27JGXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
	b=fuVwibBC7+5ttc6KVziOkSKlRzlufzF0XFisH5DtfZAQvi/ggStnjlalZ4xZmDDXPyS+
	 9s7HXTj53vtgMO75v4aNXeLIAqwoOxcHPioOi5vRvswDic+o2c4Bhb31icXiYXb3TcHZz
	 UcxqMb7aHiMWujndyIJCXbdlKTw1Lx5kTuOVL5b9RgwGnnIl2wDvqpexOoZgejda0w6Kr
	 fZi5QddrX64Z9Y759aFgpb5evrCzKRPN/gL7fV4k3KmSWphHAQTIcMxRxK1SeK0BVJC8x
	 HhplFSwnCClMTPQk88JZqFzeNQMcD75/Hv0lYDuCAcgOF+MNtTsb2mMYZTvHKnW7BHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=odlTYRLU;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784AF606A692
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784AF606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=odlTYRLU
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94960131b30so73122585a.0
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796830095; x=1797434895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=odlTYRLUT+OyYZHdt3BpwTIz5qFExB23sDa6JrB4wTs7hYBKj01PI5TwsyRQ8dP4/y
         OL6pkcsvhyNhKcurZO5Y/GfJr4Kg+rU4hHA13aqc+hKdEGA3aqEI7iDCHbRtaG9otZhA
         u4jsZAMCl99VmmIfvhbeCui+OOTNCBqyJoJQnWA38HfwhtHaBWq6zH9Q6Y+6CAWr7n2B
         in3UNPKbRFQg7XChQbBqwwwxfGLFm3F2yQZb24S8vJtie4Kg51ZwHiwKTQXqPPoBceTz
         i2wWW2newHoXYUyp6HhmPygCFVTqT6CI1rGCmJXdpElQy5Ujcq4Taqr4sSLa9kENNUap
         Hh4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830095; x=1797434895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=xwEFpMmkyzWMp711OwaXn3GbeOeFaNC7FJbCdvCBMf50+vKV4u+ipJqFyF0rjbJwAB
         lyKAddfWfYyRfg1uVgBbgR266ALsx1Gw5V1omX8PIn/IPxIsH9W3ch09mloAv3PCBz54
         NlE8cJ/MM8IOfXmKoBVK/rXC5mN6Fg3v1bmOZupYouWNhctMTVtcMsTzLOIgJhAon3Ma
         gYgRuiYtMP9Cf99vjT/1+joZGb5r1UvjoJ8lYUsKqZtwz8nzB7t9/Y6iabwHlu0E/vvJ
         qtVXTK8iruKtlnNxOLeCRF6be0UUsR0pxoPYMGTPngoq0CxUTZuGKkmETc42NuIoohTE
         0/6Q==
X-Forwarded-Encrypted: i=1; AL+hErEX7CRymFl5e6tXcjaBYUOGCh0sqVslawIXKVSQlUGqnMsJsm8rhSSExOceuFZGAg8ZzrJ3OXvXk4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JFjmERn7iVKeU9DAytANSiG3KbUDf5NgCcE/tWIhndUSVYW7u
	9YI5x9ySFGnZ54n8wE/y3nXoE1bncAVPoqQAzRy1BfOdjOLxbZn7Kmz4WJiNwRNE1S8=
X-Gm-Gg: AZFdTZcraOyMAL9KDboDZDouPNcBLxUFamZBd5wtL5luWiwHgtNGV1KN5IFc46uem+i
	MGXU2ZmjsLvCuVgbzPz9ONOVA7oh9QR2IqPy8f2ZvPgL5PqS3qBXR5vbwaPwlMc7OH1WYfUzDvS
	tITuXErXs2cL8xNruysPguEfltsCpBAr3DnzinH05qyaps5qEB+J/fp78iArlnRHU9lgRHmQxXc
	OZir5Ky6LXIYKvHOT336lyqh4HRgynKVp7Zh4HlsyZKgbzIHGVrZ0avPOe4aykQ1tSShj8gDxNO
	Gjga7w7Tq4Sm03gOCZNUwGvHL70WQfNlFzbUWmfEHostX2uRhBr4n18hiN4hl5poh7aHmoBnwDv
	HD1AY+I3mM8/Sx0PbQr1/vZxT6uicisKo9UwATlVDKQiVfVlgzr/yiJDyjc76j7vDlkZ5k0u6x+
	p8FHLl+JrgcBhAyCpvDJAHpTIDEsKeueVRq776GSxotbg7lblrFrkNJmNQcGOdi1s2SYFoVF5hA
	7/cllm4npL/1J5G+coAuh9X1TVpfZaSSzrDGgFS3IaWrh9JnjJQLFGOPPOu2utt6Aa3gcAW72Ns
	2LBVPsg4RLhhufbUk6oU4DRSjrj4SnHkOV2py0y6n5m/rC5d6WbawlaRomonxfSTEI3wSbjzR7C
	3zJ+lB7bz
X-Received: by 2002:a05:620a:488f:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-94ac2ea58dbmr572409485a.71.1796830095242;
        Wed, 09 Dec 2026 07:28:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm202370485a.12.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:28:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJaY-00000007BMD-0Z85;
	Wed, 09 Dec 2026 11:28:14 -0400
Date: Wed, 9 Dec 2026 11:28:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
Message-ID: <20261209152814.GG1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
 <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 08:05:13AM +0000, Tian, Kevin wrote:

> IMHO the iommu_dev association is fixed in hardware, no matter which
> software component manages the vIOMMU. It's simple to follow the
> current uAPI definition to keep the 1:1 restriction in the core. Then the tsm
> driver may add more restrictions on their own.

I think we can start here because it keeps things simple

But I forsee an expansion where some TSMs will be able to support a
single vIOMMU per-TVM and that single VIOMMU can handle devices from
all the pIOMMUs.

Intel might implement this because they don't have iommu command queue
offload and it will give them huge performance gains for certain
system configurations vs a 1:1 approach.

But it is easy enough to add on top an all:1 mode later.

Jason
